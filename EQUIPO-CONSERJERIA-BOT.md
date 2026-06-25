# EQUIPO-CONSERJERIA-BOT

> **Última actualización:** 20 de junio de 2026

---

## Propósito

**ConserjerIA** es un bot de atención al cliente que actúa como **conserje inteligente** para Klipo. Funciona como el primer punto de contacto digital, recibiendo consultas entrantes desde múltiples canales, clasificándolas automáticamente por departamento mediante DeepSeek, y derivándolas al equipo correspondiente dentro de Chatwoot.

- **Rol:** Conserje IA — recibe, clasifica y deriva consultas
- **Plataforma base:** Chatwoot (plataforma de atención al cliente omnicanal)
- **Motor de clasificación:** DeepSeek

---

## Inboxes Activos

ConserjerIA opera actualmente con **2 inboxes activos**:

| Inbox | Tipo | Detalle | Estado |
|-------|------|---------|--------|
| 📧 **Correo Klipo** | IMAP/SMTP | `phenriquez@klipo.org` — consultas entrantes vía email | ✅ Activo |
| 🤖 **Telegram ConserjerIA** | Chatwoot Telegram | Bot [@atencionAbot](https://t.me/atencionAbot) — consultas vía mensajería instantánea | ✅ Activo |
| 💬 **WhatsApp Avertical** | YCloud webhook → n8n → Chatwoot | Número de WhatsApp de Avertical, gestionado vía YCloud API | ✅ Activo |

### Flujo por Inbox

```
📧 Correo (phenriquez@klipo.org)
    → IMAP fetch → Chatwoot → ConserjerIA Classifier → DeepSeek clasifica → Deriva a departamento

🤖 Telegram (@atencionAbot)
    → Chatwoot Widget → ConserjerIA Classifier → DeepSeek clasifica → Deriva a departamento

💬 WhatsApp (vía YCloud API)
    → YCloud webhook → n8n workflow → Chatwoot → ConserjerIA Classifier → DeepSeek clasifica → Deriva a departamento
```

---

## Workflow: ConserjerIA Chatwoot Classifier

**ID de Workflow n8n:** `io3zUp93pn1l0Mhf`

### Nodos del Workflow

| Nodo | Tipo | Descripción |
|------|------|-------------|
| 1 | **Chatwoot Trigger** | Escucha mensajes entrantes desde los inboxes configurados en Chatwoot |
| 2 | **Preprocesamiento** | Normaliza el mensaje: limpia formato, idioma, extrae texto |
| 3 | **DeepSeek Classifier** | Envía el mensaje a DeepSeek con prompt de clasificación por departamento |
| 4 | **Parsear Clasificación** | Estructura la respuesta de DeepSeek en: `departamento`, `confianza`, `resumen` |
| 5 | **IF (confianza alta?)** | Verifica si la confianza de la clasificación supera el umbral definido |
| 6 | **→ TRUE: Asignar Departamento** | Asigna la conversación al equipo/departamento correspondiente en Chatwoot |
| 7 | **→ FALSE: Asignar a General** | Asigna la conversación a la bandeja general para revisión manual |
| 8 | **Notificar Equipo** | Envía notificación interna al equipo asignado sobre la nueva consulta |
| 9 | **Log / Auditoría** | Registra la clasificación y asignación en el log del sistema |
| 10 | *(nodos adicionales de integración)* | |

### Diagrama Simplificado

```
Chatwoot (Correo / Telegram)
            ↓
    Preprocesamiento
            ↓
    DeepSeek Classifier
            ↓
    Parsear Clasificación
            ↓
    IF (confianza alta?)
        /               \
     TRUE              FALSE
       ↓                  ↓
  Asignar Depto.    Asignar General
       ↓                  ↓
  Notificar Equipo   Revisión Manual
       ↓
  Log / Auditoría
```

---

## Clasificación DeepSeek por Departamentos

ConserjerIA utiliza **DeepSeek** como motor de clasificación (LLM) para determinar a qué departamento debe dirigirse cada consulta entrante.

### Departamentos Atendidos

| Departamento | Código | Tipo de Consultas |
|-------------|--------|-------------------|
| 👥 **RRHH** | `rrhh` | Consultas laborales, postulaciones, reclutamiento, beneficios, contratos, licencias |
| ⚙️ **Operaciones** | `operaciones` | Soporte operativo, logística, incidencias de servicio, seguimiento de pedidos |
| 💰 **Contabilidad** | `contabilidad` | Facturación, cobranzas, estados de cuenta, comprobantes, pagos a proveedores |

### Formato de Respuesta de DeepSeek

```json
{
  "departamento": "rrhh | operaciones | contabilidad",
  "confianza": 0.95,
  "resumen": "El usuario consulta sobre su liquidación de sueldo del mes anterior",
  "justificacion": "Menciona 'sueldo' y 'liquidación', términos asociados a RRHH"
}
```

### Umbrales de Confianza

| Confianza | Acción |
|-----------|--------|
| ≥ 0.80 | ✅ Asignación automática al departamento |
| 0.50 – 0.79 | ⚠️ Asignar al departamento con bandera de revisión |
| < 0.50 | 🔍 Asignar a bandeja general para revisión manual |

---

## Flujo General de Atención

```
Cliente envía consulta
        ↓
  ┌────────────────────────────────┐
  │     ¿Canal de entrada?         │
  │  ┌─────────┐  ┌────────────┐   │
  │  │ Correo  │  │ Telegram   │   │
  │  │ (IMAP)  │  │ (@atencion │   │
  │  │         │  │  Abot)     │   │
  │  └────┬────┘  └─────┬──────┘   │
  └───────┴─────────────┴──────────┘
                ↓
          Chatwoot
                ↓
    ConserjerIA Classifier (n8n)
                ↓
          DeepSeek
        (clasificación)
                ↓
        ¿Confianza ≥ 0.80?
            /        \
          SÍ          NO
           ↓           ↓
    Asignación     Revisión
    automática     manual
    al depto.      (bandeja general)
```

---

## 🔗 Enlaces Relacionados

- [[EQUIPO-AGENTES-SUPERVISADOS]] — Equipo de agentes IA supervisados por Romina
- [[ROMINA-WORKFLOWS-N8N]] — Todos los workflows n8n de Romina
- [[INFRA-YCLOUD-WHATSAPP]] — WhatsApp Cloud API + YCloud (configuración, restricciones, alternativas móvil)

---

## Historial de Cambios

| Fecha | Cambio | Autor |
|-------|--------|-------|
| 2026-06-20 | Creación del documento | Romina |
