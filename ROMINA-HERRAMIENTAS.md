# 🛠️ ROMINA — Herramientas del Sistema Hermes Agent

Este archivo documenta **todas las herramientas disponibles** en el sistema Hermes Agent de Romina, agrupadas por categoría.

---

## 📁 Archivos

| Herramienta | Para qué sirve | Categoría |
|---|---|---|
| `read_file` | Leer archivos de texto con numeración de líneas y paginación. Soporta notebooks (.ipynb), Word (.docx) y Excel (.xlsx). | Archivos |
| `write_file` | Escribir o sobrescribir archivos completos. Crea directorios padres automáticamente. | Archivos |
| `search_files` | Buscar contenido por regex dentro de archivos (grep) o buscar archivos por nombre/patrón glob. | Archivos |
| `patch` | Ediciones quirúrgicas find-and-replace con 9 estrategias de fuzzy matching. Genera diff unificado. | Archivos |

## 💻 Terminal

| Herramienta | Para qué sirve | Categoría |
|---|---|---|
| `terminal` | Ejecutar comandos shell en Linux. Soporta foreground, background, PTY interactivo, timeouts. | Terminal |
| `process` | Gestionar procesos en segundo plano: listar, monitorizar, matar, enviar stdin. | Terminal |
| `execute_code` | Ejecutar código (Python, etc.) en entornos aislados. | Terminal |

## 🤖 Automatización

| Herramienta | Para qué sirve | Categoría |
|---|---|---|
| `cronjob` | Programar tareas recurrentes (cron). Crear, listar, pausar, reanudar, eliminar, ejecutar. Soporta scripts y modo sin agente (watchdog). | Automatización |
| `skill_manage` | Crear, editar, parchear o eliminar skills (memoria procedural). Los skills contienen flujos de trabajo reutilizables. | Automatización |
| `delegate_task` | Delegar tareas a subagentes autónomos para trabajo paralelo. | Automatización |
| `todo` | Gestionar lista de tareas del agente para tareas complejas (múltiples pasos). | Automatización |

## 💬 Comunicación

| Herramienta | Para qué sirve | Categoría |
|---|---|---|
| `send_message` | Enviar mensajes a plataformas conectadas (Telegram, Discord, Signal, Slack, Matrix, ntfy, Yuanbao). También listar canales y reaccionar con emojis. | Comunicación |
| `text_to_speech` | Convertir texto a voz (audio). Usa proveedores como Edge, OpenAI, ElevenLabs. | Comunicación |

## 🔍 Búsqueda e Investigación

| Herramienta | Para qué sirve | Categoría |
|---|---|---|
| `session_search` | Buscar en sesiones pasadas del agente mediante FTS5. Soporta descubrimiento, scroll, lectura completa y navegación. | Búsqueda |
| `memory` | Almacenar y recuperar información persistente entre sesiones. | Búsqueda |
| `web_search` | Buscar información en la web. | Búsqueda |
| `browser_navigate` | Navegar a una URL en el navegador interactivo. | Búsqueda |
| `browser_snapshot` | Obtener snapshot de accesibilidad de la página actual. | Búsqueda |
| `browser_click` | Hacer clic en un elemento interactivo identificado por su ref ID. | Búsqueda |
| `browser_type` | Escribir texto en un campo de entrada. | Búsqueda |
| `browser_scroll` | Desplazar la página hacia arriba o abajo. | Búsqueda |
| `browser_back` | Navegar a la página anterior en el historial. | Búsqueda |
| `browser_press` | Presionar una tecla del teclado (Enter, Tab, Escape, etc.). | Búsqueda |
| `browser_console` | Obtener mensajes de la consola del navegador o ejecutar JavaScript. | Búsqueda |
| `browser_get_images` | Listar todas las imágenes de la página con URLs y texto alternativo. | Búsqueda |
| `skill_view` | Cargar y visualizar el contenido completo de un skill (memoria procedural). | Búsqueda |
| `skills_list` | Listar todos los skills disponibles con sus descripciones. | Búsqueda |

