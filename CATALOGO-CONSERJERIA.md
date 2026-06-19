# 🏢 ConcerjerIA — Sistema de Tickets Inteligente

> **💰 Pricing:** $250.000 USD/mes  
> **📦 Categoría:** [[CATALOGO-PRODUCTOS-KLIPO]] → Automatización & Gestión  
> **📡 Canales:** Telegram · Email · WhatsApp  
> **⚙️ Motor:** IA con clasificación automática por departamento

---

## 📋 Descripción

Sistema inteligente de **gestión de tickets** para empresas y edificios con conserjería. Recibe solicitudes vía múltiples canales (Telegram, Email, WhatsApp), las **clasifica automáticamente** por departamento (RRHH, Operaciones, Contabilidad) usando IA, asigna **SLA según el tipo**, y notifica a los equipos responsables con seguimiento hasta resolución.

---

## 🚀 Funcionalidades Clave

| Funcionalidad | Detalle |
|---|---|
| **Clasificación Inteligente** | IA detecta automáticamente el departamento destino: RRHH, Operaciones o Contabilidad |
| **SLA por Tipo de Ticket** | Tiempos de respuesta y resolución según criticidad y categoría |
| **Notificaciones Multicanal** | Telegram + Email + WhatsApp según preferencia del equipo |
| **Panel de Seguimiento** | Dashboard en tiempo real con estado de cada ticket |
| **Historial Completo** | Trazabilidad de cada ticket desde apertura hasta cierre |
| **Escalamiento Automático** | Si se vence el SLA, escala automáticamente al supervisor |
| **Reportes Mensuales** | Estadísticas de volumen, tiempos de respuesta, y cumplimiento SLA |

---

## ⚙️ Arquitectura Técnica

```
Canal (Telegram/Email/WhatsApp) → Webhook Central
                                         ↓
                                  Clasificador IA
                                    ↙    ↓    ↘
                               RRHH  Oper.  Contab.
                                 ↓     ↓       ↓
                        Cola de tickets con SLA → Notificación al equipo
                                                      ↓
                                              Resolución → Cierre
```

### Clasificación por Departamento

| Departamento | Tipos de Ticket | SLA Respuesta | SLA Resolución |
|---|---|---|---|
| **RRHH** | Solicitudes vacaciones, licencias, reclamos laborales | 2 h | 24 h |
| **Operaciones** | Mantención, solicitudes generales, incidencias | 1 h | 8 h |
| **Contabilidad** | Facturas, cobros, rendiciones, pagos | 4 h | 48 h |

---

## 📊 Métricas Clave

- **Tickets procesados/mes:** 2.000+
- **Precisión de clasificación:** >93%
- **Cumplimiento SLA:** >97%
- **Reducción de carga operativa:** 70% en clasificación manual
- **Tiempo promedio de resolución:** 6 h

---

## 🧩 Proyectos y Clientes Relacionados

- [[PROYECTO-EDIFICIO-ALTAMIRA]] — Conserjería residencial con 300+ departamentos
- [[CLIENTE-CONSTRUCTORA-NOVA]] — Gestión de tickets para faenas de construcción
- [[PROYECTO-MULTICANAL-NOTIFICACIONES]] — Infraestructura de notificaciones Telegram/Email
- [[PROYECTO-CONSERJERIA-ABC]] — Piloto con conserjería corporativa

---

## 🔗 Enlaces

- [[CATALOGO-PRODUCTOS-KLIPO]] — Catálogo completo de productos Klipo
- [[CATALOGO-INMOBILIARIABOT]] — Chatbot inmobiliario para clasificación de leads
- [[CATALOGO-KDS-COCINA]] — Pantalla digital de cocina

---

> 📌 *Este producto se integra con [[KLIPO-NOTIFICACIONES-MULTICANAL]] para envío de notificaciones y con [[KLIPO-INFRA-WEBHOOKS]] para recepción de tickets entrantes.*
