# 🧰 Manual de Herramientas para Agentes AI — Klipo SpA

> **Autor:** Romina · **Fecha:** 28 de junio de 2026  
> **Propósito:** Manual de uso, instalación y situaciones prácticas para las 3 herramientas instaladas en la infraestructura de agentes de Klipo.

---

## 📦 Inventario

| # | Herramienta | Tipo | Instalado en | Estado |
|---|-------------|------|-------------|--------|
| 1 | **last30days-skill** | Motor de investigación multi-fuente | `/root/last30days-skill` | ✅ Listo |
| 2 | **gstack** | Suite de desarrollo AI-assisted (YC) | `/root/gstack` | ⚠️ Requiere Bun + Claude Code |
| 3 | **Anthropic Cybersecurity Skills** | Biblioteca de 817 skills de ciberseguridad | `/root/Anthropic-Cybersecurity-Skills` | ✅ Listo |

---

## 1. last30days-skill

### 🎯 Qué es

Un motor de investigación agentic que busca **simultáneamente en Reddit, X/Twitter, YouTube, HN, Polymarket, GitHub, TikTok, Threads, y web general**, puntúa los resultados por upvotes, likes, y engagement real, y sintetiza todo en un solo brief.

**No es un buscador tradicional.** No indexa páginas web ni usa SEO. Busca lo que la gente real está diciendo, votando, y pagando en plataformas sociales.

**Creador:** Mike Van Horn (mvanhorn)  
**Estrellas GitHub:** #1 Repository of the Day (Trending)  
**Licencia:** MIT

### 🔧 Instalación

```bash
# Opción A: npx (recomendado para Claude Code)
npx skills add mvanhorn/last30days-skill -g

# Opción B: Ya clonado en /root/last30days-skill
cd /root/last30days-skill
# Requiere Python 3.12+
uv venv .venv --python /usr/bin/python3.12
source .venv/bin/activate
uv pip install -e .
```

### 🚀 Uso básico

```bash
# Desde Claude Code (slash command)
/last30days <tema>

# Desde CLI directa (scripting, cron)
cd /root/last30days-skill
source .venv/bin/activate
python3 skills/last30days/scripts/last30days.py "inteligencia artificial chile 2026" --emit=compact

# Con fuentes específicas
python3 skills/last30days/scripts/last30days.py "Klipo automatizacion" \
  --include-sources=reddit,x,youtube \
  --emit=markdown \
  --save-dir=/root/memoriarominaklipo/investigacion/
```

### 💼 Cuándo usarlo en Klipo

| Situación | Comando ejemplo | Valor para Klipo |
|-----------|----------------|------------------|
| **Pre-venta: investigar prospecto** | `/last30days "Nombre Empresa CEO"` | Llegar a la reunión sabiendo qué le preocupa al cliente esta semana |
| **Competitive intelligence** | `/last30days "automatizacion IA pymes chile" --include-sources=reddit,x` | Saber qué está usando la competencia, qué dicen los clientes |
| **Tendencias de mercado** | `/last30days "chatbot whatsapp restaurant" --emit=markdown --save-dir=~/investigacion` | Detectar oportunidades antes que la competencia |
| **Contenido para marketing** | `/last30days "automatizacion whatsapp negocio"` | Renata puede usar insights para contenido |
| **Due diligence técnica** | `/last30days "n8n vulnerability security" --include-sources=reddit,github,hackernews` | Verificar riesgos antes de recomendar tecnología |
| **Monitoreo de marca** | Watchlist programada con `LAST30DAYS_STORE` | Alertas cuando mencionen "Klipo" en Reddit/X |

### ⚙️ Configuración recomendada para Klipo

```bash
# ~/.config/last30days/.env
LAST30DAYS_MEMORY_DIR=/root/memoriarominaklipo/investigacion/last30days
FROM_BROWSER=off  # No tenemos navegador en el VPS
INCLUDE_SOURCES=reddit,x,youtube,web
```

### 📊 Modos de salida

| Flag | Formato | Cuándo |
|------|---------|--------|
| `--emit=compact` | Texto breve | Respuesta rápida en chat |
| `--emit=markdown` | Markdown completo | Guardar en vault, compartir |
| `--emit=html` | HTML renderizado | Enviar a cliente, publicar |
| `--emit=json` | JSON estructurado | Procesar con otro agente |

---

## 2. gstack (Garry Tan's Engineering Stack)

### 🎯 Qué es

Una colección de **~40 SKILL.md files** que convierten a Claude Code en un equipo virtual de ingeniería completo. Cada skill es un especialista con un rol definido: CEO reviewer, eng manager, diseñador, QA lead, release engineer, debugger, security officer.

**Creador:** Garry Tan (President & CEO de Y Combinator)  
**Estrellas GitHub:** Viral (YC-backed)  
**Licencia:** MIT

### 🔧 Instalación

```bash
# Requisito: Bun + Claude Code + Git
# La instalación estándar es vía Claude Code:

# Opción A: Instalación completa (requiere Claude Code)
git clone --single-branch --depth 1 https://github.com/garrytan/gstack.git ~/.claude/skills/gstack
cd ~/.claude/skills/gstack && ./setup

# Opción B: Ya clonado en /root/gstack (para referencia)
# No ejecutable sin Bun + Claude Code
```

