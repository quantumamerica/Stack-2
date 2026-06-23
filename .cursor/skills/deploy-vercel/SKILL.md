---
name: deploy-vercel
description: Guía deploy de Django Stack 2 en Vercel con GitHub, variables de entorno y preview deployments. Usar cuando mencionen Vercel, producción, URL pública, preview, redeploy o variables en la nube.
---

# Deploy en Vercel — Stack 2

## Objetivo

Llevar la app Django del área a producción con deploy automático desde GitHub.

## Arquitectura

- Repo conectado a Vercel
- Cada push a `main` → deploy producción
- Cada branch → URL preview propia
- Build: `build.sh` instala deps y corre `collectstatic`
- Runtime: `app/core/wsgi.py` vía `@vercel/python`
- Base de datos prod: PostgreSQL (Neon) vía `DATABASE_URL`

## Variables obligatorias en Vercel

| Variable | Descripción |
|----------|-------------|
| `SECRET_KEY` | Clave Django (generar valor aleatorio largo) |
| `DATABASE_URL` | Connection string PostgreSQL Neon |
| `DEVELOPMENT` | `False` en producción |
| `SITE_URL` | URL pública de la app (https://...) |
| `ALLOWED_HOST` | Dominio custom si aplica |

Opcional: copiar resto de `.env.example` según features del área.

## Flujo consultor + IT

1. Consultor: desarrollo en branch + PR
2. IT: revisa PR y merge a `main`
3. Vercel: build automático
4. Si falla: ver logs en Vercel → pegar en chat con skill `resolver-errores-django`

## Migraciones en producción

Tras merge con cambios de modelos, IT o consultor con guía ejecuta:

```powershell
cd app
$env:DEVELOPMENT='False'
$env:DATABASE_URL='...'
py -3.12 manage.py migrate
```

**No ejecutar migrate contra prod sin permiso explícito.**

## Checklist pre-deploy

- [ ] `.env.example` documenta variables nuevas
- [ ] `requirements.txt` actualizado
- [ ] Migraciones commiteadas
- [ ] No hay secretos en el código
- [ ] `python manage.py check` pasa en local

## Preview deployments

- Cada PR/branch tiene URL temporal en Vercel
- Usar la misma `DATABASE_URL` de staging o una DB de prueba (coordinar con IT)
- Ideal para que el jefe de área valide antes del merge

## Referencias

- `vercel.json`, `build.sh` en raíz del repo
- Patrón completo: repo `UniversidadQuantum`
