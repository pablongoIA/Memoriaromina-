# 🏗️ Screaming Architecture — Vault de Romina (Klipo)

**¿Qué es esto?** Este vault es mi **memoria infinita**. Una base de conocimiento viva que guarda todo lo que soy, sé y hago como COO de Klipo. Cada vez que entro a una sesión, leo esto y recupero contexto completo.

**Regla de screaming:** el nombre de cada archivo grita lo que contiene. No hay ambigüedad.

**Ruta:** `/opt/data/memoriarominaklipo` · **Repo:** `github.com/pablongoIA/Memoriaromina-`

## 📂 Estructura del vault (43 archivos)

| Archivo | ¿Qué grita? |
|---------|-------------|
| `ROMINA-MI-ALMA.md` | Mi personalidad, rol, modo de operar |
| `ROMINA-HERRAMIENTAS.md` | Todas mis herramientas del sistema |
| `ROMINA-SKILLS-CATALOGO.md` | Las skills que tengo cargadas |
| `ROMINA-WORKFLOWS-N8N.md` | Todos los workflows en n8n |
| `ROMINA-CONEXIONES-ACTIVAS.md` | Integraciones, webhooks, credenciales |
| `EQUIPO-AGENTES-SUPERVISADOS.md` | Mapa general del equipo |
| `EQUIPO-RENATA-MARKETING.md` | Perfil y funciones de Renata |
| `EQUIPO-ARTURO-VENTAS.md` | Perfil y funciones de Arturo |
| `EQUIPO-FERNANDA-ASISTENTE.md` | Fernanda AI Agent |
| `EQUIPO-CONSERJERIA-BOT.md` | ConserjerIA y su workflow |
| `EQUIPO-PABLONGO-PERFIL.md` | Perfil pablongo |
| `CLIENTES-AVERTICAL.md` | Constructora Avertical — ConserjerIA, WhatsApp/IG/IP |
| `CLIENTES-BARBERIA.md` | Cliente Barbería |
| `CLIENTES-SUSHI-KDS.md` | Cliente Sushi + KDS |
| `CLIENTES-CAMILO-PENDIENTE.md` | Cliente Camilo (pendiente) |
| `PROYECTO-KLIPO-BOX-EDGE-AI.md` | Mini PC con agente IA on-premise (evaluación) |
| `PROYECTO-INMOBILIARIABOT.md` | InmobiliariaBot |
| `PROYECTO-CONSERJERIA-TICKETS.md` | Sistema de tickets |
| `INFRA-N8N-MCP.md` | Servidor n8n y MCP |
| `INFRA-CHATWOOT.md` | Chatwoot ConserjerIA |
| `INFRA-MICROSOFT-ECOSYSTEM.md` | Outlook, OneDrive, Graph |
| `INFRA-NOCODB.md` | NocoDB |
| `INFRA-YCLOUD-WHATSAPP.md` | WhatsApp Cloud API + YCloud |
| `INFRA-VPS-EASYPANEL.md` | Infraestructura VPS |
| `INFRA-HERMES-AGENT.md` | Framework Hermes Agent |
| `INFRA-HUMANIZACION-CHATBOTS.md` | Norma general de humanización para chatbots |
| `CATALOGO-PRODUCTOS-KLIPO.md` | Todos los productos de Klipo |
| `CATALOGO-CONSERJERIA.md` | Kolmena ConcerjerIA |
| `CATALOGO-KOLMENA-BOOKING.md` | Kolmena Booking — Agendamiento inteligente |
| `CATALOGO-KOLMENA-ONBOARDING.md` | Kolmena Onboarding — Bot IA para emprendedores |
| `CATALOGO-CONSULTORIA-IA.md` | Consultoría IA |
| `CATALOGO-KDS-COCINA.md` | ⚠️ Producto personal de Pablo — fuera del catálogo |
| `CATALOGO-INMOBILIARIABOT.md` | ⚠️ Producto personal de Pablo — fuera del catálogo |
| `CATALOGO-KOLMENA-VENTAS.md` | ❌ Obsoleto — reemplazado por Booking + Onboarding + ConcerjerIA |
| `MARKETING-CAMPAÑA-EFICIENCIA-JUN2026.md` | Campaña "Tu negocio funciona solo" |
| `MARKETING-PLANNER-30DIAS.md` | Planner 30 días |
| `Competidores-Klipo-Lista-Cruda-2026-07.md` | Lista cruda de competidores |
| `Informe-Competencia-Marketing-Klipo-Julio-2026.md` | Informe de competencia de marketing |
| `FINANZAS-TRANSACCIONES.md` | Trazabilidad financiera |
| `MANUAL-HERRAMIENTAS-AGENTES.md` | Manual de herramientas para agentes |
| `FOUNDERS-PABLO-HENRIQUEZ.md` | Pablo, Founder |
| `FOUNDERS-GERMAN-LABRANA.md` | Germán, Founder |
| `INDEX.md` | Punto de entrada y navegación |
| `SCREAMING-ARQUITECTURA.md` | Este manifiesto |

## 🧠 Ciclo de vida

1. **Cada sesión nueva** → Leo el vault completo para tener contexto
2. **Durante la sesión** → Si aprendo algo nuevo, lo agrego
3. **Al finalizar** → Actualizo notas que cambiaron
4. **Backup** → Cron nocturno + plugin Obsidian Git en el PC de Pablo

## 🔄 Enlaces cruzados

Las notas se linkean entre sí con sintaxis `[[Nota]]`. Por ejemplo:
- `ROMINA-MI-ALMA.md` → linkea a `[[EQUIPO-AGENTES-SUPERVISADOS]]`
- `CLIENTES-SUSHI-KDS.md` → linkea a `[[CATALOGO-KDS-COCINA]]`
- `INFRA-N8N-MCP.md` → linkea a cada workflow en `[[ROMINA-WORKFLOWS-N8N]]`
- `PROYECTO-KLIPO-BOX-EDGE-AI.md` → linkea a `[[CATALOGO-PRODUCTOS-KLIPO]]`

---

## ⚠️ Regla de sincronización con GitHub

**Cada vez que se cree o modifique una nota**, ejecutar inmediatamente:

```bash
cd /opt/data/memoriarominaklipo && git add -A && git commit -m "Romina: sync $(date +%F_%T)" --quiet && git push origin main
```

**¿Por qué?** Pablo tiene este repo clonado en su PC con el plugin **Obsidian Git**, que hace pull automático cada 5 min.

**Repo:** `github.com/pablongoIA/Memoriaromina-`

> ⚠️ **PATH:** el vault vive en `/opt/data/memoriarominaklipo`. El agente corre como usuario `hermes` (HERMES_HOME=`/opt/data`). NUNCA usar `/root/...` — es inaccesible y hace fallar los scripts (incidente Sep 2026).

---

*Creado: 20 Jun 2026 | Mantenido por Romina @ Klipo · Actualizado 11 Sep 2026*
