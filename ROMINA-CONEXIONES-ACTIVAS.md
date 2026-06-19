# ROMINA-CONEXIONES-ACTIVAS.md — Conexiones Activas de Romina

> **Última actualización:** 20 de junio de 2026
> **Propósito:** Archivo central que lista todas las conexiones activas de Romina — servicios, API, webhooks, tokens y estado actual.
> **Perfil de ejecución:** `romina` (Hermes Agent)

---

## 1. Tabla Maestra de Conexiones

| Conexión | Tipo | Estado | URL / Endpoint | ID / Token |
|----------|------|--------|----------------|------------|
| **OneDrive — Upload Webhook** | Webhook (Graph Subscription) | ✅ Activo | `POST /v1.0/subscriptions` → n8n | `nz8m8eQqDHmdMTvs` |
| **OneDrive — List Files** | Graph API (GET) | ✅ Activo | `GET /v1.0/me/drive/root/children` → n8n | `C1vpoBquNs7QuWMq` |
| **Graph API — Proxy** | Proxy Genérico | ✅ Activo | `https://graph.microsoft.com/v1.0/...` → n8n | `Y0eW4GCMwnvGSACD` |
| **Email — Envío** | Graph API (SendMail) | ✅ Activo | `POST /v1.0/me/sendMail` → n8n | `7sCVc7XUTs11z3QT` |
| **Email — Lectura Inbox** | Graph API (GET) | ✅ Activo | `GET /v1.0/me/mailFolders/inbox/messages` → n8n | `m2kQsFxsnowFm2RC` |
| **Calendario — Lectura** | Graph API (GET) | ✅ Activo | `GET /v1.0/me/calendar/events` → n8n | `L9v1yfyVf6PiFqmk` |
| **Telegram — Grupo Klipo Organización** | Bot Telegram | ✅ Activo | `t.me/<grupo_klipo_organizacion>` | Token de bot Hermes |
| **n8n — Orquestador** | Workflow Engine (self-hosted) | ✅ Activo | `https://agenteklipo-n8n.af8j8h.easypanel.host` | — |
| **NocoDB — Base de Datos** | DB Visual No-Code | ✅ Activo | `https://agenteklipo-nocodb.af8j8h.easypanel.host` | — |
| **Chatwoot — Atención Cliente** | Plataforma CRM/Chat | ✅ Activo | `https://ethos-chatwoot.wlzkwl.easypanel.host` | — |

---

## 2. Detalle por Conexión

### 2.1 Microsoft Graph — OneDrive

| Conexión | Webhook/Credencial | Método | Estado |
|----------|-------------------|--------|--------|
| **Upload Webhook** | `nz8m8eQqDHmdMTvs` | Graph Subscription (push) | ✅ Activo — recibe notificaciones de subida |
| **List Files** | `C1vpoBquNs7QuWMq` | Graph API (polling) | ✅ Activo — lista archivos de OneDrive |
| **Carpeta destino** | `01W6IV7ZG7RWX2V37L3BGI4CNCGLT6G42E` | Drive ID | ✅ Recursos Visuales |

### 2.2 Microsoft Graph — Proxy

| Conexión | ID | Endpoint Base | Estado |
|----------|----|---------------|--------|
| **Graph Proxy** | `Y0eW4GCMwnvGSACD` | `https://graph.microsoft.com/v1.0/` | ✅ Activo — llamadas genéricas a Graph API |

### 2.3 Microsoft Graph — Email

| Conexión | ID | Endpoint | Estado |
|----------|----|----------|--------|
| **Envío de Correos** | `7sCVc7XUTs11z3QT` | `POST /v1.0/me/sendMail` | ✅ Activo — envía correos desde `phenriquez@klipo.org` |
| **Lectura de Inbox** | `m2kQsFxsnowFm2RC` | `GET /v1.0/me/mailFolders/inbox/messages` | ✅ Activo — lee bandeja de entrada |

### 2.4 Microsoft Graph — Calendario

| Conexión | ID | Endpoint | Estado |
|----------|----|----------|--------|
| **Lectura de Calendario** | `L9v1yfyVf6PiFqmk` | `GET /v1.0/me/calendar/events` | ✅ Activo — consulta eventos del calendario |

### 2.5 Telegram

| Conexión | Plataforma | Grupo/Channel | Estado |
|----------|-----------|---------------|--------|
| **Bot Hermes** | Telegram | Klipo Organización (grupo) | ✅ Activo — comunicación con el equipo Klipo |

### 2.6 Servicios EasyPanel (n8n como backbone)

| Servicio | URL | Rol en las conexiones |
|----------|-----|----------------------|
| **n8n** | `https://agenteklipo-n8n.af8j8h.easypanel.host` | Orquesta todos los webhooks y llamadas Graph API |
| **NocoDB** | `https://agenteklipo-nocodb.af8j8h.easypanel.host` | Almacenamiento de datos estructurados |
| **Chatwoot** | `https://ethos-chatwoot.wlzkwl.easypanel.host` | Atención al cliente vía chat |

---

## 3. Credenciales

| Tipo | Descripción | Cuenta/Recurso | Estado |
|------|-------------|----------------|--------|
| **OAuth2** | Microsoft Identity Platform | `phenriquez@klipo.org` | ✅ Configurado en n8n |
| **OAuth2** | Microsoft Identity Platform | `romina@klipo.org` | ⏳ Pendiente |
| **Bearer Token** | Graph API Proxy | `Y0eW4GCMwnvGSACD` | ✅ Activo |
| **Bot Token** | Telegram Bot | Hermes Agent profile `romina` | ✅ Activo |

---

## 4. Flujo General de Conexiones

```
Telegram (Klipo Org)
     │
     ▼
  Romina (Hermes Agent)
     │
     ├──► n8n (EasyPanel)
     │       ├──► OneDrive Upload Webhook (nz8m8eQqDHmdMTvs)
     │       ├──► OneDrive List (C1vpoBquNs7QuWMq)
     │       ├──► Graph Proxy (Y0eW4GCMwnvGSACD)
     │       ├──► Email Send (7sCVc7XUTs11z3QT)
     │       ├──► Email Read Inbox (m2kQsFxsnowFm2RC)
     │       └──► Calendar Read (L9v1yfyVf6PiFqmk)
     │
     ├──► NocoDB (Base de datos visual)
     │
     └──► Chatwoot (Atención al cliente)
```

---

## 5. Pendientes

- [ ] **Configurar OAuth2 para `romina@klipo.org`** — conexión pendiente
- [ ] Documentar scopes exactos de cada permiso OAuth2
- [ ] Agregar monitoreo de expiración de tokens Bearer
- [ ] Verificar conectividad del bot de Telegram (token vigente)
- [ ] Evaluar si NocoDB y Chatwoot tienen conexión directa con Romina o solo mediadas por n8n

---

## 6. Historial de Cambios

| Fecha | Cambio | Autor |
|-------|--------|-------|
| 2026-06-20 | Creación inicial del documento | Hermes Agent (Romina) |
