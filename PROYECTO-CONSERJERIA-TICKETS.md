# 🎫 ConcerjerIA — Sistema Inteligente de Tickets para Comunidades

**Workflow n8n:** [`ConcerjerIA - Tickets`](https://agenteklipo-n8n.af8j8h.easypanel.host/workflow/YeWBCIROUwztejWL)
**Estado:** ✅ Activo (Publicado)
**Producto:** [$250.000 CLP/mes — ver catálogo](https://agenteklipo-n8n.af8j8h.easypanel.host/)
**Creado:** 2026-06-03 | **Última actualización:** 2026-06-04
**Cliente:** AVertical — Gestión de Comunidades

---

## 📋 Descripción General

Sistema automatizado de tickets para conserjería de edificios y comunidades. Recibe solicitudes vía webhook, clasifica automáticamente por área (RRHH / Operaciones / Contabilidad / Atención al Cliente), asigna IDs correlativos (T-0001, T-0002…), persiste en NocoDB, responde al bot emisor y notifica simultáneamente por **Telegram** y **Outlook**.

## 🔧 Arquitectura del Workflow (7 nodos)

```
[Webhook] → [Obtener último ticket (NocoDB GET)] → [Clasificar y generar ticket (Code)]
    → [NocoDB - Insertar ticket (POST)] → [Responder ticket al bot (RespondToWebhook)]
    → [Telegram - Notificar] → [Email Outlook - Notificar]
```

### 📍 Flujo Detallado

#### Nodo 1: Webhook
- **Tipo:** Webhook (n8n-nodes-base.webhook v2.1)
- **Webhook ID:** `b5cddf73-d972-467f-bda1-eaf1a0d8b803`
- **Producción:** `POST https://agenteklipo-n8n.af8j8h.easypanel.host/webhook/concerjeria`
- **Test:** `POST https://agenteklipo-n8n.af8j8h.easypanel.host/webhook-test/concerjeria`
- **Método:** POST
- **Autenticación:** Ninguna
- **Modo respuesta:** Nodo "Respond to Webhook"
- **Payload esperado:**
  ```json
  {
    "mensaje": "Se cayó el ascensor del edificio Los Arrayanes",
    "comunidad": "Edificio Los Arrayanes",
    "cliente": "Juan Pérez",
    "contacto": "+56912345678"
  }
  ```

#### Nodo 2: Obtener Último Ticket (NocoDB — HTTP GET)
- **Tipo:** HTTP Request (n8n-nodes-base.httpRequest v4.4)
- **Endpoint:** `GET https://agenteklipo-nocodb.af8j8h.easypanel.host/api/v2/tables/m4ngafp01hp6tox/records?sort=-ID%20Ticket&limit=1`
- **Headers:** `Content-Type: application/json`, `xc-token: AZ6n1-7G3BfMGWj-NGGCXDM-u7VGjX0llxDwAlD-`
- **Propósito:** Obtiene el último ticket registrado (mayor ID) para calcular el correlativo siguiente

#### Nodo 3: Clasificar y Generar Ticket (Código JavaScript)
- **Tipo:** Code (n8n-nodes-base.code v2)
- **Modo:** `runOnceForAllItems`
- **Propósito:** Clasifica el mensaje por keywords, genera ID correlativo, asigna SLA y área responsable

```javascript
// Obtener datos directamente del Webhook (no del nodo anterior)
const webhookData = $node["Webhook"].json.body || $node["Webhook"].json;
const mensaje = (webhookData.mensaje || "").toLowerCase();
const comunidad = webhookData.comunidad || "";
const cliente = webhookData.cliente || "";
const contacto = webhookData.contacto || "";

// Obtener último ticket de NocoDB
const lastTicketList = $json.list;
let nextNumber = 1;
if (lastTicketList && lastTicketList.length > 0 && lastTicketList[0]) {
  const lastRecord = lastTicketList[0];
  let lastId = lastRecord["ID Ticket"] || lastRecord.id_ticket || "";
  if (lastId) {
    const num = parseInt(lastId.replace('T-', ''), 10);
    if (!isNaN(num)) {
      nextNumber = num + 1;
    }
  }
}
const ticketId = String(nextNumber).padStart(4, '0');

// Clasificación determinista por keyword matching — 4 departamentos
let tipo = "Consulta";
let prioridad = "Baja";
let sla_horas = 48;
let area_responsable = "Atención al Cliente";
let resumen = mensaje;

// 🏢 RRHH — Recursos Humanos
if (mensaje.includes("personal") || mensaje.includes("trabajador")
 || mensaje.includes("empleado") || mensaje.includes("contrato")
 || mensaje.includes("sueldo") || mensaje.includes("liquidación")
 || mensaje.includes("vacaciones") || mensaje.includes("permiso")
 || mensaje.includes("licencia") || mensaje.includes("acoso")
 || mensaje.includes("conflicto laboral") || mensaje.includes("horario")) {
  tipo = "Consulta";
  prioridad = "Media";
  sla_horas = 48;
  area_responsable = "Recursos Humanos";
  resumen = mensaje;
}

// 🔧 OPERACIONES — Mantenciones y reparaciones
if (mensaje.includes("agua") || mensaje.includes("filtración")
 || mensaje.includes("inundación") || mensaje.includes("cañería")
 || mensaje.includes("gas") || mensaje.includes("incendio")
 || mensaje.includes("corto circuito") || mensaje.includes("electricidad")
 || mensaje.includes("luz") || mensaje.includes("ascensor")
 || mensaje.includes("portón") || mensaje.includes("puerta")
 || mensaje.includes("cerradura") || mensaje.includes("reparación")
 || mensaje.includes("mantención") || mensaje.includes("arreglo")
 || mensaje.includes("filtro") || mensaje.includes("calefacción")
 || mensaje.includes("aire acondicionado") || mensaje.includes("gotera")
 || mensaje.includes("escape") || mensaje.includes("tubería")) {
  tipo = "Emergencia";
  prioridad = "Alta";
  sla_horas = 2;
  area_responsable = "Operaciones";
  resumen = mensaje;
}

// 💰 CONTABILIDAD — Gastos comunes y finanzas
if (mensaje.includes("pago") || mensaje.includes("gasto")
 || mensaje.includes("gasto común") || mensaje.includes("gastos común")
 || mensaje.includes("gastos comunes") || mensaje.includes("cuenta")
 || mensaje.includes("factura") || mensaje.includes("cobro")
 || mensaje.includes("boleta") || mensaje.includes("recibo")
 || mensaje.includes("deuda") || mensaje.includes("saldo")
 || mensaje.includes("presupuesto") || mensaje.includes("balance")
 || mensaje.includes("contabilidad") || mensaje.includes("finanza")) {
  tipo = "Reclamo Financiero";
  prioridad = "Media";
  sla_horas = 48;
  area_responsable = "Contabilidad";
  resumen = mensaje;
}

return [{json: {
  id_ticket: ticketId,
  tipo: tipo,
  prioridad: prioridad,
  sla_horas: sla_horas,
  area_responsable: area_responsable,
  resumen: resumen,
  comunidad: comunidad,
  cliente: cliente,
  contacto: contacto,
  mensaje: mensaje,
  estado: "Abierto"
}}];
```

#### Nodo 4: NocoDB — Insertar Ticket (HTTP POST)
- **Tipo:** HTTP Request (n8n-nodes-base.httpRequest v4.4)
- **Endpoint:** `POST https://agenteklipo-nocodb.af8j8h.easypanel.host/api/v2/tables/m4ngafp01hp6tox/records`
- **Headers:** `Content-Type: application/json`, `xc-token: AZ6n1-7G3BfMGWj-NGGCXDM-u7VGjX0llxDwAlD-`
- **Campos insertados:**
  | Campo             | Valor                              |
  |-------------------|------------------------------------|
  | `id_ticket`       | `T-{{ $json.id_ticket }}`         |
  | `estado`          | `Abierto`                          |
  | `comunidad`       | Del webhook                        |
  | `cliente`         | Del webhook                        |
  | `contacto`        | Del webhook                        |
  | `tipo`            | Emergencia / Consulta / Reclamo    |
  | `prioridad`       | Alta / Media / Baja                |
  | `sla_horas`       | 2 / 48                             |
  | `descripcion`     | Resumen del mensaje                |
  | `area_responsable`| RRHH / Operaciones / Contabilidad  |
  | `creado_en`       | `{{ $now }}`                       |

#### Nodo 5: Responder Ticket al Bot (RespondToWebhook)
- **Tipo:** Respond to Webhook (n8n-nodes-base.respondToWebhook v1.5)
- **Respuesta JSON:**
  ```json
  {
    "ticket_id": "T-0001",
    "tipo": "Emergencia",
    "prioridad": "Alta",
    "area_responsable": "Operaciones",
    "sla_horas": 2,
    "comunidad": "Edificio Los Arrayanes",
    "cliente": "Juan Pérez"
  }
  ```

#### Nodo 6: Telegram — Notificar
- **Tipo:** Telegram (n8n-nodes-base.telegram v1.2)
- **Chat ID:** `-1003921022048`
- **Mensaje enviado:**
  ```
  🔴 NUEVO TICKET T-0001
  📍 Comunidad: Edificio Los Arrayanes
  📝 Problema: se cayó el ascensor...
  ⏰ SLA: 2 horas
  👤 Cliente: Juan Pérez
  🔧 Área: Operaciones
  ```

#### Nodo 7: Email Outlook — Notificar
- **Tipo:** Microsoft Outlook (n8n-nodes-base.microsoftOutlook v2)
- **Destinatario:** `contacto@avertical.cl`
- **Asunto:** `Nuevo ticket T-0001 - Edificio Los Arrayanes`
- **Cuerpo (texto plano):**
  ```
  Nuevo ticket generado:

  ID: T-0001
  Comunidad: Edificio Los Arrayanes
  Cliente: Juan Pérez
  Contacto: +56912345678
  Tipo: Emergencia
  Prioridad: Alta
  SLA: 2 horas
  Área responsable: Operaciones
  Descripción: se cayó el ascensor del edificio Los Arrayanes
  ```

---

## 🏷️ Clasificación por Keywords y SLA

| Área              | Keywords de Activación                                    | Tipo            | Prioridad | SLA    |
|-------------------|-----------------------------------------------------------|-----------------|-----------|--------|
| **Operaciones**   | agua, filtración, inundación, gas, incendio, ascensor, luz, electricidad, reparación, tubería, etc. | Emergencia      | Alta      | ⏱ **2 horas** |
| **RRHH**          | personal, trabajador, empleado, contrato, sueldo, vacaciones, permiso, licencia, acoso, horario        | Consulta        | Media     | ⏱ **48 horas** |
| **Contabilidad**  | pago, gasto común, factura, cobro, boleta, deuda, presupuesto, balance, contabilidad                   | Reclamo Financiero | Media  | ⏱ **48 horas** |
| **Atención Cliente** (default) | (ninguna coincidencia)                                  | Consulta        | Baja      | ⏱ **48 horas** |

## 🔗 IDs Correlativos

- **Formato:** `T-XXXX` (T-0001, T-0002, T-0003…)
- **Mecanismo:** Consulta el último ID en NocoDB (`sort=-ID Ticket&limit=1`), extrae el número, incrementa en 1 y hace padding a 4 dígitos
- **Persistencia:** El ID se almacena en NocoDB como `id_ticket`

## 🔌 Integraciones

| Plataforma       | Propósito                          | Detalle                                          |
|------------------|------------------------------------|--------------------------------------------------|
| **NocoDB**       | Base de datos de tickets           | Tabla `m4ngafp01hp6tox`, CRUD vía REST API       |
| **Telegram**     | Notificación en tiempo real        | Chat grupal `-1003921022048`                     |
| **Microsoft Outlook** | Notificación por correo        | Destinatario: `contacto@avertical.cl`            |
| **Webhook n8n**  | Punto de entrada (bot/API externa) | `POST /webhook/concerjeria`                      |

## 📊 Especificaciones Técnicas

| Parámetro             | Valor                                            |
|-----------------------|--------------------------------------------------|
| Motor de ejecución    | n8n v1.x                                         |
| Orden de ejecución    | v1 (secuencial)                                  |
| Disponible en MCP     | ✅ Sí                                            |
| Modo binario          | separate                                         |
| Formato webhook       | POST, JSON                                       |
| Asistido por IA       | ✅ Builder vía MCP                               |

## 💰 Plan Comercial

| Concepto                        | Detalle                                   |
|---------------------------------|-------------------------------------------|
| **Precio mensual**              | **$250.000 CLP/mes**                     |
| Tipo de producto                | Sistema de tickets para conserjería       |
| Incluye                         | NocoDB (base de datos), 2 canales de notificación |
| Mantenimiento                   | Actualización de keywords y reglas SLA    |
| Soporte                         | Técnico incluido                          |
| Personalización                 | Keywords, SLA, canales de notificación    |

## 🔗 Enlaces Relacionados

- 🔗 [Workflow n8n ConcerjerIA Tickets](https://agenteklipo-n8n.af8j8h.easypanel.host/workflow/YeWBCIROUwztejWL)
- 🔗 [Catálogo de productos y servicios n8n](https://agenteklipo-n8n.af8j8h.easypanel.host/)
- 📁 [PROYECTO-INMOBILIARIABOT.md](./PROYECTO-INMOBILIARIABOT.md)

---

*Documento generado desde datos reales del workflow n8n — Junio 2026*
