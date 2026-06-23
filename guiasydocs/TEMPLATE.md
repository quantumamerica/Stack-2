# Stack 2 — Guía del repositorio plantilla

Plantilla IT para áreas que escalan del Stack 1 (scripts locales) al Stack 2 (Django + Git + Vercel).

## Stack permitido

| Componente | Versión / nota |
|------------|----------------|
| Python | 3.12 |
| Django | 5.1.2 |
| python-dotenv | Variables de entorno |
| WhiteNoise | Archivos estáticos |
| Tailwind CSS | 3.x vía CDN en templates |
| Base de datos dev | SQLite |
| Base de datos prod | PostgreSQL (Neon) |
| Deploy | Vercel |

**No incluir sin aprobación IT:** DRF, Celery, Redis, librerías extra.

## Estructura del repo

```
Stack 2/
├── app/                    # Proyecto Django
│   ├── core/               # settings, urls, wsgi
│   ├── area/               # App del área (personalizar)
│   ├── templates/
│   ├── static/
│   ├── scripts/            # setup_venv.ps1, run_dev.ps1
│   ├── manage.py
│   └── requirements.txt
├── .cursor/                # Agentes, skills, rules
├── guiasydocs/             # Documentación humana
├── vercel.json
├── build.sh
├── .env.example
└── README.md
```

## Personalización por área

1. Renombrar modelos en `app/area/models.py` según dominio
2. Agregar vistas, urls y templates en `app/area/` y `app/templates/pages/`
3. Actualizar `README.md` con descripción del área
4. Mantener `.env.example` sincronizado con variables usadas

## Seguridad

- `.env` en `app/` — nunca en Git
- Datos reales en `app/media/` — gitignored
- Secretos solo en Vercel Environment Variables en prod

## Patrones Django (referencia UQ)

- Vistas function-based + `@login_required`
- Templates con layout base
- Monolito modular por apps
- API plana sin DRF (si hace falta API, consultar IT)

## Desarrollo asistido

- Consultor define negocio; IA implementa
- Revisar diff antes de Accept
- Branch + PR para cada entrega a IT
- Plantilla bug: "Probé: … Esperaba: … Pasó: …"

## Skills Cursor incluidas

| Skill | Propósito |
|-------|-----------|
| `enrutar-pedido` | Clasificar pedidos |
| `django-app` | Features Django |
| `control-versiones` | Git / PR |
| `deploy-vercel` | Producción |
| `configurar-entorno` | Setup local |
| `resolver-errores-django` | Debugging |
| `ejecutar-y-probar` | Validación |
| `asistente-usuario-area` | Comunicación |

## Calendario del programa (referencia)

| Semana | Tema |
|--------|------|
| 5 | Git + GitHub + Vercel |
| 6 | Reglas Cursor + `.env` + estándares |
| 7 | Branches + PRs + revisión IT |
| 8 | Demo + intro Django avanzado |
