# 🎯 Workflows n8n de Romina — Klipo

> **Servidor n8n:** [https://agenteklipo-n8n.af8j8h.easypanel.host](https://agenteklipo-n8n.af8j8h.easypanel.host)
> **Actualizado:** 20 de junio, 2026

---

## 📋 Listado Completo de Workflows

| # | Nombre | ID | Descripción | Estado | URL |
|---|--------|----|-------------|--------|-----|
| 1 | **Fernanda AI Agent v2** | `qWBv2BTQ8GK2TMAu` | Bot @ferklipobot con AI Agent + DeepSeek + memoria conversacional. Detecta leads, agenda reuniones, envía emails y crea eventos en calendario Outlook. | ✅ **Activo** | [Abrir](https://agenteklipo-n8n.af8j8h.easypanel.host/workflow/qWBv2BTQ8GK2TMAu) |
| 2 | **InmobiliariaBot - WhatsApp** | `nlhzmWSrOggF5sin` | Bot WhatsApp para La Kolmena Inmobiliaria. Responde consultas sobre propiedades, agenda visitas y contacta asesores vía webhook. | ✅ **Activo** | [Abrir](https://agenteklipo-n8n.af8j8h.easypanel.host/workflow/nlhzmWSrOggF5sin) |
| 3 | **ConcerjerIA - Tickets** | `YeWBCIROUwztejWL` | Sistema de tickets para AVertical. Webhook → obtiene último ticket → clasifica por keywords (RRHH/Operaciones/Contabilidad) → inserta en NocoDB → notifica por Telegram y Email Outlook. | ✅ **Activo** | [Abrir](https://agenteklipo-n8n.af8j8h.easypanel.host/workflow/YeWBCIROUwztejWL) |
| 4 | **Klipo - Subir a OneDrive** | `nz8m8eQqDHmdMTvs` | Webhook para subir archivos a OneDrive y crear enlaces editables compartidos. | ✅ **Activo** | [Abrir](https://agenteklipo-n8n.af8j8h.easypanel.host/workflow/nz8m8eQqDHmdMTvs) |
| 5 | **Klipo - Microsoft Graph Proxy** | `Y0eW4GCMwnvGSACD` | Webhook flexible para llamar Microsoft Graph API (Outlook, Planner, OneDrive, etc.) usando credencial Outlook OAuth2. | ✅ **Activo** | [Abrir](https://agenteklipo-n8n.af8j8h.easypanel.host/workflow/Y0eW4GCMwnvGSACD) |
| 6 | **Klipo - Leer Calendario** | `L9v1yfyVf6PiFqmk` | Webhook para leer próximos eventos del calendario Outlook. POST: `{ limit: 5 }`. | ✅ **Activo** | [Abrir](https://agenteklipo-n8n.af8j8h.easypanel.host/workflow/L9v1yfyVf6PiFqmk) |
| 7 | **Klipo - Listar OneDrive** | `C1vpoBquNs7QuWMq` | Webhook para listar archivos en carpeta OneDrive. POST: `{ folderId: 'root' \| 'folder-id' }`. | ✅ **Activo** | [Abrir](https://agenteklipo-n8n.af8j8h.easypanel.host/workflow/C1vpoBquNs7QuWMq) |
| 8 | **Klipo - Leer Bandeja de Entrada** | `m2kQsFxsnowFm2RC` | Webhook para leer correos de la bandeja de entrada de Outlook. POST: `{ limit, unreadOnly }`. | ✅ **Activo** | [Abrir](https://agenteklipo-n8n.af8j8h.easypanel.host/workflow/m2kQsFxsnowFm2RC) |
| 9 | **Klipo - Crear Carpeta Recursos Visuales** | `x9DV6xSwdc1LyYF4` | Crea carpeta "Klipo Recursos Visuales" en OneDrive, comparte con enlace editable y envía notificación por email a phenriquez@klipo.org y glabrana@klipo.org. | ✅ **Activo** | [Abrir](https://agenteklipo-n8n.af8j8h.easypanel.host/workflow/x9DV6xSwdc1LyYF4) |
| 10 | **Klipo - Envío de Correos (Romina)** | `7sCVc7XUTs11z3QT` | Webhook que recibe datos de correo (to, subject, body, cc) y envía desde phenriquez@klipo.org vía Microsoft Graph API. | ✅ **Activo** | [Abrir](https://agenteklipo-n8n.af8j8h.easypanel.host/workflow/7sCVc7XUTs11z3QT) |
| 11 | **Onboarding Germán — Founder Klipo** | `xnL65WwNHzUzYP1G` | Workflow de inducción: envía correo de bienvenida con detalle del rol Founder a glabrana@klipo.org. Ejecución manual. | ❌ **Inactivo** | [Abrir](https://agenteklipo-n8n.af8j8h.easypanel.host/workflow/xnL65WwNHzUzYP1G) |
| 12 | **Klipo - Crear Carpeta (Graph API)** | `pzMiTH9BXCOdZNiP` | Versión alternativa que crea carpeta OneDrive mediante Graph API directa (HTTP Request) en lugar de nodo OneDrive nativo. Ejecución manual. | ❌ **Inactivo** | [Abrir](https://agenteklipo-n8n.af8j8h.easypanel.host/workflow/pzMiTH9BXCOdZNiP) |
| 13 | **ConserjerIA - WhatsApp Avertical** | `rjShJbNU9csA6G9k` | Bot WhatsApp para Avertical vía YCloud → n8n → Chatwoot. Webhook YCloud, DeepSeek Chat Model (nativo), clasifica, crea ticket y asigna agente. | ✅ **Activo** 🆕 | [Abrir](https://agenteklipo-n8n.af8j8h.easypanel.host/workflow/rjShJbNU9csA6G9k) |

---

## 📊 Resumen

| Métrica | Total |
|---------|-------|
| **Workflows totales** | **13** |
| **Activos** | **11** |
| **Inactivos** | **2** |
| **Triggers webhook** | 8 |
| **Triggers manual** | 3 |
| **Trigger Telegram** | 1 |

---

## 🔌 Integraciones Clave

| Servicio | Workflows que lo usan |
|----------|----------------------|
| **Microsoft Graph API / Outlook** | Fernanda AI Agent v2, Klipo - Envío de Correos, Klipo - Leer Calendario, Klipo - Leer Bandeja de Entrada, Klipo - Microsoft Graph Proxy, ConcerjerIA - Tickets |
| **Microsoft OneDrive** | Klipo - Subir a OneDrive, Klipo - Listar OneDrive, Klipo - Crear Carpeta Recursos Visuales, Klipo - Crear Carpeta (Graph API) |
| **Telegram Bot** | Fernanda AI Agent v2, ConcerjerIA - Tickets |
| **NocoDB** | ConcerjerIA - Tickets |
| **Webhook (WhatsApp/API externa)** | InmobiliariaBot - WhatsApp |

---

## 🧩 Notas

- **Fernanda AI Agent v2** usa DeepSeek como modelo de lenguaje con memoria conversacional buffer window por chatId y disponible en MCP.
- **ConcerjerIA - Tickets** clasifica automáticamente por keywords: Operaciones (Emergencia/Alta/2h SLA), Contabilidad (Reclamo Financiero/Media/48h), RRHH (Consulta/Media/48h), Atención al Cliente (Baja/48h default).
- **Klipo - Envío de Correos** actualmente envía desde phenriquez@klipo.org. Pendiente crear credencial dedicada para romina@klipo.org.
- **Klipo - Crear Carpeta (Graph API)** fue reemplazada por la versión con nodos OneDrive nativos (x9DV6xSwdc1LyYF4).
- **Onboarding Germán** está inactivo porque el proceso de inducción ya fue completado.

---

## 🔗 Enlaces del vault

- [[INFRA-HUMANIZACION-CHATBOTS]] — Norma general de humanización: buffer + delay y respuesta encadenada
- [[INFRA-N8N-MCP]] — Servidor n8n y configuración MCP
- [[ROMINA-MI-ALMA]] — Perfil de Romina
