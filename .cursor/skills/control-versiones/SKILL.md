---
name: control-versiones
description: Guía Git, GitHub, branches, commits, pull requests y flujo de aprobación IT en Stack 2. Usar cuando el usuario mencione commit, push, branch, PR, merge, conflicto, historial, GitHub o quiera subir cambios al repo.
---

# Control de versiones — Stack 2

## Objetivo

Guiar a consultores no técnicos para versionar su trabajo con Git y GitHub, sin perder cambios ni romper producción.

## Conceptos en una línea

| Término | Qué es |
|---------|--------|
| **Repositorio (repo)** | Carpeta del proyecto con historial de cambios |
| **Commit** | Foto de los cambios con mensaje descriptivo |
| **Branch (rama)** | Copia segura para trabajar sin tocar `main` |
| **Push** | Subir commits locales a GitHub |
| **Pull Request (PR)** | Pedido formal para que IT revise y fusione cambios |
| **Merge** | Integrar una rama en `main` (dispara deploy en Vercel) |

## Flujo estándar del área

1. Crear rama desde `main`: `feature/nombre-corto`
2. Desarrollar y probar localmente
3. Revisar diff en Cursor (Source Control) antes de commit
4. Commit con mensaje claro en español o inglés técnico breve
5. Push de la rama
6. Abrir PR en GitHub con descripción de negocio
7. IT revisa → merge → Vercel despliega automáticamente

## Reglas de oro

- **Nunca** commitear `.env` con valores reales
- **Nunca** desarrollar directo en `main` salvo acuerdo con IT
- **Siempre** revisar el diff antes de Accept/commit
- Mensajes de commit: qué cambió y por qué (1-2 oraciones)
- Si hay conflicto de merge, pedir ayuda a Cursor con el diff completo

## Comandos PowerShell (copiar tal cual)

Desde la raíz del repo (`Stack 2`):

```powershell
git status
git checkout -b feature/mi-cambio
git add .
git commit -m "Agrega pantalla de listado de pedidos"
git push -u origin feature/mi-cambio
```

## Cursor Source Control

- Panel izquierdo → icono de ramas
- Stage → escribir mensaje → Commit → Push
- Cursor puede generar el mensaje de commit con IA
- Diff view: verde = agregado, rojo = eliminado

## Checklist antes del PR

- [ ] La app corre local (`app/scripts/run_dev.ps1`)
- [ ] No hay secretos en el diff (`.env`, contraseñas)
- [ ] README o guía actualizada si cambió setup o variables
- [ ] Migraciones incluidas si hubo cambios en modelos
- [ ] Descripción del PR en lenguaje de negocio

## Plantilla de descripción de PR

```
## Qué cambia
[En una oración, qué ve el usuario del área]

## Cómo probarlo
1. ...
2. ...

## Notas para IT
- Migraciones: sí/no
- Variables nuevas en Vercel: ...
```

## Responder feedback de IT

- Leer comentarios en GitHub
- Hacer cambios en la **misma rama**
- Nuevo commit + push actualiza el PR automáticamente

## Cuándo escalar

- Conflictos de merge complejos → pegar mensaje de error en chat + subagente `soporte-errores`
- Force push, rebase o reset → **solo con IT**
