# Ejemplos de prompts — Stack 2

Copiá y adaptá estos textos en el chat de Cursor (`Ctrl+L` o `Ctrl+I`).

---

## Crear funcionalidad web

```
Necesito una pantalla donde el equipo vea todos los pedidos del área,
con filtro por estado y fecha. Solo usuarios logueados.
Los datos son: cliente, monto, estado (pendiente/aprobado), fecha.
```

```
Agregá un formulario para cargar un pedido nuevo con validación
de que el monto sea mayor a cero.
```

---

## Git y pull requests

```
Quiero subir mis cambios a GitHub. Guiame paso a paso para crear
una rama, hacer commit y abrir un PR para que IT lo revise.
```

```
Tengo un conflicto al hacer merge. Te pego el mensaje de Git:
[pegar error]
```

---

## Deploy y Vercel

```
La app funciona en local pero en Vercel da error 500.
Te pego el log: [pegar]
```

```
¿Qué variables tengo que configurar en Vercel para que funcione en producción?
```

---

## Errores

```
Probé: abrí http://127.0.0.1:8000/admin/
Esperaba: ver el login
Pasó: [pegar error completo]
```

```
Probé: corrí migrate
Esperaba: que cree las tablas
Pasó: OperationalError no such table...
```

---

## Primera vez / configuración

```
Es la primera vez que abro este repo. Guiame para instalar Python,
crear el .env y levantar el servidor local.
```

---

## Orientación

```
No sé qué agente usar. Necesito una herramienta web con login
para que 5 personas del área carguen datos. ¿Por dónde empiezo?
```

---

## Plantilla CRACO (pedidos complejos)

```
Contexto: Somos el área X, tenemos datos en Excel que hoy cargamos a mano.
Regla: Solo el jefe puede aprobar registros.
Acción: Pantalla web para cargar, listar y aprobar.
Criterios: Que quede registro de quién aprobó y cuándo.
Output: Listado filtrable + botón aprobar.
```
