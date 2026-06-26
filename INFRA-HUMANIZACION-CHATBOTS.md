# 🧠 INFRA-HUMANIZACION-CHATBOTS — Norma General

**Regla:** Todo chatbot de Klipo debe implementar estas dos técnicas para sentirse humano, no un robot.

---

## 📋 Ficha técnica

| Atributo | Detalle |
|----------|---------|
| **Tipo** | Norma general de arquitectura |
| **Aplica a** | Todos los chatbots de Klipo |
| **Plataforma** | n8n (aplica también a cualquier plataforma) |
| **Versión** | 1.0 |
| **Estado** | ✅ Activa |

---

## 🎯 ¿Por qué?

Los chatbots tradicionales responden como robots:
- Contestan mensaje por mensaje, sin esperar a leer todo
- Sueltan un muro de texto en un solo mensaje
- Se nota inmediatamente que es una IA

**Una persona real:**
1. Lee **todos** los mensajes antes de responder
2. Responde en **mensajes cortos encadenados**, como en un chat real

---

## 🔧 Técnica 1: Buffer con delay (anti-robot)

### Problema
Cuando un usuario manda 3 mensajes seguidos, un bot típico responde 3 veces, una por cada mensaje. Robótico.

### Solución en n8n

```
Usuario manda mensaje 1  ──┐
Usuario manda mensaje 2  ──┤ → [BUFFER] → espera X segundos → [PROCESA TODOS JUNTOS] → [RESPUESTA ÚNICA]
Usuario manda mensaje 3  ──┘
```

### Implementación técnica

| Paso | Nodo n8n | Detalle |
|------|----------|---------|
| 1 | **Webhook / Telegram Trigger** | Recibe cada mensaje entrante |
| 2 | **Buffer / Queue** | Acumula mensajes en una cola (puede ser una variable de flujo, un data table, o un nodo de agregación) |
| 3 | **Wait / Delay** | Espera configurable (ej: 2-5 segundos) después del último mensaje |
| 4 | **Merge / Join** | Une todos los mensajes acumulados en un solo texto |
| 5 | **AI Agent / Code** | Procesa el texto combinado y genera UNA respuesta |
| 6 | **Send (único)** | Envía la respuesta una sola vez |

### Configuración sugerida

| Parámetro | Valor recomendado | Nota |
|-----------|-------------------|------|
| **Delay** | 3-5 segundos | Suficiente para que lleguen mensajes adicionales sin parecer lento |
| **Max mensajes a acumular** | 5-8 | Para no esperar indefinidamente |
| **Timeout** | 30 segundos | Si no llegan más mensajes en este tiempo, procesa lo acumulado |

### Variante: n8n AI Agent con memoria

Si se usa el AI Agent de n8n con `memory()` sub-node, la memoria de conversación ya acumula el contexto. Pero el **delay sigue siendo necesario** para no responder antes de que el usuario termine de escribir.

---

## 💬 Técnica 2: Respuesta encadenada (anti-bot)

### Problema
Responder con un párrafo largo en un solo mensaje revela que es un bot. Las personas no escriben así en chat.

### Solución

Dividir la respuesta en **varios mensajes cortos**, una idea por mensaje, enviados en secuencia rápida.

### Ejemplo

**❌ Robótico (un solo mensaje):**
> "¡Hola! Tenemos 3 servicios disponibles: Kolmena Ventas por $300.000/mes que incluye..."
(muro de texto)

**✅ Humano (mensajes encadenados):**
> "¡Hola! 👋"
> 
> "Claro, te cuento sobre nuestros servicios."
> 
> "Tenemos 3 opciones principales:"
> 
> "1️⃣ Kolmena Ventas — $300K/mes. Ideal para automatizar ventas por WhatsApp."
> 
> "2️⃣ Consultoría IA — $60K one-shot. Diagnóstico completo."
> 
> "3️⃣ KDS Cocina — precio a medida. Para restaurantes."
> 
> "¿Cuál te interesa más?"

### Implementación en n8n

| Paso | Nodo n8n | Detalle |
|------|----------|---------|
| 1 | **AI Agent / Code** | Genera el texto completo de respuesta |
| 2 | **Code (split)** | Divide la respuesta en fragmentos (por doble salto de línea, por oraciones con `.`, o manualmente) |
| 3 | **Loop / Split In Batches** | Itera sobre cada fragmento |
| 4 | **Send Message** | Envía cada fragmento como mensaje independiente |
| 5 | **Delay entre mensajes** | 0.5-1.5 segundos entre cada mensaje (simula tiempo de escritura) |

### Reglas de división

| Regla | Ejemplo |
|-------|---------|
| Una idea por mensaje | "El precio es $300K mensuales." → siguiente mensaje: "Incluye implementación en 2-3 semanas." |
| Emojis naturales | Un emoji por mensaje, no saturar |
| Longitud | 1-3 oraciones por mensaje máximo |
| Primer mensaje | Siempre un saludo o acuse de recibo corto |
| Último mensaje | Una pregunta o call-to-action |

---

## 📐 Checklist de implementación

Al crear cualquier chatbot nuevo, verificar:

- [ ] Tiene buffer/delay antes de procesar (no responde al instante al primer mensaje)
- [ ] Acumula mensajes consecutivos del mismo usuario
- [ ] Responde una sola vez a todo el bloque acumulado
- [ ] La respuesta se divide en 2-6 mensajes cortos
- [ ] Hay un delay de 0.5-1.5s entre cada mensaje de respuesta
- [ ] El primer mensaje es un saludo/acuse de recibo breve
- [ ] El último mensaje contiene un call-to-action
- [ ] Los mensajes usan lenguaje natural, no corporativo

---

## 🔗 Enlaces del vault

- [[INFRA-N8N-MCP]] — Servidor n8n y configuración MCP
- [[ROMINA-WORKFLOWS-N8N]] — Workflows actuales en n8n
- [[CATALOGO-PRODUCTOS-KLIPO]] — Productos que ofrecemos
- [[ROMINA-MI-ALMA]] — Perfil de Romina

---

*Parte del vault de [[ROMINA-MI-ALMA|Romina]] · Klipo SpA*
