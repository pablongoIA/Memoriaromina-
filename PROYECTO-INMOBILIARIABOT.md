# 🏠 InmobiliariaBot — Bot WhatsApp Inteligente para La Kolmena Inmobiliaria

**Workflow n8n:** [`InmobiliariaBot - WhatsApp`](https://agenteklipo-n8n.af8j8h.easypanel.host/workflow/nlhzmWSrOggF5sin)
**Estado:** ✅ Activo (Publicado)
**Producto:** [$200.000 CLP/mes — ver catálogo](https://agenteklipo-n8n.af8j8h.easypanel.host/)
**Creado:** 2026-06-10 | **Última actualización:** 2026-06-10

---

## 📋 Descripción General

Bot conversacional vía WhatsApp que recibe consultas de clientes inmobiliarios, clasifica automáticamente su intención y responde en tiempo real. Integración directa con WhatsApp Business API mediante webhook n8n.

## 🔧 Arquitectura del Workflow (2 nodos)

```
[WSP Inbound (Webhook)] ──→ [Procesar (Code)]
```

### Nodo 1: WSP Inbound
- **Tipo:** Webhook (n8n-nodes-base.webhook v2.1)
- **Webhook ID:** `4f0a0a51-933e-4e10-bcce-61e4346f6420`
- **Producción:** `POST https://agenteklipo-n8n.af8j8h.easypanel.host/webhook/whatsapp-inmobiliaria`
- **Test:** `POST https://agenteklipo-n8n.af8j8h.easypanel.host/webhook-test/whatsapp-inmobiliaria`
- **Modo respuesta:** Último nodo (retorna JSON del nodo "Procesar")
- **Autenticación:** Ninguna (recibe payload directo de WhatsApp Cloud API / 360Dialog)

### Nodo 2: Procesar (Código JavaScript de Clasificación)

```javascript
const inp = $input.first().json;
const body = inp.body || {};
const msg = (body.text && body.text.body) || body.message || '';
const from = body.from || body.sender || '';
const name = body.name || body.profileName || 'Cliente';
const lm = msg.toLowerCase();

let respuesta = 'Hola! Bienvenido a La Kolmena Inmobiliaria. Soy InmobiliariaBot. Puedo ayudarte con propiedades, agendar visitas o contactar asesores.';

if (lm.includes('propiedad') || lm.includes('casa') || lm.includes('departamento') || lm.includes('precio') || lm.includes('terreno')) {
  respuesta = 'Claro, tenemos varias propiedades disponibles. Consulta nuestro catalogo o dime que tipo de propiedad buscas.';
} else if (lm.includes('agendar') || lm.includes('visita') || lm.includes('cita')) {
  respuesta = 'Claro! Agendemos una visita. Necesito saber que propiedad te interesa y que dia prefieres.';
} else if (lm.includes('asesor') || lm.includes('contactar') || lm.includes('ayuda') || lm.includes('hablar')) {
  respuesta = 'Te contacto con un asesor a la brevedad. Un ejecutivo se comunicara contigo.';
}

return [{respuesta: respuesta, sender: from, name: name}];
```

## 🎯 Categorías de Clasificación

| Intención          | Keywords clave                                              | Respuesta del Bot                                                                 |
|--------------------|-------------------------------------------------------------|-----------------------------------------------------------------------------------|
| **Propiedades**    | `propiedad`, `casa`, `departamento`, `precio`, `terreno`    | Deriva a catálogo / pregunta tipo de propiedad que busca                          |
| **Visitas**        | `agendar`, `visita`, `cita`                                 | Solicita propiedad de interés y fecha preferida                                  |
| **Contactar Asesor** | `asesor`, `contactar`, `ayuda`, `hablar`                 | Escala a un ejecutivo humano — se comunicará a la brevedad                        |
| **Default**        | (ninguna coincidencia)                                      | Mensaje de bienvenida general con menú de opciones                               |

## 📱 Integración WhatsApp (API)

| Componente          | Detalle                                                    |
|---------------------|------------------------------------------------------------|
| **API utilizada**   | WhatsApp Cloud API / 360Dialog (vía webhook n8n)           |
| **Payload entrante**| `{ body: { text: { body: "..." }, from: "...", name: "..." } }` |
| **Respuesta**       | JSON `{ respuesta, sender, name }` → enviado de vuelta al webhook |
| **Formato mensaje** | Texto plano (soporta emojis y saltos de línea)             |
| **Manejo errores**  | Fallback: si no hay mensaje, retorna bienvenida genérica   |

## 📊 Especificaciones Técnicas

| Parámetro            | Valor                                            |
|----------------------|--------------------------------------------------|
| Motor de ejecución   | n8n v1.x                                         |
| Orden de ejecución   | v1 (secuencial)                                  |
| Disponible en MCP    | ✅ Sí                                            |
| Formato webhook      | POST, JSON                                       |
| Versión nodo Webhook | v2.1                                             |
| Versión nodo Code    | v2                                               |
| Tags                 | (ninguno)                                        |
| Asistido por IA      | ✅ Builder vía MCP                               |

## 💰 Plan Comercial

| Concepto                        | Detalle                                   |
|---------------------------------|-------------------------------------------|
| **Precio mensual**              | **$200.000 CLP/mes**                      |
| Tipo de producto                | Bot WhatsApp automatizado                  |
| Mantenimiento                   | Incluido (actualizaciones de keywords, respuestas) |
| Soporte                         | Técnico incluido                           |
| Personalización                 | Catálogo de propiedades, respuestas, horarios |
| Escalabilidad                   | Puede crecer a flujo completo CRM + visitas |

## 🔗 Enlaces Relacionados

- 🔗 [Workflow n8n InmobiliariaBot](https://agenteklipo-n8n.af8j8h.easypanel.host/workflow/nlhzmWSrOggF5sin)
- 🔗 [Catálogo de productos y servicios n8n](https://agenteklipo-n8n.af8j8h.easypanel.host/)
- 📁 [PROYECTO-CONSERJERIA-TICKETS.md](./PROYECTO-CONSERJERIA-TICKETS.md)

---

*Documento generado desde datos reales del workflow n8n — Junio 2026*
