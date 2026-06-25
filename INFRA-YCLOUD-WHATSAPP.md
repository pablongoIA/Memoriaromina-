# INFRA-YCLOUD-WHATSAPP.md — WhatsApp Cloud API + YCloud

> **Última actualización:** 25 de junio de 2026

---

## 📋 Resumen

YCloud es el **Business Solution Provider (BSP)** que usa Klipo para conectar la **WhatsApp Cloud API** de Meta. Permite gestionar el envío/recepción de mensajes WhatsApp de forma programática vía API webhook.

| Atributo | Valor |
|----------|-------|
| **BSP** | YCloud (https://www.ycloud.com) |
| **Tipo** | WhatsApp Cloud API (no On-Premise) |
| **API Key** | `b7bae812bdffcb21c69c35d97a8d0cb0` |
| **Webhook** | Apunta al workflow n8n de ConserjerIA WhatsApp |

---

## ⚠️ Restricción Crítica: Mismo número en API y teléfono

**NO se puede usar el mismo número de WhatsApp simultáneamente en la Cloud API y en la app del teléfono.** Esto es una limitación fundamental de Meta:

> *"Registered numbers can still be used for everyday purposes, such as calling and text messages, but cannot be used with WhatsApp Messenger"* — Meta Docs

### ¿Qué significa esto?

| Actividad | ¿Funciona? |
|-----------|-----------|
| ✅ Recibir/responder mensajes vía API | Sí (YCloud + Chatwoot) |
| ✅ Llamadas de voz/SMS normales desde el SIM | Sí |
| ❌ WhatsApp Business App en el teléfono con ese número | **No** — el número queda registrado exclusivamente para la API |
| ❌ WhatsApp Messenger (app verde) con ese número | **No** |

### Cuando registraste el número en YCloud

Si el número ya estaba siendo usado en WhatsApp Messenger o WhatsApp Business en el teléfono, esa sesión se **desconectó automáticamente** al registrarlo en la API. Es el comportamiento esperado.

---

## 📱 Cómo gestionar WhatsApp desde el móvil (sin la app)

Dado que la app de WhatsApp no funciona con este número, hay **tres alternativas** para ver y responder conversaciones desde el celular:

### Opción 1: Chatwoot (RECOMENDADA) ✅

Chatwoot tiene interfaz web responsive desde el navegador del móvil.

```
🌐 https://ethos-chatwoot.wlzkwl.easypanel.host/
```

- Inicia sesión con tu usuario de Chatwoot
- Ahí ves TODAS las conversaciones entrantes (Correo + Telegram + WhatsApp)
- Desde ahí puedes responder directamente
- Ventaja: unifica todos los canales en un solo lugar

### Opción 2: YCloud Dashboard

YCloud tiene su propio panel web con vistas de conversaciones:

```
🌐 https://www.ycloud.com/console
```

- Inicia sesión con tu cuenta YCloud
- Ves los mensajes entrantes/salientes
- Más limitado que Chatwoot (solo muestra WhatsApp, no los otros canales)

### Opción 3: Meta Business Suite (app móvil)

La app **Meta Business Suite** (antes Facebook Business Suite) permite gestionar WhatsApp Business desde el móvil incluso con números de Cloud API:

1. Descarga **Meta Business Suite** de Google Play / App Store
2. Inicia sesión con la misma cuenta de Facebook que usaste en YCloud
3. Ve a la sección **Bandeja de entrada** / **Inbox**
4. Ahí aparecen los mensajes de WhatsApp del número conectado

---

## 🧩 Inboxes en Chatwoot

El inbox WhatsApp ConserjerIA está configurado en Chatwoot:

| Inbox | Tipo | Detalle |
|-------|------|---------|
| 📧 Correo | Email | `phenriquez@klipo.org` |
| 🤖 Telegram | Telegram Bot | `@atencionAbot` |
| 💬 **WhatsApp Avertical** | **WhatsApp (YCloud webhook → n8n)** | **Recién agregado** |

### Estado actual

| Ítem | Estado |
|------|--------|
| Webhook YCloud configurado | ✅ |
| Workflow n8n ConserjerIA WhatsApp (`rjShJbNU9csA6G9k`) | ✅ Activo |
| Chatwoot inbox WhatsApp Avertical | ✅ Creado |
| Teléfono con app WhatsApp Business (mismo número) | ❌ No disponible (por restricción de Meta) |

---

## 🔗 Workflows Relacionados

| Workflow | ID | Propósito |
|----------|-----|-----------|
| ConserjerIA - WhatsApp Avertical | `rjShJbNU9csA6G9k` | Webhook YCloud → AI Agent → Chatwoot ticket + assign |
| ConserjerIA - Chatwoot Classifier | `io3zUp93pn1l0Mhf` | Clasifica mensajes entrantes por departamento |

---

## 🔗 Enlaces del vault

- [[EQUIPO-CONSERJERIA-BOT]] — Bot ConserjerIA y su flujo de atención
- [[INFRA-CHATWOOT]] — Infraestructura Chatwoot + MCP
- [[PROYECTO-CONSERJERIA-TICKETS]] — Sistema de tickets
- [[ROMINA-WORKFLOWS-N8N]] — Todos los workflows n8n
- [[ROMINA-CONEXIONES-ACTIVAS]] — Conexiones y credenciales activas

---

*Parte del vault de [[ROMINA-MI-ALMA|Romina]] · Klipo SpA*
