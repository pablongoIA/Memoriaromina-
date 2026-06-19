# INFRA-VPS-EASYPANEL.md — Servicios Hosteados en EasyPanel

> **Última actualización:** 20 de junio de 2026
> **Plataforma:** EasyPanel (VPS autogestionado)
> **Dominio base:** `af8j8h.easypanel.host` / `wlzkwl.easypanel.host`

---

## 1. Resumen de Servidores

| Servicio | URL | Propósito | Estado |
|----------|-----|-----------|--------|
| **n8n** | `https://agenteklipo-n8n.af8j8h.easypanel.host` | Automatización y orquestación de workflows | ✅ Activo |
| **NocoDB** | `https://agenteklipo-nocodb.af8j8h.easypanel.host` | Base de datos visual / no-code backend | ✅ Activo |
| **Chatwoot** | `https://ethos-chatwoot.wlzkwl.easypanel.host` | Plataforma de atención al cliente / chatbot | ✅ Activo |

---

## 2. Detalle por Servicio

### 2.1 n8n — Orquestación de Automatizaciones

| Campo | Valor |
|-------|-------|
| **URL** | `https://agenteklipo-n8n.af8j8h.easypanel.host` |
| **Propósito** | Automatización de flujos de trabajo: integración Microsoft 365, OneDrive, email, calendario, webhooks Graph API |
| **Workflows activos** | OneDrive Upload/Lister, Graph Proxy, Outlook Mail (send/read), Calendar Reader |
| **Stack** | n8n (Node.js + TypeScript) sobre Docker |
| **Autenticación** | OAuth2 Microsoft, Bearer tokens |
| **Puerto interno** | 5678 (n8n por defecto) |
| **Base de datos** | SQLite (por defecto en EasyPanel) o PostgreSQL si configurado |

### 2.2 NocoDB — Base de Datos No-Code

| Campo | Valor |
|-------|-------|
| **URL** | `https://agenteklipo-nocodb.af8j8h.easypanel.host` |
| **Propósito** | Gestión visual de datos, tablas compartidas, backend sin código para Klipo |
| **Stack** | NocoDB (Node.js + Vue.js) sobre Docker |
| **Base de datos** | SQLite embebida o MySQL/PostgreSQL externo |
| **Casos de uso típicos** | CRM ligero, inventario de assets, seguimiento de tareas |

### 2.3 Chatwoot — Atención al Cliente

| Campo | Valor |
|-------|-------|
| **URL** | `https://ethos-chatwoot.wlzkwl.easypanel.host` |
| **Propósito** | Plataforma omnicanal de atención al cliente / chatbot — gestión de conversaciones con clientes de Klipo |
| **Stack** | Chatwoot (Ruby on Rails + Vue.js) sobre Docker |
| **Canales soportados** | Web, Email, WhatsApp, Telegram, Facebook, Twitter (según configuración) |
| **Base de datos** | PostgreSQL |

---

## 3. Stack Tecnológico General

| Componente | Tecnología |
|------------|-----------|
| **Plataforma hosting** | EasyPanel (panel de control VPS con Docker Swarm) |
| **Contenedorización** | Docker + Docker Compose |
| **Orquestación contenedores** | EasyPanel Manager (interfaz propia sobre Docker) |
| **Proxy reverso** | Traefik / Caddy (gestionado por EasyPanel) |
| **SSL/TLS** | Let's Encrypt (automático vía EasyPanel) |
| **Sistema operativo VPS** | Linux (Ubuntu Server LTS, probablemente 22.04 o 24.04) |
| **Almacenamiento** | Volúmenes Docker persistentes en disco del VPS |

---

## 4. Diagrama de Arquitectura

```
                      ┌──────────────────────┐
                      │      EasyPanel       │
                      │  (Panel de Control)  │
                      └──────────┬───────────┘
                                 │
                 ┌───────────────┼───────────────┐
                 │               │               │
        ┌────────┴───────┐ ┌────┴───────┐ ┌─────┴────────┐
        │     n8n        │ │  NocoDB    │ │   Chatwoot   │
        │ Orchestrador   │ │ DB Visual  │ │  Atención    │
        │ Workflows      │ │ No-Code    │ │   Cliente    │
        └────────┬───────┘ └────────────┘ └──────────────┘
                 │
    ┌────────────┼────────────────────────┐
    │            │                        │
┌───┴───┐  ┌────┴─────┐          ┌───────┴──────┐
│Outlook│  │ OneDrive │          │ Graph API   │
│ Mail  │  │ Webhooks │          │  Proxy      │
└───────┘  └──────────┘          └─────────────┘
```

---

## 5. Notas Operativas

- Todos los servicios corren como contenedores Docker gestionados por EasyPanel.
- EasyPanel provee SSL automático vía Let's Encrypt para cada subdominio.
- Los webhooks de OneDrive apuntan a endpoints expuestos por n8n en `agenteklipo-n8n.af8j8h.easypanel.host`.
- Es posible acceder a los logs de cada servicio desde el panel de EasyPanel.
- Se recomienda monitorear el uso de disco y memoria del VPS periódicamente.

---

## 6. Pendientes

- [ ] Documentar credenciales de acceso a EasyPanel (usuario administrador)
- [ ] Verificar si existe backup automático de los volúmenes Docker
- [ ] Confirmar versión exacta de cada servicio (n8n, NocoDB, Chatwoot)
- [ ] Evaluar necesidad de escalamiento (recursos del VPS)
