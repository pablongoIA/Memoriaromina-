# 🤖 INFRA — Framework Hermes Agent

> **Framework:** Hermes Agent v0.16.0 (2026.6.5)
> **Creador:** Nous Research
> **Repositorio:** https://github.com/nousresearch/hermes-agent
> **Proyecto:** `/usr/local/lib/hermes-agent`
> **Python:** 3.11.15 · OpenAI SDK: 2.24.0

---

## 📌 ¿Qué es Hermes Agent?

Hermes Agent es un **framework open-source de IA para agentes autónomos** creado por Nous Research. Permite ejecutar agentes de IA que interactúan con múltiples plataformas de mensajería (Telegram, Discord, WhatsApp, Signal, etc.), ejecutan código, navegan la web, gestionan archivos, orquestan subagentes, programan tareas recurrentes (cronjobs) y se conectan a servidores MCP.

Hermes Agent es el **motor que ejecuta a Romina** en el ecosistema Klipo.

---

## ⚙️ Configuración Actual

| Parámetro | Valor |
|-----------|-------|
| **Proveedor** | DeepSeek |
| **Modelo** | `deepseek-v4-flash` |
| **Base URL** | `https://api.deepseek.com/v1` |
| **Perfil activo** | `romina` |
| **Gateway** | Telegram (✔ conectado) |
| **Versión** | v0.16.0 (225 commits behind upstream) |
| **Max turns por sesión** | 50 |
| **Gateway timeout** | 1800s (30 min) |
| **Reintentos API** | 3 |

---

## 🗺️ Paths Clave

| Propósito | Ruta |
|-----------|------|
| **Perfil Romina** | `~/.hermes/profiles/romina/` |
| **Config principal** | `~/.hermes/profiles/romina/config.yaml` |
| **Alma / Personalidad** | `~/.hermes/profiles/romina/SOUL.md` |
| **Skills instalados** | `~/.hermes/profiles/romina/skills/` (24 directorios) |
| **Sesiones (SQLite FTS5)** | `~/.hermes/profiles/romina/state.db` (~63 MB) |
| **Sesiones activas** | `~/.hermes/profiles/romina/sessions/` |
| **Memoria persistente** | `~/.hermes/profiles/romina/memories/` |
| **Cronjobs** | `~/.hermes/profiles/romina/cron/` |
| **Auth & tokens** | `~/.hermes/profiles/romina/auth.json` |
| **Gateway state** | `~/.hermes/profiles/romina/gateway_state.json` |
| **Channel directory** | `~/.hermes/profiles/romina/channel_directory.json` |
| **Config global Hermes** | `~/.hermes/config.yaml` |
| **Perfiles disponibles** | `~/.hermes/profiles/` |
| **Vault de conocimiento** | `/root/memoriarominaklipo/` |
| **Obsidian vault** | `/root/memoriaobsidianpablongo/` |

---

## 🏗️ Estructura de Configuración

El archivo `config.yaml` del perfil `romina` contiene las siguientes secciones principales:

| Sección | Descripción |
|---------|-------------|
| `model` | Provider + modelo + API key + base URL |
| `agent` | Límites: max_turns, timeouts, image_input_mode, tool_use_enforcement |
| `terminal` | Backend local, timeout 180s, docker container config |
| `web` | Backend de búsqueda web |
| `browser` | Navegador interactivo, engine auto, timeout 120s |
| `checkpoints` | Snapshots automáticos (max 50, 500MB total) |
| `compression` | Compresión de contexto automática (threshold 0.5) |
| `prompt_caching` | Cache TTL 5m, long-lived prefix 1h |
| `auxiliary` | Proveedores auxiliares: vision, web_extract, compression, mcp, skills_hub |
| `memory` | Memoria persistente activa (char_limit 2200, user_profile enabled) |
| `delegation` | Subagentes: max 3 concurrentes, orchestrator enabled, max_spawn_depth 1 |
| `skills` | External dirs, template_vars, guard_agent_created |
| `curator` | Curado automático cada 168h, archiva skills estancadas tras 90 días |
| `display` | Interfaz CLI, skin default, personality helpful |
| `tts` | Text-to-speech: provider piper, voz es_AR-daniela-high |
| `stt` | Speech-to-text: provider local (whisper base) |
| `telegram` | Reactions off, allowed_users, rich_messages |
| `approvals` | Modo manual, timeout 60s |
| `cron` | Wrap response true, max paralelo ilimitado |
| `kanban` | Dispatch each 60s en gateway, auto_decompose true, 3 per tick |
| `code_execution` | Mode project |
| `security` | tirith enabled, allow_private_urls false |
| `gateway` | HTTP enabled, port 8642, api_key configurada |
| `platform_toolsets` | Toolsets por plataforma (hermes-cli, hermes-telegram, etc.) |
| `mcp_servers` | Servidores MCP configurados |
| `custom_providers` | Proveedores personalizados (romina gpt5.4) |

