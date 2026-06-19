# INFRA-MICROSOFT-ECOSYSTEM.md — Ecosistema Microsoft 365 de Klipo

> **Última actualización:** 20 de junio de 2026
> **Responsable:** Romina — agente de Klipo
> **Correos involucrados:** `phenriquez@klipo.org` (activo), `romina@klipo.org` (pendiente)

---

## 1. Cuentas de Correo

| Cuenta | Estado | Uso |
|--------|--------|-----|
| `phenriquez@klipo.org` | ✅ Activo — OAuth2 configurado en n8n | Envío, lectura de bandeja de entrada, lectura de calendario |
| `romina@klipo.org` | ⏳ Pendiente — OAuth2 sin configurar | Por integrar |

---

## 2. Credenciales OAuth2 (Microsoft Graph)

Todas las credenciales están configuradas como **Bearer tokens OAuth2** dentro de los workflows de n8n.

| ID Interno | Recurso | Propósito | Token/Endpoint |
|-----------|---------|-----------|----------------|
| `nz8m8eQqDHmdMTvs` | OneDrive | Webhook de subida de archivos | OAuth2 vía n8n |
| `C1vpoBquNs7QuWMq` | OneDrive | Listado de archivos | OAuth2 vía n8n |
| `Y0eW4GCMwnvGSACD` | Graph API | Proxy Graph — llamado genérico a Microsoft Graph | Bearer token |
| `m2kQsFxsnowFm2RC` | Outlook Mail | Leer bandeja de entrada (Inbox) | OAuth2 vía n8n |
| `L9v1yfyVf6PiFqmk` | Outlook Calendar | Leer calendario | OAuth2 vía n8n |
| `7sCVc7XUTs11z3QT` | Outlook Mail | Envío de correos | OAuth2 vía n8n |

### Detalle por conexión

| Recurso | ID Webhook/Credencial | Método | Endpoint Graph |
|---------|----------------------|--------|----------------|
| OneDrive Upload | `nz8m8eQqDHmdMTvs` | Webhook (subscription) | `POST /v1.0/subscriptions` |
| OneDrive List | `C1vpoBquNs7QuWMq` | Graph API List | `GET /v1.0/me/drive/root/children` |
| Graph Proxy | `Y0eW4GCMwnvGSACD` | Proxy genérico | `https://graph.microsoft.com/v1.0/...` |
| Leer Inbox | `m2kQsFxsnowFm2RC` | Graph API Mail | `GET /v1.0/me/mailFolders/inbox/messages` |
| Leer Calendario | `L9v1yfyVf6PiFqmk` | Graph API Calendar | `GET /v1.0/me/calendar/events` |
| Envío Correos | `7sCVc7XUTs11z3QT` | Graph API Send | `POST /v1.0/me/sendMail` |

---

## 3. OneDrive — Carpeta Compartida

| Ítem | Valor |
|------|-------|
| **Nombre** | Recursos Visuales |
| **Drive ID** | `01W6IV7ZG7RWX2V37L3BGI4CNCGLT6G42E` |
| **Propósito** | Almacenamiento de assets visuales, imágenes, recursos gráficos de Klipo |
| **Acceso** | Vía webhooks de subida (`nz8m8eQqDHmdMTvs`) y listado (`C1vpoBquNs7QuWMq`) |

---

## 4. Webhooks Activos

| Webhook ID | Recurso | Evento | Estado |
|-----------|---------|--------|--------|
| `nz8m8eQqDHmdMTvs` | OneDrive | Subida de archivos (file upload) | ✅ Activo |
| `C1vpoBquNs7QuWMq` | OneDrive | Listado de archivos (file listing) | ✅ Activo |

Ambos webhooks se ejecutan desde workflows en **n8n** usando autenticación OAuth2.

---

## 5. Servicios Microsoft 365 Integrados

| Servicio | Estado | Detalle |
|----------|--------|---------|
| **Outlook Mail** | ✅ Integrado | Envío (`7sCVc7XUTs11z3QT`) y lectura (`m2kQsFxsnowFm2RC`) |
| **Outlook Calendar** | ✅ Integrado | Lectura de eventos (`L9v1yfyVf6PiFqmk`) |
| **OneDrive** | ✅ Integrado | Webhooks de subida y listado |
| **Graph API** | ✅ Integrado | Proxy genérico (`Y0eW4GCMwnvGSACD`) |

---

## 6. Pendientes

- [ ] **Configurar OAuth2 para `romina@klipo.org`** — pendiente de integración
- [ ] Verificar expiración de tokens OAuth2 actuales
- [ ] Documentar scopes exactos de cada permiso Graph
- [ ] Agregar refresh token rotation automática si no existe

---

## 7. Stack Tecnológico

- **Orquestación:** n8n (self-hosted en EasyPanel)
- **Autenticación:** OAuth2 vía Microsoft Identity Platform
- **APIs:** Microsoft Graph API v1.0
- **Webhooks:** Subscriptions Graph API (OneDrive)
- **Correo base:** phenriquez@klipo.org (cuenta Microsoft 365 Business)