> ⚠️ **Limitación actual:** gstack requiere Bun y Claude Code corriendo localmente. En nuestro VPS Linux sin entorno gráfico, no podemos ejecutar las skills de browser testing (`/qa`, `/browse`). Las skills de planificación y review sí funcionarían si instalamos Claude Code en el VPS.

### 🏗️ Skills disponibles

#### Planificación (pre-código)

| Skill | Qué hace | Útil para Klipo |
|-------|---------|-----------------|
| `/office-hours` | Reframing de idea de producto | Refinar oferta de automatización para clientes |
| `/plan-ceo-review` | Revisión nivel CEO: encontrar el producto 10-estrellas | Validar nuevas kolmenas/features |
| `/plan-eng-review` | Lock de arquitectura, edge cases, tests | Planificar implementaciones complejas |
| `/plan-design-review` | Evaluación de diseño 0-10 | Revisar dashboards y UI de agentes |
| `/autoplan` | CEO → diseño → eng → DX en un comando | Fast-track para proyectos nuevos |
| `/spec` | Convertir idea vaga en spec ejecutable | Documentar requerimientos de cliente |

#### Implementación + Review

| Skill | Qué hace | Útil para Klipo |
|-------|---------|-----------------|
| `/review` | Code review pre-merge | Revisar workflows n8n, código de agentes |
| `/codex` | Segunda opinión vía OpenAI Codex | Validar decisiones de arquitectura |
| `/investigate` | Debugging sistemático root-cause | Diagnosticar bugs en automatizaciones |
| `/design-review` | Auditoría visual live-site | Revisar interfaces de cliente |
| `/qa` | Abre browser real, encuentra bugs, corrige, verifica | Testing end-to-end de productos |
| `/qa-only` | Solo reporta bugs, no modifica código | Auditoría para entregables de cliente |

#### Release + Deploy

| Skill | Qué hace | Útil para Klipo |
|-------|---------|-----------------|
| `/ship` | Tests → review → push → PR | Estandarizar deploys |
| `/canary` | Monitoreo post-deploy | Verificar que automatizaciones no se rompan |

#### Seguridad + Scoping

| Skill | Qué hace | Útil para Klipo |
|-------|---------|-----------------|
| `/cso` | OWASP Top 10 + STRIDE security audit | Auditar kolmenas antes de entregar |
| `/careful` | Alertas antes de comandos destructivos | Proteger infraestructura |
| `/freeze` | Bloquear ediciones a un directorio | Modo seguro en prod |

### 💼 Cuándo usarlo en Klipo

| Situación | Skills a usar | Resultado esperado |
|-----------|---------------|-------------------|
| **Nuevo producto/kolmena** | `/office-hours` → `/autoplan` | Spec validada, arquitectura definida |
| **Antes de entregar a cliente** | `/review` + `/qa-only` + `/cso` | Código revisado, bugs encontrados, seguridad OK |
| **Debug de automatización rota** | `/investigate` | Root cause en minutos, no horas |
| **Mejora de producto existente** | `/plan-ceo-review` + `/plan-eng-review` | Feature priorizada y especificada |
| **Auditoría de seguridad** | `/cso` | Reporte OWASP + STRIDE para cliente enterprise |

---

## 3. Anthropic Cybersecurity Skills

### 🎯 Qué es

La biblioteca open-source más grande de **skills de ciberseguridad para agentes AI**: 817 skills en 29 dominios, todas mapeadas a 6 frameworks de industria (MITRE ATT&CK, NIST CSF 2.0, MITRE ATLAS, MITRE D3FEND, NIST AI RMF, MITRE F3).

Cada skill contiene:
- **YAML frontmatter** para descubrimiento rápido (~30 tokens por skill)
- **Workflow paso a paso** con comandos específicos
- **Prerrequisitos** y verificación de resultados
- **Referencias** a estándares y APIs

**Creador:** Mukul (mukul975) — proyecto comunitario, no afiliado a Anthropic  
**Skills:** 817 · **Dominios:** 29 · **Licencia:** Apache 2.0

### 🔧 Instalación

```bash
# Opción A: npx (recomendado para agentes)
npx skills add mukul975/Anthropic-Cybersecurity-Skills

# Opción B: Ya clonado en /root/Anthropic-Cybersecurity-Skills
# Listo para usar como referencia o cargar en agentes
```

### 📚 Dominios más relevantes para Klipo

| # | Dominio | Skills | Relevancia |
|---|---------|--------|------------|
| 1 | **AI Security** ⭐ | 14 | LLM red-teaming, prompt injection, MCP/agentic security, guardrails |
| 2 | **API Security** ⭐ | 28 | GraphQL, REST, OWASP API Top 10 |
| 3 | **Web Application Security** ⭐ | 42 | OWASP Top 10, SQLi, XSS, SSRF |
| 4 | **Cloud Security** | 66 | AWS, Azure, GCP hardening |
| 5 | **Supply Chain Security** ⭐ | 8 | SBOMs, SLSA/Sigstore, dependency confusion |
| 6 | **DevSecOps** | 18 | CI/CD security, Trivy, code signing |
| 7 | **Container Security** | 33 | K8s RBAC, image scanning, Falco |
| 8 | **Threat Intelligence** | 52 | STIX/TAXII, MISP, actor profiling |
| 9 | **Incident Response** | 26 | Breach containment, ransomware response |
| 10 | **SOC Operations** | 35 | Playbooks, escalation, alert triage |