---

## 🧠 Skills Instalados: 93 (19 categorías)

| Categoría | Skills | Descripción |
|-----------|--------|-------------|
| **autonomous-ai-agents** | 6 | Claude Code, Codex, Hermes Agent, Kanban, Klipo Onboarding, OpenCode |
| **creative** | 23 | Diagramas, ASCII art, video, cómics, infografías, diseño, p5js, pixel art, música, etc. |
| **data-science** | 1 | Jupyter Live Kernel |
| **devops** | 6 | Gateways, perfiles Hermes, n8n, Piper TTS, webhooks |
| **dogfood** | 1 | QA exploratorio |
| **email** | 1 | Himalaya CLI email |
| **gaming** | 2 | Minecraft server, Pokémon emulator |
| **github** | 5 | Auth, code review, issues, PR workflow, repo management |
| **mcp** | 1 | Native MCP client (stdio/HTTP) |
| **media** | 4 | GIFs, spectrograms, Spotify, YouTube |
| **mlops** | 14 | AudioCraft, Axolotl, DSPy, eval, fine-tuning, HuggingFace, llama.cpp, vLLM, etc. |
| **note-taking** | 1 | Obsidian vault access |
| **productivity** | 9 | Airtable, Google Workspace, Linear, Maps, Microsoft, Notion, PDF, PowerPoint |
| **red-teaming** | 1 | LLM jailbreak |
| **research** | 5 | arXiv, blogwatcher, llm-wiki, polymarket, paper writing |
| **smart-home** | 1 | Philips Hue |
| **social-media** | 1 | X/Twitter |
| **software-development** | 10 | Debug, skills authoring, plan, code review, subagents, TDD |
| **yuanbao** | 1 | Yuanbao messaging |

> 📖 Catálogo completo: [[ROMINA-SKILLS-CATALOGO]]

---

## 🛠️ Toolsets Disponibles

| Toolset | Herramientas | Propósito |
|---------|-------------|-----------|
| **Archivos** | `read_file`, `write_file`, `search_files`, `patch` | Lectura, escritura, búsqueda y edición quirúrgica de archivos |
| **Terminal** | `terminal`, `process`, `execute_code` | Shell Linux, procesos background, ejecución de código |
| **Automatización** | `cronjob`, `skill_manage`, `todo` | Tareas recurrentes, memoria procedural, task lists |
| **Subagentes** | `delegate_task` | Delegación a subagentes autónomos para trabajo paralelo |
| **Comunicación** | `send_message`, `text_to_speech` | Mensajería multiplataforma + texto a voz |
| **Búsqueda web** | `web_search` | Búsqueda en internet |
| **Navegador** | `browser_navigate`, `browser_snapshot`, `browser_click`, `browser_type`, `browser_scroll`, `browser_back`, `browser_press`, `browser_console`, `browser_get_images` | Navegación web interactiva completa |
| **Memoria** | `memory`, `session_search` | Memoria persistente entre sesiones y búsqueda FTS5 en historial |
| **Skills** | `skill_view`, `skills_list` | Carga y listado de skills (memoria procedural) |
| **MCP n8n** | 27 herramientas | Gestión completa de workflows n8n, data tables, nodos, ejecuciones |
| **Utilidad** | `clarify` | Pedir aclaraciones al usuario |

> 📖 Documentación detallada: [[ROMINA-HERRAMIENTAS]]

---

## 🔌 Conexiones MCP

| Servidor | Transporte | Estado |
|----------|-----------|--------|
| **n8n** | `https://agenteklipo-n8n.af8j8h.easypanel.host` | ✔ Habilitado (27 tools) |
| **chatwoot** | `node /opt/romina-tools/chatwoot-mcp/` | ✔ Habilitado |

El servidor MCP **n8n** expone herramientas para:
- Gestión de workflows (CRUD, activar/desactivar, ejecutar)
- Gestión de data tables (crear, insertar, renombrar columnas)
- Exploración de nodos y tipos
- Validación y testing de workflows
- SDK reference

---

## 🌐 Gateway y Plataformas

### Gateway activo
- **Plataforma:** Telegram (única plataforma conectada actualmente)
- **Bot token:** Configurado en `.env` como `TELEGRAM_BOT_TOKEN`
- **Estado:** `running` (PID 743011)
- **HTTP API:** Puerto 8642, API key configurada

### Canales activos en Telegram

| Canal | ID | Tipo |
|-------|----|------|
| **El Amo** (Pablo) | `6765685604` | DM |
| **Klipo Organización** | `-1003921022048` | Grupo (supergrupo) |
| **German G. Labrana Grundy** | `43383762` | DM |

