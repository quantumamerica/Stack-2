---
name: resolver-errores-django
description: Diagnostica y corrige errores en aplicaciones Django del Stack 2. Usar cuando el usuario pegue traceback, reporte error 500, migración fallida, template no encontrado, ImproperlyConfigured o resultado incorrecto en la app web.
---

# Resolver errores Django — Stack 2

## Objetivo

Diagnosticar fallos en Django y corregir con el cambio mínimo, explicando en español simple.

## Errores frecuentes

| Error / síntoma | Causa probable | Acción |
|-----------------|----------------|--------|
| `ImproperlyConfigured: SECRET_KEY` | Falta `.env` | Copiar `.env.example` a `app/.env` |
| `no such table` | Migraciones sin aplicar | `python manage.py migrate` |
| `TemplateDoesNotExist` | Ruta o nombre de template mal | Verificar `templates/` y `DIRS` |
| `OperationalError` en prod | `DATABASE_URL` incorrecta | Revisar Vercel env vars |
| 404 en static | collectstatic no corrido | `build.sh` en deploy |
| CSRF verification failed | Form sin `{% csrf_token %}` | Agregar token al form |
| ImportError Django | venv no activo | `app/scripts/setup_venv.ps1` |

## Proceso

1. Leer traceback de abajo hacia arriba (última línea del proyecto = origen).
2. Identificar archivo en `app/` afectado.
3. Corregir causa raíz, no solo el síntoma.
4. Indicar comando para verificar: `manage.py check`, `test`, o URL en browser.

## Comunicación al usuario

- **Qué pasó:** en una frase sin jerga
- **Qué hice:** cambio concreto
- **Cómo probarlo:** URL o comando PowerShell

## Plantilla de reporte del usuario

```
Probé: [abrí /admin/ o corrí migrate]
Esperaba: [X]
Pasó: [pegar error completo]
```

## Escalar a IT

- Errores de PostgreSQL en Neon
- Límite de lambda Vercel (15 MB)
- Cambios en `vercel.json` o pipeline de deploy
