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
| **Contacto** | Camilo Pérez · contacto@avertical.cl |
| **Facturación** | **Camilo Pérez** |
| **Fecha objetivo** | **1 octubre 2026** |
| **Producto** | [[CATALOGO-CONSERJERIA]] (ConserjerIA) |

---

## 🖥️ Infraestructura desplegada

| Componente | Detalle |
|-----------|---------|
| **Chatwoot** | Self-hosted en EasyPanel (cuenta #2) — [[INFRA-CHATWOOT]] |
| **Inboxes** | Email #4 · Telegram #2 · **WhatsApp Avertical** #3 (migrando de YCloud → API oficial Meta) |
| **Clasificador IA** | DeepSeek → RRHH / Operaciones / Contabilidad |
| **Tickets** | NocoDB + notificación Telegram/Email — [[PROYECTO-CONSERJERIA-TICKETS]] |
| **Teléfonos IP** | 15× Yealink SIP **T21P E2** (conexión aparte) |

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
| **WhatsApp** | ✅ Migrando a **API oficial de Meta directa** (sin BSP/YCloud). Cobro **por mensaje**: Marketing $0.0889 · Utility $0.0200 · Service **gratis** (ventana 24h) |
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

### Datos confirmados (11 Sep 2026)

| Dato | Valor |
|------|-------|
| Agentes Chatwoot | **3 internos** (inicialmente) |
| SLA | **Sí, requerido** → Enterprise (o SLA propio) |
| Volumen | **~100 msgs/día** (~3.000/mes, mayormente entrantes) |
| Teléfonos IP | **15**, uno **por área operativa** (conexión aparte) |
| Instagram | **1 cuenta** |
| WhatsApp | **1 número** (lo registra el cliente en Meta) |
| VPS | **Contabo** (más barato — Cloud VPS 10: 3 vCPU / 8 GB / $4.95) |

### Economía con datos reales (3 agentes + SLA)

| Escenario | Insumos/mes (CLP) | Margen a $1M |
|-----------|-------------------|--------------|
| Enterprise (SLA nativo) · 3 agentes | ~$306.000 | ~69% ✅ |
| Premium + SLA propio · 3 agentes | ~$78.000 | ~92% ✅ |
| Enterprise + Telefonía IP | ~$330.000 | ~67% ✅ |

**Licencia Chatwoot Enterprise:** 3 × $99 = $297/mes (~$282K CLP) — la pieza más cara.
**WhatsApp:** ~$20 USD/mes (casi todo Service gratis).

### 💰 Licencias Chatwoot (¿cuántas necesitamos?)

| Modelo | 3 agentes | 6 agentes | Límite |
|--------|-----------|-----------|--------|
| Community (self-hosted) | $0 | $0 | **Sin límite** |
| Premium ($19/agente) | $57 | $114 | Por agente |
| Enterprise ($99/agente) | $297 | $594 | Por agente |

**Respuesta clave:** en plan pagado **no existe "una licencia y el resto gratis"** (Chatwoot cobra por asiento). Pero **Community es gratis y sin límite de agentes** → si aceptamos SLA propio (ya en NocoDB/n8n), son **$0 de licencia** para cualquier cantidad de usuarios. Pagar solo si exigen **SLA nativo / SSO**.

**Caso "solo pagar 1 (el gerente) y el resto empleados gratis":** ❌ NO se puede. La licencia Enterprise cubre **todos los asientos** ("the correct number of user seats") y sus features (SLA) son **globales de la instalación** — no se activa solo para un usuario. 6 usuarios = $594/mes.
**Solución:** el gerente NO necesita Enterprise. Le damos **dashboard propio + reportes SLA por email** desde nuestra capa → Chatwoot en **Community ($0)** para los empleados.

### Pendientes de cotización

- Verificación de Meta (Business Manager) para la WhatsApp Cloud API directa
- Troncal SIP chilena (proveedor local)
- Costo de implementación de telefonía (20 Yealink + puente PBX↔Chatwoot)
- Confirmar si el VPS Contabo actual tiene ≥8 GB (o sumar VPS para PBX)

---

### ✅ Factibilidad verificada (docs oficiales)

| Canal | ¿Se conecta a Chatwoot? | Método |
|-------|------------------------|--------|
| WhatsApp Cloud API (Meta) | ✅ Sí (nativo) | Embedded Signup o Manual (Phone Number ID + WABA ID + token) |
| Instagram (1 cuenta) | ✅ Sí (nativo, v4.1+) | Instagram Business Login + app Meta + review |
| Email + Telegram | ✅ Ya activo | Inboxes #4 y #2 |
| **20 teléfonos IP SIP** | ❌ **No** | Requieren PBX aparte (SIP/Asterisk no soportado) → **cotización separada** |

Informe con bifurcación de costos + 10 preguntas: `/opt/data/klipo-research/avertical-factibilidad-costos.html`

### ❗ 10 preguntas vitales (para cerrar cotización)

1. ¿1 número WhatsApp central o uno por comunidad? ¿cuántos?
2. ¿Estado del número: app WhatsApp Business o ya en Cloud API (YCloud)?
3. ¿Titular del Meta Business Manager: Avertical o Klipo?
4. ¿Volumen real de mensajes/mes y % iniciado por la empresa?
5. ¿SLA exacto por área (primera respuesta / resolución)?
6. ¿Nº de agentes definitivos y roles/permisos?
7. ¿Necesitan SSO/SAML (identidad corporativa)?
8. ¿15 teléfonos IP: qué áreas y cuántos por área? ¿ya físicos?
9. ¿Números telefónicos actuales a portar? ¿proveedor/troncal?
10. ¿Recursos del VPS y si autorizan VPS aparte para el PBX?

### ⚠️ Nota de migración WhatsApp

El número está hoy en Cloud API vía YCloud. Chatwoot advierte que migrar requiere **Embedded Signup/Coexistence** (no el flujo manual si el número está en la app). Revisar estado exacto en Meta antes de tocar nada.

---

### ✅ SLA sin Enterprise (cómo lo hacemos)

**Chatwoot Community ya mide lo que Avertical pide** (sin pagar, sin otra DB, sin plugin):

| Métrica | Dónde |
|---------|-------|
| **Tiempo de primera respuesta** (First Response Time) | Reports → Conversations/Agents (nativo) |
| **Tiempo de resolución** (Resolution Time) | Reports → Conversations/Agents (nativo) |
| Por agente / inbox / equipo + export CSV | Reports (nativo) |

**Lo único que NO trae Community es la "meta + alerta"** (SLA policy). Eso hay que **implementarlo desde cero** — la base NocoDB y el workflow n8n del SLA solo están **documentados en el vault, NO están corriendo**. Qué hay que construir:

1. **Base de tickets** (NocoDB) → hay que levantarla (columnas: id, conversation_id, área, meta_respuesta, meta_resolucion, abierto_en, primera_respuesta_en, resuelto_en, estado_sla).
2. **Workflow n8n** → escucha webhooks de Chatwoot (`message_created`, `conversation_resolved`), registra los 3 timestamps, compara contra meta, alerta por Telegram/email.
3. **Dashboard/reporte** para el gerente.

**¿Otra base de datos?** Sí, hace falta una — recomendamos **NocoDB** (visual, ya documentada, sirve de base y de pantalla para el gerente). **¿Plugin GitHub?** No.

---

## 🔗 Enlaces del vault

- [[CATALOGO-CONSERJERIA]] — Producto ConserjerIA
- [[INFRA-CHATWOOT]] — Infraestructura Chatwoot
- [[INFRA-YCLOUD-WHATSAPP]] — WhatsApp Cloud API + YCloud
- [[EQUIPO-CONSERJERIA-BOT]] — Bot ConserjerIA
- [[PROYECTO-CONSERJERIA-TICKETS]] — Sistema de tickets

---

*Parte del vault de [[ROMINA-MI-ALMA|Romina]] · Klipo SpA*
