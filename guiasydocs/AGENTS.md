# Agentes — Stack 2 (Piloto IA Distribuida)

Este archivo orienta a los agentes de Cursor. Público: **consultores que no programan**.

## Regla de oro

**Antes de actuar**, todo agente (chat principal y subagentes) debe:

1. Aplicar `.cursor/rules/enrutador-pedidos.mdc`
2. Ejecutar la skill **`enrutar-pedido`**
3. Leer los `SKILL.md` elegidos **en orden**
4. Implementar o delegar según el plan

La lógica completa está en `.cursor/skills/enrutar-pedido/SKILL.md`. Las tres rules ( `stack2`, `enrutador-pedidos`, `usuario-no-tecnico`) están alineadas con esta matriz.

## Prioridad de intenciones

| # | Intención | Skills (orden) | Subagente |
|---|-----------|----------------|-----------|
| 1 | Error / fallo | `resolver-errores-django` → `asistente-usuario-area` | `soporte-errores` |
| 2 | Git / versiones | `control-versiones` → `asistente-usuario-area` | — o `orquestador` |
| 3 | Deploy | `deploy-vercel` → `asistente-usuario-area` | — |
| 4 | Configuración inicial | `configurar-entorno` → `asistente-usuario-area` | `configurar-proyecto` |
| 5 | Meta / orientación | `enrutar-pedido` → `asistente-usuario-area` | `orquestador` |
| 6 | Modificar existente | `django-app` → `asistente-usuario-area` | — |
| 7 | Crear nuevo | `asistente-usuario-area` → `django-app` | `asistente-consultor` |
| 8 | Probar / validar | `ejecutar-y-probar` → `asistente-usuario-area` | — |
| 9 | Consulta | `asistente-usuario-area` | — |

## Skills — catálogo

| Skill | Rol |
|-------|-----|
| `enrutar-pedido` | Analiza intención y elige el resto |
| `asistente-usuario-area` | Comunicación con consultores |
| `django-app` | Modelos, vistas, templates, CRUD |
| `control-versiones` | Git, PR, GitHub |
| `deploy-vercel` | Producción Vercel |
| `resolver-errores-django` | Diagnóstico de errores |
| `configurar-entorno` | Setup local |
| `ejecutar-y-probar` | Validación y cierre |

## Subagentes

| Subagente | Obligación de enrutamiento |
|-----------|----------------------------|
| `orquestador` | Ejecuta `enrutar-pedido` y responde qué usar; no implementa |
| `asistente-consultor` | Enruta al inicio; implementa con `django-app` |
| `soporte-errores` | Enruta error → `resolver-errores-django` |
| `configurar-proyecto` | Enruta setup → `configurar-entorno` |

## Cierre de tarea

- Código nuevo/modificado → `ejecutar-y-probar`
- Listo para IT → `control-versiones`
- Error en Vercel → `deploy-vercel` + `resolver-errores-django`

## Comunicación

- Español claro: **Qué hice**, **Qué tenés que hacer vos**, **Cómo probarlo**
- No pedir código manual al usuario (salvo `app/.env`)
- Reglas técnicas: `.cursor/rules/stack2.mdc`
