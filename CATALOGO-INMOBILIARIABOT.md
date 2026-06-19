# 🏠 InmobiliariaBot — Clasificación Inteligente de Leads Inmobiliarios

> **💰 Pricing:** $200.000 USD/mes  
> **📦 Categoría:** [[CATALOGO-PRODUCTOS-KLIPO]] → Automatización & Chatbots  
> **📱 Canal principal:** WhatsApp Business API  
> **🗃️ Integración:** NocoDB

---

## 📋 Descripción

Chatbot especializado en **WhatsApp** para corredores de propiedades y agencias inmobiliarias. Automatiza la atención de leads recibidos vía WhatsApp, clasifica automáticamente la **intención del contacto** (compra, venta, arriendo, consulta general), responde de forma contextual y registra toda la interacción en una base **NocoDB** para seguimiento comercial.

---

## 🚀 Funcionalidades Clave

| Funcionalidad | Detalle |
|---|---|
| **Clasificación de Intención** | NLP para detectar si el lead quiere comprar, vender, arrendar o consultar |
| **Respuesta Automática** | Respuestas contextuales según la intención detectada |
| **Webhook Inteligente** | Los mensajes entrantes gatillan flujos automatizados |
| **Integración NocoDB** | Cada lead se registra automáticamente como registro en NocoDB |
| **Seguimiento Comercial** | Pipeline de leads con estados: Nuevo → Contactado → Calificado → Cerrado |
| **Catálogo de Propiedades** | Consulta de propiedades disponibles directamente desde el chat |
| **Agendamiento de Visitas** | Coordinación de visitas agendadas vía calendario |

---

## ⚙️ Arquitectura Técnica

```
WhatsApp (lead entra) → Webhook → Clasificador IA → NocoDB (registro)
                                ↓
                      Respuesta automática al lead
                                ↓
                      Notificación al corredor
```

### Stack sugerido
- **Frontend de conversación:** WhatsApp Business API / Cloud API
- **Motor de IA:** Clasificador de intención (LLM + prompts contextuales)
- **Base de datos:** NocoDB (tablas: `leads`, `propiedades`, `interacciones`)
- **Orquestación:** Webhooks + flujos n8n

---

## 📊 Métricas Clave

- **Leads procesados/mes:** 5.000+
- **Tasa de clasificación correcta:** >95%
- **Reducción de tiempo de respuesta:** De horas a segundos
- **ROI estimado:** 10x en conversión de leads

---

## 🧩 Proyectos y Clientes Relacionados

- [[PROYECTO-INMOBILIARIA-SMART]] — Implementación piloto con agencia top 10
- [[CLIENTE-PROPIEDADES-CL]] — Corredora nacional con +200 propiedades activas
- [[PROYECTO-WEBHOOK-WHATSAPP]] — Infraestructura de webhooks para WhatsApp

---

## 🔗 Enlaces

- [[CATALOGO-PRODUCTOS-KLIPO]] — Catálogo completo de productos Klipo
- [[CATALOGO-CONSERJERIA]] — Sistema de tickets inteligente para conserjería
- [[CATALOGO-KDS-COCINA]] — Pantalla digital de cocina

---

> 📌 *Este producto se integra con la arquitectura [[KLIPO-INFRA-WEBHOOKS]] para manejo de webhooks entrantes.*
