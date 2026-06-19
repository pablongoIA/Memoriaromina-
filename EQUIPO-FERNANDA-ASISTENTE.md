# EQUIPO-FERNANDA-ASISTENTE

> **Última actualización:** 20 de junio de 2026

---

## Propósito

**Fernanda** es un AI Agent autónomo creado en n8n que funciona como asistente comercial y de atención al cliente para Klipo. Opera 24/7 en español LATAM, atendiendo consultas comerciales, resolviendo dudas sobre productos/servicios y agendando reuniones con el equipo comercial cuando corresponde.

- **Bot de Telegram:** [@ferklipobot](https://t.me/ferklipobot)
- **Workflow n8n:** `qWBv2BTQ8GK2TMAu` — 12 nodos

---

## Flujo de 12 Nodos

| Nodo | Tipo | Descripción |
|------|------|-------------|
| 1 | **Telegram Trigger** | Recibe mensajes entrantes desde el bot @ferklipobot |
| 2 | **Seguridad** | Filtro de validación: bloquea spam, usuarios no autorizados y contenido malicioso |
| 3 | **AI Agent (DeepSeek + Memoria)** | Motor principal de conversación usando DeepSeek con memoria contextual |
| 4 | **Fallback** | Maneja respuestas cuando el AI Agent no puede resolver la consulta |
| 5 | **Parsear** | Estructura y normaliza la respuesta del agente para toma de decisiones |
| 6 | **IF (¿necesita reunión?)** | Decisión condicional: ¿la consulta requiere agendar una reunión con Pablo? |
| 7 | **→ TRUE: Outlook Email** | Envía correo al equipo comercial notificando la solicitud de reunión |
| 8 | **→ TRUE: Outlook Event** | Crea un evento en el calendario de Outlook con los datos de la reunión |
| 9 | **Merge** | Unifica los resultados de las ramas (reunión o respuesta directa) |
| 10 | **Responder** | Compone la respuesta final para el usuario |
| 11 | → *(integración con rama TRUE)* | |
| 12 | → *(integración con rama TRUE)* | |

**Diagrama simplificado del flujo:**

```
Telegram → Seguridad → AI Agent (DeepSeek+Memoria) → Fallback → Parsear
                                                              ↓
                                                    IF (¿necesita reunión?)
                                                   /                    \
                                              FALSE                    TRUE
                                                ↓                        ↓
                                          Responder         Outlook Email + Outlook Event
                                                ↓                        ↓
                                              Merge ←────────────────────┘
                                                ↓
                                            Responder
```

---

## Países que Atiende

Fernanda atiende clientes y prospectos en los siguientes países de LATAM:

| País | Región | Idioma |
|------|--------|--------|
| 🇨🇱 **Chile** | Cono Sur | Español |
| 🇧🇴 **Bolivia** | Región Andina | Español |
| 🇧🇷 **Brasil** | Brasil | Portugués (cuando aplique) |
| 🇵🇾 **Paraguay** | Cono Sur | Español |

**Idioma principal:** Español LATAM
**Modalidad:** 24/7 — sin intervención humana directa

---

## Reglas de Negocio

1. **Atención comercial exclusivamente** — Responde dudas sobre productos, servicios, precios y disponibilidad de Klipo
2. **Agendamiento con Pablo** — Si el usuario necesita una reunión comercial, Fernanda agenda automáticamente con Pablo (ejecutivo comercial)
3. **Memoria contextual** — Mantiene el hilo de la conversación a través de sesiones, recordando interacciones previas
4. **Prioridad de respuesta** — Primero intenta resolver con su conocimiento; si no puede, deriva o agenda reunión
5. **Formal pero cercano** — Tono profesional y amigable, adaptado al público LATAM
6. **No escalación automática** — Si no puede resolver, agenda reunión con Pablo (no deriva a otro bot/sistema)

---

## Lo que NO Puede Hacer (Restricciones)

| Categoría | Restricción |
|-----------|-------------|
| 💰 **Descuentos** | ❌ No puede aprobar, modificar ni ofrecer descuentos bajo ninguna circunstancia |
| 🏢 **Competencia** | ❌ No puede hablar ni opinar sobre empresas competidoras de Klipo |
| ⛪ **Política/Religión** | ❌ No puede discutir temas políticos ni religiosos |
| 🏛️ **Arquitectura** | ❌ No puede discutir sobre arquitectura de software o infraestructura técnica |
| 📄 **Contratos** | ❌ No puede modificar términos contractuales ni comprometer legalmente a Klipo |
| 💳 **Pagos/Cobros** | ❌ No puede procesar pagos, facturar ni cobrar a clientes |
| 🔐 **Datos sensibles** | ❌ No puede solicitar ni almacenar contraseñas, datos bancarios o información personal sensible |

---

## Enlaces Relacionados

- [[EQUIPO-AGENTES-SUPERVISADOS]] — Equipo de agentes IA supervisados por Romina
- [[ROMINA-WORKFLOWS-N8N]] — Todos los workflows n8n de Romina

---

## Historial de Cambios

| Fecha | Cambio | Autor |
|-------|--------|-------|
| 2026-06-20 | Creación del documento | Romina |