## 🔌 MCP — n8n

| Herramienta | Para qué sirve | Categoría |
|---|---|---|
| `mcp_n8n_search_workflows` | Buscar workflows en n8n por nombre, descripción o ID de proyecto. | MCP |
| `mcp_n8n_get_workflow_details` | Obtener información detallada de un workflow específico, incluyendo triggers. | MCP |
| `mcp_n8n_create_workflow_from_code` | Crear un workflow en n8n desde código TypeScript/JavaScript validado. | MCP |
| `mcp_n8n_update_workflow` | Actualizar un workflow existente desde código SDK validado. | MCP |
| `mcp_n8n_validate_workflow` | Validar código de workflow n8n (analiza y verifica errores antes de crear). | MCP |
| `mcp_n8n_publish_workflow` | Publicar (activar) un workflow para ejecución en producción. | MCP |
| `mcp_n8n_unpublish_workflow` | Despublicar (desactivar) un workflow en producción. | MCP |
| `mcp_n8n_archive_workflow` | Archivar un workflow por su ID. | MCP |
| `mcp_n8n_execute_workflow` | Ejecutar un workflow por ID. Soporta modos manual y producción, con inputs de chat, formulario o webhook. | MCP |
| `mcp_n8n_get_execution` | Obtener detalles de una ejecución (metadatos o datos completos de nodos). | MCP |
| `mcp_n8n_search_executions` | Buscar ejecuciones de workflows con filtros opcionales. | MCP |
| `mcp_n8n_search_projects` | Buscar proyectos accesibles (personales o de equipo). | MCP |
| `mcp_n8n_search_folders` | Buscar carpetas dentro de un proyecto. | MCP |
| `mcp_n8n_search_nodes` | Buscar nodos n8n por servicio, tipo de trigger o utilidad. | MCP |
| `mcp_n8n_get_node_types` | Obtener definiciones de tipos TypeScript para nodos n8n. | MCP |
| `mcp_n8n_get_suggested_nodes` | Obtener recomendaciones de nodos para categorías de técnica de workflow. | MCP |
| `mcp_n8n_get_sdk_reference` | Obtener documentación de referencia del SDK de Workflow n8n (patrones, expresiones, reglas). | MCP |
| `mcp_n8n_search_data_tables` | Buscar tablas de datos accesibles. | MCP |
| `mcp_n8n_create_data_table` | Crear una nueva tabla de datos con columnas específicas. | MCP |
| `mcp_n8n_add_data_table_rows` | Insertar filas en una tabla de datos existente. | MCP |
| `mcp_n8n_rename_data_table` | Renombrar una tabla de datos. | MCP |
| `mcp_n8n_add_data_table_column` | Añadir una nueva columna a una tabla de datos existente. | MCP |
| `mcp_n8n_rename_data_table_column` | Renombrar una columna de una tabla de datos. | MCP |
| `mcp_n8n_delete_data_table_column` | Eliminar permanentemente una columna y todos sus datos. | MCP |
| `mcp_n8n_prepare_test_pin_data` | Preparar datos de prueba (pin data) para workflow. Genera schemas JSON para nodos que necesitan datos simulados. | MCP |
| `mcp_n8n_test_workflow` | Probar un workflow usando pin data para simular servicios externos. | MCP |
| `mcp_n8n_list_resources` | Listar recursos disponibles del servidor MCP n8n. | MCP |
| `mcp_n8n_read_resource` | Leer un recurso por URI del servidor MCP n8n. | MCP |

## ℹ️ Otras utilidades

| Herramienta | Para qué sirve | Categoría |
|---|---|---|
| `clarify` | Pedir aclaraciones al usuario cuando una instrucción es ambigua o faltan datos. | Utilidad |

---

> **Nota:** Algunas herramientas (`web_search`, `execute_code`, `memory`, `delegate_task`, `clarify`) son parte del ecosistema Hermes Agent pero pueden no estar expuestas como herramientas directas en el perfil actual de Romina. Se listan aquí como referencia del sistema completo.
