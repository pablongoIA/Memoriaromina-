# INFRA-N8N-MCP.md — Infraestructura n8n + MCP

## 📍 Servidor

| Atributo | Valor |
|---|---|
| **URL base** | `https://agenteklipo-n8n.af8j8h.easypanel.host/` |
| **Plataforma** | EasyPanel |
| **Proyecto (ID)** | `nwx1NWtNcEHIlYwK` — "pablo henriquez <phenriquez@klipo.org>" (personal) |
| **Datos tabla** | Sin data tables creadas aún |

## 🔌 MCP HTTP Streamable

Endpoint configurado como servidor **native-mcp** en Hermes Agent (perfil `romina`):

```yaml
# ~/.hermes/profiles/romina/config.yaml
mcp_servers:
  n8n:
    connect_timeout: 60
    timeout: 180
    url: https://agenteklipo-n8n.af8j8h.easypanel.host/mcp-server/http
    headers:
      Authorization: Bearer eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOiIzZDIyN2I1YS1lZDM4LTRiYTgtYTAxNy0yOTFhNmE5MDg2N2QiLCJpc3MiOiJuOG4iLCJhdWQiOiJtY3Atc2VydmVyLWFwaSIsImp0aSI6IjU1ZjYyNmI5LTViODktNDY1Mi1iNzUzLTkwYzdiMTg2N2JjMCIsImlhdCI6MTc4MTEyNjA4MX0.XS80JtP6Hnkre32_HaUNrF_9cKEYmqFSkoMoKcLitI8
```

> **⚠️ El token Bearer es un JWT con expiración.** Si expira, regenerar desde la UI de n8n (Settings → MCP Server → Refresh Token).

### Uso desde Hermes (native-mcp)

El servidor se carga automáticamente al iniciar Hermes vía `mcp_servers.n8n` en el config. Expone los siguientes **recursos** y **herramientas**:

**Recursos:**
- `n8n://workflow-sdk/reference` — referencia completa del n8n Workflow SDK

**Herramientas MCP disponibles:**
- `search_projects`, `search_workflows`, `get_workflow_details`
- `create_workflow_from_code`, `update_workflow`, `validate_workflow`
- `publish_workflow`, `unpublish_workflow`, `archive_workflow`
- `execute_workflow`, `get_execution`, `search_executions`
- `search_nodes`, `get_node_types`, `get_suggested_nodes`
- `search_folders`, `get_sdk_reference`
- `create_data_table`, `search_data_tables`, `rename_data_table`
- `add_data_table_column`, `rename_data_table_column`, `delete_data_table_column`
- `add_data_table_rows`
- `prepare_test_pin_data`, `test_workflow`

Comandos Hermes relevantes:
```bash
hermes config set mcp_servers.n8n.url https://agenteklipo-n8n.af8j8h.easypanel.host/mcp-server/http
hermes config set mcp_servers.n8n.headers.Authorization "Bearer <token>"
```

## 📋 Workflows Publicados (14 total)

### Activos (12)

| # | Nombre | ID | Descripción | Webhook |
|---|--------|----|-------------|---------|
| 1 | **ConserjerIA - Chatwoot Classifier** | `io3zUp93pn1l0Mhf` | Clasifica mensajes entrantes de Chatwoot con DeepSeek (RRHH/OPERACIONES/CONTABILIDAD) y asigna conversaciones. | `POST /webhook/conserjeria-chatwoot` |
| 2 | **ConcerjerIA - Tickets** | `YeWBCIROUwztejWL` | Workflow determinista para tickets AVertical. Webhook → clasificar → NocoDB → Telegram → Email. | `POST /webhook/concerjeria` |
| 3 | **Fernanda AI Agent v2** | `qWBv2BTQ8GK2TMAu` | Bot @ferklipobot con AI Agent + DeepSeek + memoria conversacional. | (Telegram trigger) |
| 4 | **InmobiliariaBot - WhatsApp** | `nlhzmWSrOggF5sin` | Bot WhatsApp para inmobiliaria. | (WhatsApp trigger) |
| 5 | **Survey Form → Email** | `2YaKVcm7YtT6Cx39` | Recibe formulario web CreaTuVisión, formatea respuestas y envía correo desde Outlook. | Webhook |
| 6 | **Klipo - Subir a OneDrive** | `nz8m8eQqDHmdMTvs` | Webhook para subir archivos a OneDrive y crear links editables. | Webhook |
| 7 | **Klipo - Microsoft Graph Proxy** | `Y0eW4GCMwnvGSACD` | Webhook flexible para llamar Microsoft Graph API (Outlook, Planner, OneDrive, etc.). | Webhook |
| 8 | **Klipo - Leer Calendario** | `L9v1yfyVf6PiFqmk` | Webhook para leer próximos eventos del calendario Outlook. `POST: { limit: 5 }` | Webhook |
| 9 | **Klipo - Listar OneDrive** | `C1vpoBquNs7QuWMq` | Webhook para listar archivos en carpeta OneDrive. `POST: { folderId: 'root' \| 'folder-id' }` | Webhook |
| 10 | **Klipo - Leer Bandeja de Entrada** | `m2kQsFxsnowFm2RC` | Webhook para leer correos de la bandeja de entrada de Outlook. `POST: { limit, unreadOnly }` | Webhook |
| 11 | **Klipo - Envío de Correos (Romina)** | `7sCVc7XUTs11z3QT` | Webhook que recibe datos de correo y envía desde phenriquez@klipo.org vía Microsoft Graph API. | Webhook |
| 12 | **Klipo - Crear Carpeta Recursos Visuales** | `x9DV6xSwdc1LyYF4` | Crea carpeta en OneDrive. | Webhook |

### Inactivos (2)

| # | Nombre | ID | Descripción |
|---|--------|----|-------------|
| 13 | **Onboarding Germán — Founder Klipo** | `xnL65WwNHzUzYP1G` | Envía correo de inducción/bienvenida a Germán como Founder de Klipo Chile SpA |
| 14 | **Klipo - Crear Carpeta (Graph API)** | `pzMiTH9BXCOdZNiP` | Crea carpeta OneDrive via Graph API |

## 🔗 Workflows Relacionados

- **INFRA-CHATWOOT.md** — `ConserjerIA - Chatwoot Classifier` se conecta al webhook de Chatwoot
- **INFRA-NOCODB.md** — `ConcerjerIA - Tickets` escribe/lee en NocoDB (tabla `m4ngafp01hp6tox`)
- **INFRA-HUMANIZACION-CHATBOTS.md** — Norma general: buffer + delay y respuesta encadenada para todos los chatbots
