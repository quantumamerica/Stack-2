---
name: django-app
description: Crea y modifica aplicaciones Django en Stack 2 — modelos, vistas, templates, urls, formularios y admin. Usar cuando el usuario pida pantallas web, login, CRUD, formularios, listados, filtros o funcionalidad multiusuario.
---

# Django — crear y modificar apps — Stack 2

## Objetivo

Implementar funcionalidad web en Django siguiendo la plantilla Stack 2 y patrones de Universidad Quantum (UQ).

## Stack y convenciones

- Django 5.1.2, Python 3.12
- Monolito modular: app `area/` para lógica del área; `core/` para settings y urls raíz
- Vistas function-based con `@login_required` cuando haga falta autenticación
- Templates en `app/templates/` con layout `layouts/base.html` y Tailwind CDN
- Modelos con `verbose_name` en español
- Admin Django para gestión rápida de datos

## Estructura por feature

```
app/area/
  models.py      # modelos de negocio
  views.py       # vistas
  urls.py        # rutas con app_name = 'area'
  forms.py       # formularios (si aplica)
  admin.py       # registro en admin
app/templates/pages/area/
  lista.html
  formulario.html
```

Registrar urls en `app/core/urls.py` si hace falta prefijo.

## Flujo de implementación

1. Confirmar con el usuario: qué pantallas, quién las usa, qué datos se guardan.
2. Definir o extender modelos en `area/models.py`.
3. Crear migración: `python manage.py makemigrations area`
4. Implementar vistas, urls y templates.
5. Registrar en admin si el área necesita carga manual de datos.
6. Indicar cómo probar (skill `ejecutar-y-probar`).

## Patrones UQ reutilizables

- Layout base con header y mensajes Django (`messages` framework)
- Formularios POST con `@require_POST` para acciones destructivas
- Permisos: `@login_required` + validación en vista
- Sin DRF salvo aprobación IT

## Prompts típicos del consultor → acción

| Pedido | Implementación |
|--------|----------------|
| "Pantalla para ver todos los X" | ListView o vista con queryset + template tabla |
| "Formulario para cargar X" | ModelForm + vista create |
| "Solo usuarios logueados" | `@login_required` |
| "Editar y borrar" | vistas update/delete con confirmación |
| "Filtro por fecha/estado" | GET params en vista de listado |

## Calidad

- Mensajes de error en español
- Validar datos en modelo y/o formulario
- No hardcodear secretos ni rutas absolutas
- Cambios mínimos: no refactorizar apps enteras sin pedido
- Tras cambiar modelos: incluir migración en el commit

## Referencias

- Ejemplo de modelo: `app/area/models.py` (`RegistroArea`)
- Settings: `app/core/settings.py`
- Patrones avanzados: repo `UniversidadQuantum` (UQ)