### 🔍 Skills estrella para Klipo

```bash
# AI Security — las 14 skills más relevantes para nosotros
skills/ai-security/
├── red-teaming-llms-with-garak           # Auditar nuestras kolmenas
├── detecting-prompt-injection-attacks     # Proteger agentes
├── securing-mcp-servers                   # Hardening MCP
├── agentic-ai-security-testing            # Testing de agentes autónomos
├── implementing-ai-guardrails            # Guardrails para kolmenas
└── ... (9 más)

# Supply Chain Security
skills/supply-chain-security/
├── generating-and-verifying-sboms        # Bill of materials para software
├── verifying-build-provenance-with-slsa-sigstore  # Verificar builds
└── ... (6 más)
```

### 💼 Cuándo usarlo en Klipo

| Situación | Skills a usar | Valor |
|-----------|---------------|-------|
| **Auditar kolmena antes de entregar** | `red-teaming-llms-with-garak` + `detecting-prompt-injection-attacks` | Seguridad certificable para cliente |
| **Hardening de infraestructura** | `securing-mcp-servers` + `implementing-ai-guardrails` | Infraestructura blindada |
| **Venta enterprise** | `performing-security-assessment` + mapeo a NIST CSF | Demostrar compliance |
| **Respuesta a incidente** | `triaging-security-incident` + `incident-response-playbook` | Plan de acción inmediato |
| **Due diligence de vendor** | `assessing-third-party-risk` + `verifying-build-provenance` | Evaluar herramientas antes de adoptar |
| **Contenido marketing técnico** | Skills de AI Security como base para blog posts | Posicionar a Klipo como experto |

### 🎯 Estrategia de diferenciación para Klipo

La biblioteca de cybersecurity skills nos permite ofrecer un **add-on de seguridad** a nuestros clientes:

> **"Auditoría de Seguridad IA"** — $150.000 CLP adicional
> - Red-team del agente/kolmena con GARAK
> - Verificación de prompt injection
> - Reporte mapeado a OWASP Top 10 for LLM
> - Certificación de seguridad Klipo

---

## 📋 Matriz de decisión rápida

| Necesidad | Herramienta | Comando/Acción |
|-----------|-------------|----------------|
| Investigar prospecto antes de reunión | last30days | `/last30days "Nombre Empresa"` |
| Investigar tendencia de mercado | last30days | `/last30days "tema" --include-sources=reddit,x,youtube` |
| Planificar nueva feature/producto | gstack | `/office-hours` → `/autoplan` |
| Revisar código antes de deploy | gstack | `/review` |
| Auditar seguridad de kolmena | Anthropic Cyber Skills | Cargar `red-teaming-llms-with-garak` |
| Hardening de agente AI | Anthropic Cyber Skills | Cargar `securing-mcp-servers` + `implementing-ai-guardrails` |
| Debug de automatización rota | gstack | `/investigate` |
| QA de producto web | gstack | `/qa https://staging.klipo.io` |
| Security audit OWASP/STRIDE | gstack | `/cso` |
| Monitoreo de marca | last30days | Watchlist con `LAST30DAYS_STORE` |

---

## ⚡ Quick Setup para VPS Klipo

```bash
# 1. last30days-skill
cd /root/last30days-skill
uv venv .venv --python /usr/bin/python3.12
source .venv/bin/activate
uv pip install -e .
mkdir -p ~/.config/last30days
cat > ~/.config/last30days/.env << 'EOF'
LAST30DAYS_MEMORY_DIR=/root/memoriarominaklipo/investigacion/last30days
FROM_BROWSER=off
INCLUDE_SOURCES=reddit,x,youtube,web
EOF

# 2. gstack (solo referencia — requiere Claude Code + Bun)
# Ya clonado en /root/gstack

# 3. Anthropic Cybersecurity Skills
# Ya clonado en /root/Anthropic-Cybersecurity-Skills
# Validar skills:
cd /root/Anthropic-Cybersecurity-Skills
python3 tools/validate-skill.py --all 2>&1 | tail -5
```

---

## 🔗 Referencias cruzadas

- [[SKILLSPECTOR-AUDIT-2026-06-28]] — Resultados del scan de seguridad de nuestras skills
- [[ROMINA-MI-ALMA]] — Documentación central de Romina
- [[ROMINA-WORKFLOWS-N8N]] — Workflows n8n que pueden usar estas herramientas
- [[INFRA-YCLOUD-WHATSAPP]] — Infraestructura WhatsApp (migración pendiente)

---

*Parte del vault de [[ROMINA-MI-ALMA|Romina]] · Klipo SpA · Junio 2026*
