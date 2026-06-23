# Stack 2 — Aplicaciones web con Django (Piloto IA Distribuida)

Plantilla para el **segundo módulo** del programa IA Distribuida: control de versiones, deploy en Vercel y aplicaciones Django multiusuario.

Cuándo usar Stack 2 en lugar de Stack 1:
- Varios usuarios con login
- Pantallas web persistentes (CRUD, formularios, aprobaciones)
- Deploy en producción con GitHub + Vercel
- Pull requests y revisión de IT

## Requisitos

- Python 3.12
- Git
- [Cursor](https://cursor.com)
- Cuenta GitHub (repo del área)

## Instalación rápida

```powershell
git clone <URL_DEL_REPO>
cd "Stack 2"
cd app
Copy-Item ..\.env.example .env
# Editar .env: DEVELOPMENT=True y SECRET_KEY=valor-local-seguro
.\scripts\setup_venv.ps1
.\venv\Scripts\python.exe manage.py migrate
.\venv\Scripts\python.exe manage.py createsuperuser
.\scripts\run_dev.ps1
```

Abrir http://127.0.0.1:8000/ en el navegador.

En Cursor: **File → Open Folder** → carpeta raíz `Stack 2`.

## Estructura

| Carpeta | Contenido |
|---------|-----------|
| `app/` | Proyecto Django (core, area, templates, static) |
| `app/area/` | Lógica de negocio del área — personalizar aquí |
| `app/scripts/` | Setup y servidor local |
| `.cursor/` | Agentes, skills y reglas para Cursor |
| `guiasydocs/` | Guías para consultores |
| `vercel.json`, `build.sh` | Deploy en Vercel |

## Documentación

| Archivo | Contenido |
|---------|-----------|
| [guiasydocs/GUIA-CONSULTOR.md](guiasydocs/GUIA-CONSULTOR.md) | Ejemplos de prompts, agentes y flujo Git |
| [guiasydocs/TEMPLATE.md](guiasydocs/TEMPLATE.md) | Stack permitido y convenciones |
| [guiasydocs/AGENTS.md](guiasydocs/AGENTS.md) | Orquestación de agentes (referencia IA) |

## Deploy

1. Subir repo a GitHub (skill `control-versiones`)
2. Conectar repo en Vercel
3. Configurar variables de entorno (ver `.env.example`)
4. Merge a `main` → deploy automático

Patrón de referencia corporativo: repo **Universidad Quantum (UQ)**.

## Stack técnico

- Django 5.1.2, Python 3.12, Tailwind 3 (CDN), WhiteNoise
- SQLite (dev) / PostgreSQL Neon (prod)
- Vercel serverless (monolito Django)
