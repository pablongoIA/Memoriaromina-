# INFRA-NOCODB.md — Infraestructura NocoDB

## 📍 Servidor

| Atributo | Valor |
|---|---|
| **URL base** | `https://agenteklipo-nocodb.af8j8h.easypanel.host/` |
| **Plataforma** | EasyPanel |
| **API Base (v2)** | `https://agenteklipo-nocodb.af8j8h.easypanel.host/api/v2/` |

## 🔑 Autenticación

| Atributo | Valor |
|---|---|
| **Tipo** | `xc-token` (API Token estático) |
| **Token** | `AZ6n1-7G3BfMGWj-NGGCXDM-u7VGjX0llxDwAlD-` |

Uso en cualquier request:
```bash
curl -H "xc-token: AZ6n1-7G3BfMGWj-NGGCXDM-u7VGjX0llxDwAlD-" \
  "https://agenteklipo-nocodb.af8j8h.easypanel.host/api/v2/tables/m4ngafp01hp6tox/records"
```

## 📋 Tabla: Tickets (ConserjerIA)

| Atributo | Valor |
|---|---|
| **Table ID** | `m4ngafp01hp6tox` |
| **Nombre** | Tickets (ConserjerIA) |
| **Endpoint (records)** | `https://agenteklipo-nocodb.af8j8h.easypanel.host/api/v2/tables/m4ngafp01hp6tox/records` |
| **Endpoint (meta)** | `https://agenteklipo-nocodb.af8j8h.easypanel.host/api/v2/tables/m4ngafp01hp6tox/` |

### Estructura de la Tabla

Columnas identificadas desde registros reales:

| Columna | Tipo | Descripción | Ejemplo |
|---------|------|-------------|---------|
| `Id` | Número (PK auto) | ID autoincremental de NocoDB | `2`, `3` |
| `CreatedAt` | Fecha (auto) | Timestamp de creación | `2026-06-04 23:51:02+00:00` |
| `UpdatedAt` | Fecha (auto, nullable) | Timestamp de última actualización | `null` |
| `ID Ticket` | Texto | Identificador del ticket (formato `0001`, `0002`...) | `0001` |
| `Estado` | Texto | Estado actual del ticket | `Abierto`, `En Progreso`, `Cerrado` |
| `Comunidad` | Texto | Nombre de la comunidad o condominio | `Test` |
| `Cliente` | Texto | Nombre del cliente solicitante | `Test` |
| `Contacto` | Texto | Teléfono o email de contacto | `+56900000000` |
| `Tipo` | Texto | Categoría del ticket | `Emergencia`, `Reclamo Financiero`, `Consulta` |
| `Prioridad` | Texto | Nivel de prioridad | `Alta`, `Media`, `Baja` |
| `SLA (horas)` | Número | Horas compromiso de resolución | `2`, `48` |
| `Descripción` | Texto (largo) | Descripción/detalle del problema | `corto circuito en el 3er piso` |
| `Área Responsable` | Texto | Departamento asignado | `Operaciones`, `Contabilidad`, `Atención al Cliente` |
| `Creado en` | Fecha | Fecha de creación explícita | `2026-06-04 23:51:03+00:00` |
| `Resuelto en` | Fecha (nullable) | Fecha de resolución | `null` |
| `CSAT Score` | Número (nullable) | Puntuación de satisfacción (CSAT) | `null` |

## 🔄 Workflow Relacionado: ConcerjerIA - Tickets

| Atributo | Valor |
|---|---|
| **Nombre** | ConcerjerIA - Tickets |
| **Workflow ID (n8n)** | `YeWBCIROUwztejWL` |
| **Estado** | ✅ Activo |
| **Webhook** | `POST https://agenteklipo-n8n.af8j8h.easypanel.host/webhook/concerjeria` |

### Pipeline que usa NocoDB

1. **Webhook** — Recibe `{ mensaje, comunidad, cliente, contacto }`
2. **Obtener último ticket** — `GET /api/v2/tables/m4ngafp01hp6tox/records?sort=-ID%20Ticket&limit=1` (con xc-token) — obtiene el último ID para auto-incrementar
3. **Clasificar y generar ticket** — Código JS determinista: clasifica por keywords (RRHH/Operaciones/Contabilidad), genera `ID Ticket` correlativo
4. **NocoDB - Insertar ticket** — `POST /api/v2/tables/m4ngafp01hp6tox/records` con xc-token — inserta: `id_ticket`, `estado`, `comunidad`, `cliente`, `contacto`, `tipo`, `prioridad`, `sla_horas`, `descripcion`, `area_responsable`, `creado_en`
5. **Responder ticket al bot** — Responde al webhook caller con los datos del ticket creado
6. **Telegram - Notificar** — Envía notificación al chat `-1003921022048`
7. **Email Outlook - Notificar** — Envía correo a `contacto@avertical.cl`

### Datos actuales

- **Total registros:** 2 tickets
- **Último ID Ticket:** `0002`
- **Tickets:** Emergencia (Operaciones) y Reclamo Financiero (Contabilidad)

## 🔗 Workflows Relacionados

- **INFRA-N8N-MCP.md** — Documentación del servidor n8n que aloja el workflow que escribe en esta tabla
- **INFRA-CHATWOOT.md** — Chatwoot recibe los mensajes que alimentan el sistema de tickets
