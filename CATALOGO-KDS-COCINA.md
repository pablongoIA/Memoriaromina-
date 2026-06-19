# 🍳 KDS Cocina — Sistema de Pantalla Digital para Cocinas

> **💰 Pricing:** Consultar (según necesidades y volumen)  
> **📦 Categoría:** [[CATALOGO-PRODUCTOS-KLIPO]] → Restaurantes & Retail  
> **📱 Canales:** Landing Page · WhatsApp  
> **🖥️ Dispositivo:** Pantalla digital táctil (KDS)

---

## 📋 Descripción

Sistema de **pantalla digital de cocina** (Kitchen Display System) diseñado para restaurantes, sushi, pizzerías y establecimientos de comida. Muestra los pedidos entrantes en **tiempo real** desde la landing page y WhatsApp, organiza la producción por cocina/sección, y separa los pagos automáticamente entre delivery, local y take-away.

---

## 🚀 Funcionalidades Clave

| Funcionalidad | Detalle |
|---|---|
| **Tickets en Tiempo Real** | Los pedidos aparecen instantáneamente en la pantalla de cocina al ser creados |
| **Separación de Pagos** | Clasificación automática: Delivery / Local / Take-Away |
| **Landing + WhatsApp** | Pedidos desde página web o directamente desde WhatsApp |
| **Gestión por Sección** | Organización de platos por área de cocina (entradas, sushi, pizzas, postres) |
| **Alertas de Tiempo** | Notificaciones cuando un pedido supera el tiempo estimado |
| **Historial de Pedidos** | Registro completo de todos los pedidos procesados |
| **Integración POS** | Sincronización con sistema de punto de venta existente |

---

## ⚙️ Arquitectura Técnica

```
Landing Web ─┐
              ├─→ Webhook Unificado → KDS Cocina
WhatsApp ────┘         ↓
              Separación automática por tipo de pago
                    ↙    ↓     ↘
              Delivery  Local  Take-Away
                  ↓       ↓       ↓
           Pantalla KDS → Cocinero prepara → Ticket completado
```

### Separación de Pagos

| Tipo | Origen | Flujo |
|---|---|---|
| **Delivery** | Landing / WhatsApp | Pago online → Pedido a cocina → Despacho |
| **Local** | Meseros / Auto-pedido | Pedido en sala → Cocina → Servicio en mesa |
| **Take-Away** | Landing / WhatsApp | Prepago → Cocina → Cliente retira |

---

## 🎯 Segmentos Objetivo

| Tipo de Negocio | Beneficio Clave |
|---|---|
| 🍕 **Pizzerías** | Gestión de múltiples pedidos simultáneos, alertas de tiempo |
| 🍣 **Sushi** | Separación por secciones (rollos, tempura, bebidas) |
| 🍝 **Restaurantes** | Integración con meseros y pedidos en sala |
| 🥗 **Comida Rápida** | Alta velocidad de procesamiento, mínima interacción |

---

## 📊 Métricas Clave

- **Pedidos procesados/día:** 200+
- **Reducción de errores en cocina:** 85%
- **Tiempo promedio de preparación:** -30%
- **Satisfacción del cliente:** >4.5/5 estrellas

---

## 🧩 Proyectos y Clientes Relacionados

- [[PROYECTO-SUSHI-KLIPO]] — Implementación en cadena de sushi con 3 sucursales
- [[CLIENTE-PIZZERIA-ROMA]] — Piloto en pizzería de alto volumen
- [[PROYECTO-LANDING-PEDIDOS]] — Landing page con integración WhatsApp
- [[PROYECTO-POS-INTEGRATION]] — Integración con sistemas POS existentes

---

## 🔗 Enlaces

- [[CATALOGO-PRODUCTOS-KLIPO]] — Catálogo completo de productos Klipo
- [[CATALOGO-INMOBILIARIABOT]] — Chatbot inmobiliario WhatsApp
- [[CATALOGO-CONSERJERIA]] — Sistema de tickets inteligente

---

> 📌 *Este producto se integra con [[KLIPO-LANDING-GENERATOR]] para creación de landing pages y con [[KLIPO-WHATSAPP-API]] para pedidos vía WhatsApp.*