### Plataformas configuradas (sin conexión activa)
Discord, WhatsApp, WhatsApp Cloud, Slack, Signal, Mattermost, Matrix, Home Assistant, Email, SMS, DingTalk, Feishu, WeCom, BlueBubbles, QQ Bot, Yuanbao, Google Chat, IRC, Line, ntfy, Photon, Simplex, Teams.

---

## 🧩 Características Principales

### ✅ Memoria Persistente
- **MEMORY.md** (2151 bytes) — memoria operativa del agente
- **USER.md** (1374 bytes) — perfil de usuario (Pablo Henríquez)
- `memory_enabled: true`, `user_profile_enabled: true`
- Write approval: desactivado
- Límite: 2200 caracteres por entrada de memoria

### ✅ Subagentes (Delegation)
- `orchestrator_enabled: true`
- `max_concurrent_children: 3`
- `max_async_children: 3`
- `max_spawn_depth: 1`
- `child_timeout_seconds: 600` (10 min por subagente)
- `max_iterations: 50`
- `inherit_mcp_toolsets: true` — los subagentes heredan MCP
- Perfecto para trabajo paralelo en tareas complejas

### ✅ Cronjobs
- Motor de cronjobs integrado, soporte para scripts y modo watchdog
- `max_parallel_jobs: null` (sin límite de paralelismo)
- `wrap_response: true`
- **Actualmente:** 0 jobs activos
- Soporte para scripts bash/python y modo sin agente (no_agent)

### ✅ Kanban Board
- Dispatch automático cada 60 segundos desde gateway
- Auto-decompose: 3 tareas por tick
- Worker logs rotativos (2MB)
- Failure limit: 2

### ✅ Session Store (SQLite + FTS5)
- Base de datos: `state.db` (~63 MB)
- Búsqueda full-text (FTS5 + trigram) sobre todas las sesiones pasadas
- Auto-prune: desactivado (retención 90 días)
- Compresión automática de contexto

### ✅ Checkpoints
- Hasta 50 snapshots automáticos
- Límite: 500MB total, 10MB por archivo
- Prune automático desactivado
- Retención: 7 días

### ✅ TTS / STT
- **Text-to-Speech:** Piper TTS, voz `es_AR-daniela-high` (español argentino)
- **Speech-to-Text:** Local (whisper base), también soporta OpenAI Whisper
- Altavoces adicionales: Edge, ElevenLabs, OpenAI, Gemini, xAI, Mistral, NeuTTS

### ✅ Curator Automático
- Curado de skills cada 168h (7 días)
- Skills estancadas → archivo tras 90 días
- Backup automático (5 copias)
- Prune de builtins habilitado

### ✅ Seguridad
- **Tirith:** Validación de políticas de seguridad en cada paso del agente
- **Command allowlist:** Restricciones sobre comandos shell destructivos
- **Approvals:** Modo manual con timeout 60s
- **Website blocklist:** Desactivado
- **Tool loop guardrails:** Alertas y hard stops ante loops de herramientas

---

## 🔐 Variables de Entorno (.env)

| Variable | Propósito |
|----------|-----------|
| `TELEGRAM_BOT_TOKEN` | Token del bot de Telegram de Romina |
| `TELEGRAM_ALLOWED_USERS` | IDs de usuarios permitidos (Pablo y Germán) |
| `TELEGRAM_HOME_CHANNEL` | Canal principal (DM de Pablo: 6765685604) |
| `DEEPSEEK_API_KEY` | API key para DeepSeek |
| `OBSIDIAN_VAULT_PATH` | Ruta al vault de conocimiento (`/root/memoriarominaklipo`) |
| `GIT_REPO_PATH` | Ruta al repositorio git del vault |

---

## 🔄 Estado Actual

| Componente | Estado |
|------------|--------|
| Hermes Agent v0.16.0 | ✅ Operativo |
| Proveedor DeepSeek v4 Flash | ✅ Conectado |
| Gateway Telegram | ✅ Running (PID 743011) |
| MCP n8n | ✅ Habilitado |
| MCP Chatwoot | ✅ Habilitado |
| Memoria persistente | ✅ Activa |
| Skills (93) | ✅ Cargadas |
| Cronjobs | ⚪ 0 activos |
| Subagentes | ✅ Listos (max 3 concurrentes) |
| Kanban Board | ✅ Activo (dispatch cada 60s) |

---

> **Links relacionados:**
> - [[ROMINA-HERRAMIENTAS]] — Catálogo completo de herramientas del sistema
> - [[ROMINA-SKILLS-CATALOGO]] — Skills instaladas por categoría
> - [[ROMINA-CONEXIONES-ACTIVAS]] — Conexiones y plataformas activas
> - [[INFRA-N8N-MCP]] — Infraestructura del servidor MCP n8n
> - [[INFRA-CHATWOOT]] — Infraestructura Chatwoot
> - [[INFRA-VPS-EASYPANEL]] — Infraestructura del VPS
> - [[EQUIPO-PABLONGO-PERFIL]] — Perfil del founder/operador
