const json = (value, status = 200) =>
  new Response(JSON.stringify(value), {
    status,
    headers: {
      "content-type": "application/json; charset=utf-8",
      "cache-control": "no-store",
      "access-control-allow-origin": "*",
      "access-control-allow-methods": "GET, POST, OPTIONS",
      "access-control-allow-headers": "Content-Type, Authorization",
    },
  });

function configured(env) {
  return Boolean(
    env.BUSER_BASE_URL &&
    env.BUSER_USERNAME &&
    env.BUSER_PASSWORD &&
    env.BUSER_TENANT_ID
  );
}

async function providerRequest(env, path, method = "GET", body) {
  const base = env.BUSER_BASE_URL.replace(/\/+$/, "");
  const basic = btoa(`${env.BUSER_USERNAME}:${env.BUSER_PASSWORD}`);
  const response = await fetch(`${base}/api-gateway${path}`, {
    method,
    headers: {
      Authorization: `Basic ${basic}`,
      "x-tenant-id": env.BUSER_TENANT_ID,
      Accept: "application/json",
      ...(body ? { "Content-Type": "application/json" } : {}),
      "X-Correlation-Id": crypto.randomUUID(),
    },
    body: body ? JSON.stringify(body) : undefined,
  });

  const raw = await response.text();
  let data;
  try {
    data = raw ? JSON.parse(raw) : {};
  } catch {
    throw new Error("A transportadora retornou uma resposta inválida.");
  }
  if (!response.ok || data?.erro) {
    const message = data?.erro?.mensagem || data?.message || `Erro da transportadora (${response.status}).`;
    throw new Error(message);
  }
  return data;
}

export default {
  async fetch(request, env) {
    if (request.method === "OPTIONS") return new Response(null, {
      status: 204,
      headers: {
        "access-control-allow-origin": "*",
        "access-control-allow-methods": "GET, POST, OPTIONS",
        "access-control-allow-headers": "Content-Type, Authorization",
      },
    });

    const url = new URL(request.url);
    if (url.pathname === "/health" && request.method === "GET") {
      return json({
        ok: true,
        providerConfigured: configured(env),
        mode: configured(env) ? "homologation-ready" : "setup-required",
      });
    }

    if (!url.pathname.startsWith("/api/v1/tickets/")) {
      return json({ ok: false, message: "Rota não encontrada." }, 404);
    }

    if (!configured(env)) {
      return json({
        ok: false,
        code: "PROVIDER_NOT_CONFIGURED",
        message: "A integração rodoviária aguarda credenciais de homologação.",
      }, 503);
    }

    try {
      if (url.pathname === "/api/v1/tickets/origins" && request.method === "GET") {
        const data = await providerRequest(env, "/localidade/buscaOrigem");
        return json({ ok: true, data });
      }

      if (url.pathname === "/api/v1/tickets/destinations" && request.method === "GET") {
        const originId = url.searchParams.get("originId");
        if (!originId) return json({ ok: false, message: "Informe originId." }, 400);
        const data = await providerRequest(
          env,
          `/localidade/buscaDestino/${encodeURIComponent(originId)}`
        );
        return json({ ok: true, data });
      }

      if (url.pathname === "/api/v1/tickets/search" && request.method === "POST") {
        const input = await request.json();
        const { originId, destinationId, date } = input || {};
        if (!originId || !destinationId || !/^\\d{4}-\\d{2}-\\d{2}$/.test(date || "")) {
          return json({ ok: false, message: "Origem, destino e data válida são obrigatórios." }, 400);
        }
        const data = await providerRequest(env, "/consultacorrida/buscaCorrida", "POST", {
          origem: String(originId),
          destino: String(destinationId),
          data,
        });
        return json({ ok: true, data });
      }

      return json({ ok: false, message: "Método ou rota não suportada." }, 404);
    } catch (error) {
      return json({ ok: false, message: error?.message || "Falha na integração." }, 502);
    }
  },
};
