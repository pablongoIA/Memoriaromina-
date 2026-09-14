# 🏗️ CLIENTES-AVERTICAL — Constructora Avertical

> **Estado:** 🟢 Activo — implementando ConserjerIA (CRM omnicanal con IA)
> **Última actualización:** 11 Sep 2026
> **Contacto cliente:** contacto@avertical.cl · Camilo (contraparte técnica)

---

## 📋 Ficha del cliente

| Atributo | Detalle |
|----------|---------|
| **Nombre** | Avertical (constructora) |
| **Rubro** | Construcción / administración de comunidades |
| **Escala** | ~**100 comunidades** |
| **Necesidad** | Manejar la mensajería entre comunidades y con la constructora |
| **Contacto** | Camilo (consiguió los teléfonos IP) · contacto@avertical.cl |
| **Producto** | [[CATALOGO-CONSERJERIA]] (ConserjerIA) |

---

## 🖥️ Infraestructura desplegada

| Componente | Detalle |
|-----------|---------|
| **Chatwoot** | Self-hosted en EasyPanel (cuenta #2) — [[INFRA-CHATWOOT]] |
| **Inboxes** | Email #4 · Telegram #2 · **WhatsApp Avertical** #3 (vía YCloud) |
| **Clasificador IA** | DeepSeek → RRHH / Operaciones / Contabilidad |
| **Tickets** | NocoDB + notificación Telegram/Email — [[PROYECTO-CONSERJERIA-TICKETS]] |
| **Teléfonos IP** | 20× Yealink SIP **T21P E2** (aún sin integrar) |

### Agentes en Chatwoot

| ID | Nombre | Rol |
|:--:|--------|-----|
| 6 | Bernardo Vasquez | RRHH |
| 7 | Jose Luis Perez | Operaciones |
| 8 | Claudia Pandelara | Contabilidad |
| 4 | Camilo Perez | Admin / Fallback |

### Workflows n8n

| Workflow | ID |
|----------|:--:|
| ConserjerIA - Chatwoot Classifier | `io3zUp93pn1l0Mhf` |
| ConserjerIA - WhatsApp Avertical | `rjShJbNU9csA6G9k` |
| ConserjerIA - Agent Bot Auto-Reply | `Elec7nQGXnWhawat` |

---

## 🔎 Evaluación de capacidades (Sep 2026)

Informe completo: `/opt/data/klipo-research/informe-avertical-chatwoot.html`

### Hallazgos clave

| Tema | Conclusión |
|------|-----------|
| **WhatsApp** | ✅ Ya funciona (YCloud). Cobro **por mensaje** (Meta): Marketing $0.0889 · Utility $0.0200 · Service **gratis** (ventana 24h) |
| **Instagram** | ✅ Viable. Requiere cuenta Business + app Meta verificada (tarda). Método: Instagram Business Login (v4.1+) |
| **Teléfonos IP (Yealink SIP)** | ❌ **NO se conectan a Chatwoot** — Chatwoot no soporta SIP/Asterisk (issue #7855 rechazado). Requieren PBX aparte (FreePBX/3CX) + troncal SIP + puente custom |
| **Voz Chatwoot** | Existe pero es softphone en navegador (Twilio/WhatsApp Calling), de pago — no deskphones |
| **Licencia Chatwoot** | Community $0 · Premium $19 · Enterprise $99 (por agente/mes) |

### Costos y precio

- **Precio propuesto:** $800K–$1.2M CLP/mes
- **Insumos estimados** (Community, 5 agentes): ~$66K CLP/mes → margen ~93%
- **Riesgo:** si exigen SLA/SSO (→ Enterprise $99/agente) o 20+ usuarios, el margen se aprieta o da pérdida
- **Telefonía IP** = proyecto **aparte** (Fase 2), no incluido en el paquete digital

### Precios de referencia (CLP aprox, 1 USD ≈ 950)

| Ítem | Precio |
|------|--------|
| Chatwoot Enterprise | $99 USD/agente/mes (~$94K CLP) |
| WhatsApp Marketing Chile | $0.0889 USD/msg (~$84 CLP) |
| WhatsApp Utility Chile | $0.0200 USD/msg (~$19 CLP) |
| Twilio número Chile | $7 USD/mes |
| Twilio recibir llamada | $0.0107 USD/min |
| 3CX (PBX 20 usuarios) | ~$195 USD/mes (FreePBX = gratis) |

### Preguntas abiertas (pendientes con Pablo/Avertical)

1. Nº de usuarios/agentes de Chatwoot
2. ¿SLA / SSO / auditoría? (define plan)
3. Volumen mensual de WhatsApp (marketing vs service)
4. Teléfonos IP: ¿oficina central o conserjerías por comunidad?
5. Instagram: ¿1 cuenta o por comunidad?
6. WhatsApp: ¿número central o por comunidad?
7. Recursos del VPS

---

## 🔗 Enlaces del vault

- [[CATALOGO-CONSERJERIA]] — Producto ConserjerIA
- [[INFRA-CHATWOOT]] — Infraestructura Chatwoot
- [[INFRA-YCLOUD-WHATSAPP]] — WhatsApp Cloud API + YCloud
- [[EQUIPO-CONSERJERIA-BOT]] — Bot ConserjerIA
- [[PROYECTO-CONSERJERIA-TICKETS]] — Sistema de tickets

---

*Parte del vault de [[ROMINA-MI-ALMA|Romina]] · Klipo SpA*
