# GLOBEEX — API de passagens rodoviárias

Este Worker é a camada intermediária entre o aplicativo Flutter e a API Nexus da Buser. As credenciais da transportadora nunca devem ser colocadas no aplicativo nem versionadas no GitHub.

## Estado atual

- Rotas de consulta preparadas: origens, destinos e pesquisa de corridas.
- Sem credenciais: responde `503 PROVIDER_NOT_CONFIGURED`.
- Não bloqueia poltronas, não confirma vendas, não cobra e não emite bilhetes.
- Não há dados fictícios apresentados como viagens reais.

## Configuração local / homologação

1. Crie um Worker no Cloudflare e faça deploy desta pasta.
2. Configure os segredos fornecidos pela Buser:

```bash
npx wrangler secret put BUSER_BASE_URL
npx wrangler secret put BUSER_USERNAME
npx wrangler secret put BUSER_PASSWORD
npx wrangler secret put BUSER_TENANT_ID
```

3. Use a URL do Worker no Flutter:

```bash
flutter build apk --release --dart-define=GLOBEEX_TICKETS_API=https://SEU-WORKER.workers.dev
```

## Endpoints do aplicativo

- `GET /health`
- `GET /api/v1/tickets/origins`
- `GET /api/v1/tickets/destinations?originId=...`
- `POST /api/v1/tickets/search` com `originId`, `destinationId` e `date` (YYYY-MM-DD).

## Segurança antes de produção

O Worker ainda precisa de autenticação de usuário (validar o Firebase ID token), limites de requisição por usuário e logs sem dados pessoais antes de ser exposto publicamente. CORS não é mecanismo de autenticação. Não publique com credenciais de homologação em produção.

## Fluxo comercial pendente

Depois da aprovação do parceiro, implementar e testar o ciclo completo de mapa de assentos (quando suportado), bloqueio, validação do bloqueio, checkout de pagamento, confirmação de venda, consulta do bilhete e cancelamento. A confirmação da passagem deve ocorrer somente após o provedor e o pagamento retornarem sucesso.
