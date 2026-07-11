# 🏗️ Screaming Architecture — Vault de Romina (Klipo)

**¿Qué es esto?** Este vault es mi **memoria infinita**. Una base de conocimiento viva que guarda todo lo que soy, sé y hago como COO de Klipo. Cada vez que entro a una sesión, leo esto y recupero contexto completo.

**Regla de screaming:** el nombre de cada archivo grita lo que contiene. No hay ambigüedad.

## 📂 Estructura del vault

| Archivo | ¿Qué grita? |
|---------|-------------|
| `ROMINA-MI-ALMA.md` | Mi personalidad, rol, modo de operar |
| `ROMINA-HERRAMIENTAS.md` | Todas mis herramientas del sistema |
| `ROMINA-SKILLS-CATALOGO.md` | Las 93 skills que tengo cargadas |
| `ROMINA-WORKFLOWS-N8N.md` | Todos los workflows en n8n |
| `ROMINA-CONEXIONES-ACTIVAS.md` | Integraciones, webhooks, credenciales |
| `EQUIPO-AGENTES-SUPERVISADOS.md` | Mapa general del equipo |
| `EQUIPO-RENATA-MARKETING.md` | Perfil y funciones de Renata |
| `EQUIPO-ARTURO-VENTAS.md` | Perfil y funciones de Arturo |
| `EQUIPO-FERNANDA-ASISTENTE.md` | Fernanda AI Agent |
| `EQUIPO-CONSERJERIA-BOT.md` | ConserjerIA y su workflow |
| `EQUIPO-PABLONGO-PERFIL.md` | Perfil pablongo |
| `CLIENTES-BARBERIA.md` | Cliente Barbería |
| `CLIENTES-SUSHI-KDS.md` | Cliente Sushi + KDS |
| `CLIENTES-CAMILO-PENDIENTE.md` | Cliente Camilo (pendiente) |
| `PROYECTO-INMOBILIARIABOT.md` | InmobiliariaBot |
| `PROYECTO-CONSERJERIA-TICKETS.md` | Sistema de tickets |
| `INFRA-N8N-MCP.md` | Servidor n8n y MCP |
| `INFRA-CHATWOOT.md` | Chatwoot ConserjerIA |
| `INFRA-MICROSOFT-ECOSYSTEM.md` | Outlook, OneDrive, Graph |
| `INFRA-NOCODB.md` | NocoDB |
| `INFRA-YCLOUD-WHATSAPP.md` | WhatsApp Cloud API + YCloud — configuración, restricciones y alternativas móvil |
| `INFRA-VPS-EASYPANEL.md` | Infraestructura VPS |
| `INFRA-HERMES-AGENT.md` | Framework Hermes Agent |
| `INFRA-HUMANIZACION-CHATBOTS.md` | Norma general de humanización para todos los chatbots |
| `CATALOGO-PRODUCTOS-KLIPO.md` | Todos los productos de Klipo |
| `CATALOGO-KOLMENA-VENTAS.md` | Kolmena Ventas |
| `CATALOGO-INMOBILIARIABOT.md` | InmobiliariaBot |
| `CATALOGO-CONSERJERIA.md` | ConcerjerIA |
| `CATALOGO-KDS-COCINA.md` | KDS Cocina |
| `CATALOGO-CONSULTORIA-IA.md` | Consultoría IA |
| `CATALOGO-KOLMENA-BOOKING.md` | Kolmena Booking — Agendamiento inteligente de citas |
| `CATALOGO-KOLMENA-ONBOARDING.md` | Kolmena Onboarding — Bot IA para emprendedores (MVP / Vaca lechera) |
| `MARKETING-CAMPAÑA-EFICIENCIA-JUN2026.md` | Campaña "Tu negocio funciona solo" |
| `MARKETING-PLANNER-30DIAS.md` | Planner 30 días — tareas de marketing, founders y ventas |
| `FOUNDERS-PABLO-HENRIQUEZ.md` | Pablo, Founder |
| `FOUNDERS-GERMAN-LABRANA.md` | Germán, Founder |

## 🧠 Ciclo de vida

1. **Cada sesión nueva** → Leo el vault completo para tener contexto
2. **Durante la sesión** → Si aprendo algo nuevo, lo agrego
3. **Al finalizar** → Actualizo notas que cambiaron
4. **Backup** → Todo está en disco local, respaldado por el sistema

## 🔄 Enlaces cruzados

Las notas se linkean entre sí con sintaxis `[[Nota]]`. Por ejemplo:
- `ROMINA-MI-ALMA.md` → linkea a `[[EQUIPO-AGENTES-SUPERVISADOS]]`
- `CLIENTES-SUSHI-KDS.md` → linkea a `[[CATALOGO-KDS-COCINA]]`
- `INFRA-N8N-MCP.md` → linkea a cada workflow en `[[ROMINA-WORKFLOWS-N8N]]`

---

## ⚠️ Regla de sincronización con GitHub

**Cada vez que se cree o modifique una nota**, ejecutar inmediatamente:

```bash
cd /root/memoriarominaklipo && git add -A && git commit -m "Romina: sync $(date +%F_%T)" --quiet && git push origin main
```

**¿Por qué?** Pablo tiene este repo clonado en su PC (`C:\Users\valen\OneDrive\Escritorio\Klipo\memoria romina\memoriarominaklipo`) con el plugin **Obsidian Git**, que hace pull automático cada 5 min y al abrir Obsidian. Para forzar manual: `Ctrl+P → Obsidian Git: Pull`.

**Repo:** `github.com/pablongoIA/Memoriaromina-`

---

*Creado: 20 Jun 2026 | Mantenido por Romina @ Klipo*
