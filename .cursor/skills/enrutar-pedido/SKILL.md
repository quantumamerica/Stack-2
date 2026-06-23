---
name: enrutar-pedido
description: Analiza el mensaje del usuario y decide qué skills y subagentes cargar en Stack 2. Usar al inicio de cada conversación o turno, cuando el pedido mezcle temas, cuando no esté claro qué skill aplicar, o cuando el usuario pregunte qué agente o skill usar.
---

# Enrutador de pedidos — Stack 2

## Objetivo

Antes de implementar, clasificar el pedido y elegir **skills** (guías internas) y **subagentes** (especialistas) correctos. No improvisar flujos que ya están en otra skill.

**Quién debe usar esta skill:** el chat principal, los cuatro subagentes (`orquestador`, `asistente-consultor`, `soporte-errores`, `configurar-proyecto`) y cualquier agente invocado en este repo. Las rules `enrutador-pedidos`, `stack2` y `usuario-no-tecnico` referencian esta skill como fuente de verdad.

## Proceso (obligatorio al inicio)

1. Leer el mensaje del usuario y el contexto del chat (archivos abiertos, errores pegados, pantallas mencionadas).
2. Asignar **una intención principal** (tabla abajo). Si hay varias, usar la de mayor prioridad.
3. Detectar si el pedido es de **Git/PR/deploy** o de **Django/app**.
4. Elegir skills y subagente según las reglas de combinación.
5. **Leer** los `SKILL.md` elegidos antes de actuar.
6. Si el pedido es ambiguo, hacer como máximo **2 preguntas** antes de enrutar.

## Prioridad de intenciones (mayor gana)

| Prioridad | Intención | Señales típicas |
|-----------|-----------|-----------------|
| 1 | **Error / fallo** | traceback, "no funciona", "me sale error", migración, 500, template no encontrado |
| 2 | **Git / versiones** | commit, push, branch, PR, merge, conflicto, GitHub, historial |
| 3 | **Deploy** | Vercel, producción, variables de entorno, preview, URL en la nube |
| 4 | **Configuración inicial** | "primera vez", "cómo empiezo", clonar repo, instalar Python, `.env`, venv |
| 5 | **Meta / orientación** | "qué agente uso", "cómo uso Cursor", "no sé por dónde empezar" |
| 6 | **Modificar existente** | "cambiá", "agregá a", pantalla/modelo/vista existente |
| 7 | **Crear nuevo** | "necesito una pantalla", "login", "CRUD", "formulario", herramienta web |
| 8 | **Probar / validar** | "cómo lo corro", "cómo pruebo", runserver, migrate, test |
| 9 | **Consulta / explicación** | "explicame", "qué hace", análisis sin pedir cambios |

## Tabla de enrutamiento

| Intención | Subagente | Skills (leer en este orden) |
|-----------|-----------|----------------------------|
| Error / fallo | `soporte-errores` | `resolver-errores-django` → `asistente-usuario-area` |
| Git / versiones | ninguno o `orquestador` | `control-versiones` → `asistente-usuario-area` |
| Deploy | ninguno | `deploy-vercel` → `asistente-usuario-area` |
| Configuración inicial | `configurar-proyecto` | `configurar-entorno` → `asistente-usuario-area` |
| Meta / orientación | `orquestador` (solo si pregunta qué usar) | `enrutar-pedido` → `asistente-usuario-area` → `guiasydocs/GUIA-CONSULTOR.md` |
| Modificar existente | ninguno | `django-app` → `asistente-usuario-area` |
| Crear nuevo | `asistente-consultor` si el pedido es largo o vago | `asistente-usuario-area` → `django-app` |
| Probar / validar | ninguno | `ejecutar-y-probar` → `asistente-usuario-area` |
| Consulta / explicación | ninguno | `asistente-usuario-area` |

## Reglas de combinación

- **Siempre** incluir `asistente-usuario-area` si el usuario no usa jerga técnica.
- **Después de crear o modificar** código Django, incluir `ejecutar-y-probar` al cerrar.
- **Después de cambios listos para compartir**, mencionar `control-versiones` (commit/PR).
- **No delegar** subagente si el cambio es menor (un campo, un texto en template).
- **Delegar** `soporte-errores` cuando el diagnóstico requiera traceback largo o varios archivos.
- **Delegar** `asistente-consultor` cuando el pedido nuevo necesite CRACO con varias preguntas.
- **No ejecutar** migraciones ni comandos que impacten base de datos de producción sin permiso explícito.

## Plan interno (antes de actuar)

```
Intención: [una]
Tipo: [django | git | deploy | mixto]
Subagente: [nombre o ninguno]
Skills: [lista en orden]
Próximo paso: [leer skills → preguntar / implementar / delegar]
```

## Ejemplos rápidos

| Mensaje del usuario | Enrutamiento |
|---------------------|--------------|
| "Necesito una pantalla para cargar pedidos con login" | `django-app`, `asistente-usuario-area`; subagente `asistente-consultor` |
| "Probé migrate y dice no such table" | `resolver-errores-django`, `asistente-usuario-area`; subagente `soporte-errores` |
| "¿Cómo hago un PR para que IT lo revise?" | `control-versiones`, `asistente-usuario-area` |
| "Subí a Vercel pero da error 500" | `deploy-vercel`, `resolver-errores-django`, `asistente-usuario-area` |
| "¿Qué agente uso para Git?" | skill `enrutar-pedido`; responder con `control-versiones` |
| "¿Cómo levanto el servidor local?" | `ejecutar-y-probar`, `configurar-entorno`, `asistente-usuario-area` |

## Alineación con rules y agentes

| Archivo | Qué aporta |
|---------|------------|
| `.cursor/rules/enrutador-pedidos.mdc` | Obliga enrutar en cada turno |
| `.cursor/rules/stack2.mdc` | Estándares técnicos + referencia a enrutamiento |
| `.cursor/rules/usuario-no-tecnico.mdc` | Tabla skills/subagentes para consultores |
| `.cursor/agents/orquestador.md` | Análisis explícito cuando preguntan qué usar |
| `.cursor/agents/*.md` | Protocolo de enrutamiento al iniciar |
| `guiasydocs/AGENTS.md` | Matriz resumida para la IA |

## Referencias

- Guía para consultores: `guiasydocs/GUIA-CONSULTOR.md`
- Subagentes: `.cursor/agents/`
