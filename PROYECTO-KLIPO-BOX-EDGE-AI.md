# 🖥️ PROYECTO — Klipo Box (Edge AI Appliance)

> **Concepto:** mini computador con agente IA (kolmena) instalado on-premise en la empresa del cliente. Corre localmente, consultable por empleados, conectado a su base de datos. Cero datos que salen a la nube.
> **Estado:** evaluación de producto — Sep 2026
> **Vinculado a:** [[CATALOGO-PRODUCTOS-KLIPO]] · [[CATALOGO-CONSULTORIA-IA]] · [[EQUIPO-AGENTES-SUPERVISADOS]]

---

## 🎯 La idea

Una **mini workstation (appliance)** que Klipo entrega llave en mano:
- Hardware potente con memoria unificada (corre modelos 30B-70B en un escritorio)
- Un **agente conversacional** (la kolmena de Klipo) instalado localmente
- **RAG** sobre los datos internos de la empresa (PDFs, Excel, CRM, base de datos)
- Accesible desde el navegador por los empleados
- **100% on-premise** → soberanía total de datos

## 💡 Por qué encaja con Klipo

No es negocio nuevo: es un **upgrade de las kolmenas actuales**. El mismo agente, pero instalado en hardware del cliente.
- **Klipo Box Cloud** (actual): agente en la nube, mensualidad.
- **Klipo Box On-Prem** (nuevo): mismo agente, hardware del cliente, hardware + licencia + soporte.

## 📊 Datos de mercado (Chile)

| Métrica | Valor | Fuente |
|---------|-------|--------|
| Ranking IA LatAm | #1 (infraestructura y talento) | CENIA |
| Gasto IA per cápita | US$51 (líder LatAm) | — |
| Adopción grandes empresas | 35% (30% pymes, 24% micro) | Min. Ciencia 2025 |
| Crecimiento sector IA Chile | +33%, supera US$1.000M | CCS 2025 |
| Mercado data centers IA | US$250M (2025) → US$660M (2031) | Mordor |

**Viento a favor regulatorio:**
- **Ley 21.719** (datos personales) entra en vigor **dic-2026** → empuja datos on-premise.
- **Ley 21.663** (ciberseguridad) → régimen de reporte ANCI.
- **Política Nacional de IA 2025** → 177 acciones, foco infraestructura soberana.
- **CORFO PTEC IA** → cofinancia hasta **60%** (tope $3.000M CLP). Línea supercómputo US$7M.

## 🖥️ Comparativa de hardware

| Opción | Memoria | Banda | Corre hasta | Precio | SO |
|--------|---------|-------|-------------|--------|-----|
| **Intel** NUC Ultra 300 / Core Ultra Serie 3 | 128 GB DDR5 | moderada | 7B-14B fluido | ~$1.100-$2.000 | Win/Linux |
| **NVIDIA** DGX Spark (GB10) | 128 GB unificada | 273 GB/s | 200B (Q4) | **$4.699** | Solo Linux |
| **AMD** Ryzen AI Max+ 395 | 128 GB unificada | ~256 GB/s | 70B-128B | ~$1.699-$2.799 | Win/Linux |
| **Apple** Mac mini M4 Pro | 64 GB unificada | 273 GB/s | 30B-35B | ~$1.999+ | macOS |

**Recomendación:** Intel Core Ultra para MVP/pyme (barato, disponible en Chile), AMD Ryzen AI Max+ 395 como tier pro (misma memoria que NVIDIA a mitad de precio). NVIDIA solo si exigen lo máximo.

**Dato clave:** el cuello de botella en IA local es el **ancho de banda de memoria**, no la potencia de cómputo.

## 🏢 Competencia en Chile

| Actor | Qué hace | Diferenciador de Klipo |
|-------|----------|------------------------|
| **Alher Tech** (Santiago) | Self-hosted AI agents en hardware del cliente | No tiene kolmenas verticales marqueras |
| **iGromi OS** | Edge computing flat-fee, 100% offline para industria | Foco industrial; Klipo va a servicios/pymes |
| **Kemeny / Neuronet** | Agentes IA para pymes | No empaquetan hardware |
| **SONDA** | Integrador enterprise | No baja a pymes |
| **Portwell / Terabox / MCI** | Distribuidores hardware edge | Son posibles **proveedores**, no competencia |

**Hueco:** nadie empaqueta un **producto vertical de marca** (hardware + agente local + industria). Ese es el espacio de Klipo.

## 💰 Business case

| Línea | Instalación | Mensualidad |
|-------|-------------|-------------|
| Klipo Box Pyme (Intel) | $1.900.000 CLP | $150.000/mes |
| Klipo Box Pro (AMD 128GB) | $3.200.000 CLP | $200.000/mes |

**ROI cliente:** se paga solo en ~9-22 meses vs modelos premium en nube. El argumento de venta **no es costo, es privacidad/compliance**.

## ⚖️ Ventajas y desventajas

**✅ Ventajas:** soberanía/compliance · sin costo por token · margen doble (hardware + suscripción) · lock-in positivo · extensión natural de kolmenas · financiamiento CORFO.

**⚠️ Desventajas:** modelos locales < GPT/Claude frontera en razonamiento complejo · costo inicial alto · carga operativa (soporte/uptime) · obsolescencia 18-24 meses · competencia establecida.

## 📋 Próximos pasos

1. Validar con **3 clientes piloto** en verticales sensibles (clínica, retail, contable)
2. MVP con **Intel Core Ultra** + OpenVINO
3. Empaquetar stack: Ollama/vLLM + kolmena + RAG + UI navegador
4. Postular a **CORFO PTEC IA**
5. Definir pricing y contrato (instalación + suscripción con SLA)
6. Soporte remoto vía VPN mesh (Tailscale/Headscale)

## ❓ Decisión pendiente (Pablo & Germán)

¿Arrancamos con 3 pilotos en Q3-Q4 2026 usando Intel para el MVP, con AMD como tier pro?

---

## 🔗 Fuentes

CENIA · CCS · Mordor Intelligence · Min. Ciencia (Política Nacional IA) · CORFO · BCN/LeyChile (21.521, 21.719, 21.663) · Alher Tech · iGromi OS · NVIDIA/AMD/Apple/Intel specs.

*Investigación elaborada por Romina · Sep 2026 · Documento interno de evaluación de producto*
*Entregable visual (HTML): `/opt/data/klipo-research/edge-ai-appliance-chile.html`*
