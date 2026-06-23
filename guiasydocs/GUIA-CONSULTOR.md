# Guía del consultor — Stack 2 (Django + Git + Vercel)

Esta guía es para consultores de área que **no programan** y necesitan herramientas web con login, varios usuarios y despliegue en producción.

---

## Tres conceptos en una frase

| Concepto | Qué es | Lo que vos hacés |
|----------|--------|------------------|
| **Chat** (`Ctrl+L`) | Conversación con la IA | Preguntás, pedís, pegás errores |
| **Agente** | Especialista (crear app, corregir, configurar) | Describís la tarea en lenguaje de negocio |
| **Skill** | Guía interna del proyecto | La IA la activa sola |

**Regla práctica:** describí el caso en español; no hace falta nombrar agentes técnicos.

**Si no sabés qué pedir:** *"No sé qué agente usar para [tu caso]"*.

---

## Stack 1 vs Stack 2

| | Stack 1 | Stack 2 (este repo) |
|---|---------|---------------------|
| Uso | Scripts, Excel, Streamlit local | Web Django, login, producción |
| Usuarios | Una persona | Varios |
| Versiones | Opcional | Git + PR obligatorio con IT |
| Deploy | Local | Vercel |

---

## Dónde escribir en Cursor

| Atajo | Cuándo | Ejemplo |
|-------|--------|---------|
| `Ctrl+L` | Preguntas, errores | "¿Cómo hago un PR?" |
| `Ctrl+I` | Crear varias pantallas | "Creá listado y formulario de pedidos" |
| `@archivo` | Referenciar código | `@app/area/models.py agregá campo estado` |

---

## Agentes del proyecto

### `orquestador` — cuando no sabés por dónde empezar

```
No sé qué agente usar. Necesito que 3 personas carguen solicitudes
y el jefe las apruebe desde una web.
```

### `asistente-consultor` — crear la herramienta web

```
Necesito una pantalla para listar solicitudes del área con filtro por estado,
un formulario para cargar nuevas y que solo usuarios logueados entren.
Campos: título, monto, estado (borrador/enviado/aprobado), fecha.
```

### `soporte-errores` — cuando algo falla

```
Probé: abrí http://127.0.0.1:8000/
Esperaba: la página de inicio
Pasó: [pegar error]
```

### `configurar-proyecto` — primera vez

```
Es la primera vez que abro Stack 2. Guiame para instalar todo y ver la app en local.
```

---

## Git y pull requests (Semana 5–7 del programa)

Flujo resumido:

1. Crear rama: `feature/nombre-corto`
2. Probar en local
3. Commit con mensaje claro
4. Push y abrir PR en GitHub
5. IT revisa → merge → Vercel despliega

Pedí ayuda al chat:

```
Guiame para crear una rama, commitear mis cambios y abrir un PR
para que IT revise la pantalla de solicitudes.
```

---

## Deploy en Vercel

IT conecta el repo a Vercel. Vos te asegurás de:

- No subir `.env` con secretos
- Probar en local antes del PR
- Documentar variables nuevas en `.env.example`

```
¿Qué variables tengo que pedir a IT para Vercel?
```

---

## Cómo probar en local

Después de que la IA implemente algo:

```powershell
cd app
.\scripts\run_dev.ps1
```

Abrí http://127.0.0.1:8000/ y validá como usuario del área.

---

## Más ejemplos

Ver `.cursor/skills/asistente-usuario-area/ejemplos-prompts.md`

## Material del programa

- Curso IA Distribuida en Universidad Quantum (módulo Stack 2)
- Referencia técnica Django: repo Universidad Quantum (UQ)
