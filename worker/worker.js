export default {
  async fetch(request, env) {
    const url = new URL(request.url);
    const allowedOrigin = env.ALLOWED_ORIGIN || '*';
    const cors = {
      'Access-Control-Allow-Origin': allowedOrigin,
      'Access-Control-Allow-Methods': 'GET,POST,OPTIONS',
      'Access-Control-Allow-Headers': 'Content-Type,X-Auth-Password'
    };

    if (request.method === 'OPTIONS') {
      return new Response(null, { headers: cors });
    }

    function unauthorized() {
      return new Response(JSON.stringify({ error: 'unauthorized' }), {
        status: 401,
        headers: { ...cors, 'Content-Type': 'application/json' }
      });
    }

    function checkAuth() {
      const supplied = request.headers.get('X-Auth-Password');
      return supplied && env.AUTH_PASSWORD && supplied === env.AUTH_PASSWORD;
    }

    if (url.pathname === '/records' && request.method === 'GET') {
      if (!checkAuth()) return unauthorized();
      const raw = await env.INBODY_KV.get('data');
      const data = raw ? JSON.parse(raw) : { profile: {}, records: [] };
      return new Response(JSON.stringify(data), {
        headers: { ...cors, 'Content-Type': 'application/json' }
      });
    }

    if (url.pathname === '/records' && request.method === 'POST') {
      if (!checkAuth()) return unauthorized();
      let body;
      try {
        body = await request.json();
      } catch (e) {
        return new Response(JSON.stringify({ error: 'invalid json' }), {
          status: 400,
          headers: { ...cors, 'Content-Type': 'application/json' }
        });
      }
      if (!body.record || !body.record.date) {
        return new Response(JSON.stringify({ error: 'record.date is required' }), {
          status: 400,
          headers: { ...cors, 'Content-Type': 'application/json' }
        });
      }
      const raw = await env.INBODY_KV.get('data');
      const data = raw ? JSON.parse(raw) : { profile: body.profile || {}, records: [] };
      if (body.profile) data.profile = body.profile;
      const idx = data.records.findIndex(r => r.date === body.record.date);
      if (idx >= 0) data.records[idx] = body.record;
      else data.records.push(body.record);
      data.records.sort((a, b) => a.date.localeCompare(b.date));
      await env.INBODY_KV.put('data', JSON.stringify(data));
      return new Response(JSON.stringify({ ok: true, data }), {
        headers: { ...cors, 'Content-Type': 'application/json' }
      });
    }

    return new Response('Not found', { status: 404, headers: cors });
  }
};
