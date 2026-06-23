---
name: ejecutar-y-probar
description: Indica cómo ejecutar la app Django del Stack 2, correr tests, migraciones y validar resultados para usuarios no técnicos. Usar después de crear o modificar código, o cuando pregunten cómo probarlo.
---

# Ejecutar y probar — Stack 2

## Servidor local

Desde `app/` con venv creado:

```powershell
.\scripts\run_dev.ps1
```

O manualmente:

```powershell
cd app
.\venv\Scripts\python.exe manage.py runserver 127.0.0.1:8000
```

Abrir http://127.0.0.1:8000/ en el navegador.

## Después de cambiar modelos

```powershell
cd app
.\venv\Scripts\python.exe manage.py makemigrations area
.\venv\Scripts\python.exe manage.py migrate
```

## Tests automáticos

```powershell
cd app
.\venv\Scripts\python.exe manage.py test
```

## Checklist manual (consultor)

1. ¿La página carga sin error 500?
2. ¿Los botones y formularios responden?
3. ¿Los datos se guardan y se ven en listado/admin?
4. ¿Login funciona si la pantalla lo requiere?
5. ¿Se ve bien en pantalla chica?

## Plantilla de feedback al chat

```
Probé: [abrí la URL / envié el formulario]
Esperaba: [X]
Pasó: [Y]
```

## Admin Django

- URL: http://127.0.0.1:8000/admin/
- Usuario creado con `createsuperuser`
- Útil para cargar datos de prueba sin SQL

## No ejecutar sin permiso

- `migrate` contra base de producción
- Scripts que borren datos masivos
- Comandos con `DATABASE_URL` de Neon sin confirmación
