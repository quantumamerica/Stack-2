---
name: configurar-entorno
description: Configura entorno local Stack 2 — Python, venv, .env, carpeta app y primera ejecución Django. Usar en primera instalación, clonado del repo, o cuando pregunten dónde poner variables o cómo empezar.
---

# Configurar entorno — Stack 2

## Objetivo

Dejar el proyecto Django corriendo en local para que el consultor pueda probar cambios.

## Requisitos

- Python 3.12 (3.11 mínimo)
- Git
- Cursor
- Cuenta GitHub (para subir el repo del área)

## Pasos (PowerShell)

Desde la raíz del repo clonado:

```powershell
cd app
Copy-Item ..\.env.example .env
# Editar app/.env: DEVELOPMENT=True y SECRET_KEY=un-valor-local-cualquiera
.\scripts\setup_venv.ps1
.\venv\Scripts\python.exe manage.py migrate
.\venv\Scripts\python.exe manage.py createsuperuser
.\scripts\run_dev.ps1
```

Abrir http://127.0.0.1:8000/

## Archivo `.env`

- Copiar desde `.env.example` en la raíz a `app/.env`
- `DEVELOPMENT=True` → SQLite local (`app/db.sqlite3`)
- Nunca commitear `app/.env`

## Estructura que debe entender el consultor

| Carpeta/archivo | Para qué |
|-----------------|----------|
| `app/area/` | Lógica de negocio del área |
| `app/templates/` | Pantallas HTML |
| `app/.env` | Configuración local (secretos) |
| `guiasydocs/` | Guías para humanos |
| `.cursor/` | Reglas y skills para la IA |

## Abrir en Cursor

File → Open Folder → carpeta `Stack 2` (raíz del repo, no solo `app/`)

## Problemas comunes

- "SECRET_KEY no definida" → crear `app/.env`
- "No module django" → correr `setup_venv.ps1`
- Puerto ocupado → cerrar otra terminal con runserver

## Siguiente paso

Con el servidor corriendo, describir en el chat qué pantalla o función necesita el área (skill `django-app`).
