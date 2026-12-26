# GLOBEEX — pesquisa rodoviária e catálogo público

## Catálogo público ANTT

O projeto agora possui um importador automático dos arquivos públicos de horários da ANTT.

- Script: `scripts/sync_antt.py`
- Workflow: `.github/workflows/sync-antt-public-data.yml`
- Saída: `backend/cloudflare-worker/public/antt-horarios.json`
- Atualização: execução diária pelo GitHub Actions e execução manual pelo botão **Run workflow**.
- Fonte: catálogo oficial CKAN da ANTT, selecionando o CSV de horários mais recente disponível.

O aplicativo possui uma pesquisa por cidade de origem, destino e data que consulta:

`GET /api/v1/public/bus/search?origin=Manaus&destination=Boa%20Vista&date=2026-12-26`

O resultado mostra empresa, linha, prefixo, tipo de veículo e horário cadastrado, com aviso explícito de que o dado é público e não confirma a operação.

## Limites dos dados públicos

Os CSVs da ANTT incluem empresa, CNPJ, prefixo, descrição da linha, veículo, sentido, horário, dias da semana e meses de operação. Eles **não incluem** tarifa atual, mapa de poltronas, inventário em tempo real, bloqueio de assento, reserva, pagamento ou emissão de bilhete.

Portanto, este catálogo permite construir pesquisa e descoberta de linhas sem depender de API comercial. Não permite vender uma passagem ou afirmar que uma poltrona está livre. Para isso, é necessário que a transportadora disponibilize o inventário e aceite a emissão por um canal autorizado.

## Publicar o Worker

O `wrangler.toml` configura `public/` como assets estáticos do Worker. Após o workflow gerar o JSON, publique:

```bash
cd backend/cloudflare-worker
npx wrangler deploy
```

## Integração comercial opcional

As rotas Nexus existentes continuam separadas e exigem credenciais de homologação. As credenciais devem ser armazenadas como secrets no Cloudflare, nunca no aplicativo nem no Git.

## Segurança antes de produção

O Worker ainda precisa de autenticação de usuário (validar Firebase ID token), limites de requisição por usuário e logs sem dados pessoais antes de ser exposto publicamente. CORS não é autenticação.
