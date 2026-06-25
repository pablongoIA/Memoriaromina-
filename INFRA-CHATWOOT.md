# INFRA-CHATWOOT.md — Infraestructura Chatwoot + MCP

## 📍 Servidor Chatwoot

| Atributo | Valor |
|---|---|
| **URL base** | `https://ethos-chatwoot.wlzkwl.easypanel.host/` |
| **Plataforma** | EasyPanel |
| **API Access Token** | `Ji7ECLFVed41UuvyRVAMcRVj` |
| **Account ID** | `2` |

### API REST (Chatwoot API v1)

```bash
# Ejemplo de uso directo
curl -H "api_access_token: Ji7ECLFVed41UuvyRVAMcRVj" \
  "https://ethos-chatwoot.wlzkwl.easypanel.host/api/v1/accounts/2/conversations"
```

## 📬 Inboxes Configurados

| Inbox | ID | Tipo | Detalle | Estado |
|-------|----|------|---------|--------|
| **ConserjerIA Correo Klipo** | #4 | Email | `phenriquez@klipo.org` — outlook.office365.com:993 (IMAP) / smtp.office365.com:587 (SMTP) | ✅ IMAP+SMTP activo |
| **ConserjerIA Telegram** | #2 | Telegram | Bot `@atencionAbot` | ✅ Activo |
| **ConserjerIA WhatsApp Avertical** | #3 | API | YCloud webhook → n8n → ticket en Chatwoot | ✅ Activo |

> El inbox #1 original fue eliminado y recreado como #4 con credenciales IMAP/SMTP completas (25 Jun 2026).

## 🔌 MCP Chatwoot (Local)

Servidor MCP **stdio** desplegado localmente en el VPS.

| Atributo | Valor |
|---|---|
| **Ruta** | `/opt/romina-tools/chatwoot-mcp/` |
| **Entry point** | `/opt/romina-tools/chatwoot-mcp/dist/index.js` |
| **Repositorio** | `https://github.com/hugoblanc/chatwoot-mcp` |
| **Framework** | Node.js + `@modelcontextprotocol/sdk` v1.6.1 |
| **Auth** | `CHATWOOT_BASE_URL` + `CHATWOOT_API_TOKEN` en .env y env vars |

### Configuración en Hermes Agent

```yaml
# ~/.hermes/profiles/romina/config.yaml
mcp_servers:
  chatwoot:
    command: node
    args:
      - /opt/romina-tools/chatwoot-mcp/dist/index.js
    env:
      CHATWOOT_BASE_URL: https://ethos-chatwoot.wlzkwl.easypanel.host
      CHATWOOT_API_TOKEN: Ji7ECLFVed41UuvyRVAMcRVj
```

### Herramientas MCP expuestas

El servidor expone herramientas para gestionar **conversaciones** y **mensajes** de Chatwoot:

- **conversations.ts** — listar, crear, asignar, etiquetar conversaciones
- **messages.ts** — leer y enviar mensajes en conversaciones

Fuente: `/opt/romina-tools/chatwoot-mcp/src/tools/`

### .env local

```env
CHATWOOT_BASE_URL=https://ethos-chatwoot.wlzkwl.easypanel.host
CHATWOOT_API_TOKEN=Ji7ECLFVed41UuvyRVAMcRVj
```

## 🔄 Workflow Relacionado: ConserjerIA - Chatwoot Classifier

| Atributo | Valor |
|---|---|
| **Nombre** | ConserjerIA - Chatwoot Classifier |
| **Workflow ID (n8n)** | `io3zUp93pn1l0Mhf` |
| **Estado** | ✅ Activo |
| **Webhook** | `POST https://agenteklipo-n8n.af8j8h.easypanel.host/webhook/conserjeria-chatwoot` |
| **Creado** | 2026-06-18 |

### Pipeline del workflow

1. **Webhook** — Recibe POST de Chatwoot (eventos `message_created`)
2. **Es cliente?** — Filtro IF: solo procesa mensajes entrantes (`message_type === 0`)
3. **Clasificar con DeepSeek** — Llama a `api.deepseek.com/v1/chat/completions` (modelo `deepseek-chat`) con prompt: _Clasifica: RRHH, OPERACIONES o CONTABILIDAD_
4. **Ruteo por departamento** — Switch node enruta según la clasificación
5. **Asignar a RRHH / Operaciones / Contabilidad / Fallback** — POST a `https://ethos-chatwoot.wlzkwl.easypanel.host/api/v1/accounts/2/conversations/{id}/assignments`

### DeepSeek API Key usada en el workflow

```
sk-41e009600ce542f68090350eb163218e
```

## 🔗 Workflows Relacionados

- **INFRA-N8N-MCP.md** — Documentación del servidor n8n que aloja el Workflow Classifier
- **INFRA-NOCODB.md** — Tabla de tickets persistida por `ConcerjerIA - Tickets`
- **INFRA-YCLOUD-WHATSAPP.md** — WhatsApp Cloud API + YCloud (configuración del webhook y alternativas móvil)
