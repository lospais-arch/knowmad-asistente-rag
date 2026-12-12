# Resultados de prueba

Fecha: 12/12/2026. Entorno: n8n Cloud (knowmad.app.n8n.cloud), base vectorial en Supabase con 10 fragmentos indexados.

## Prueba 1: pedido web de una cuenta nueva con proyecto integral

Se ejecutó con los datos de una empresa de prueba (cuenta nueva), no con el archivo `pedido-1`. El criterio aplicado corresponde al verde de las políticas: cuenta nueva con proyecto claro e integral.

| Dato | Resultado |
|---|---|
| Canal | web |
| Pedido | 4 exhibidores y 1 mostrador de recepción para un showroom, plazo de 30 días, ubicación CABA |
| Semáforo | verde |
| Acción sugerida | cotizar_a_medida |
| Motivo | El pedido está dentro de las capacidades de Knowmad y es un proyecto claro e integral |
| Salidas | correo a los socios con el resumen, fila en `Pedidos_entrantes` y borrador de respuesta en Gmail |
| Nodos de la ejecución | todos en verde |

Evidencia: `capturas/ejecucion-exitosa-pedido-1.png`, `capturas/correo-socios-pedido-1.png` y `capturas/planilla-pedidos-entrantes.png`.

## Prueba del workflow de errores

Se disparó el Error Trigger con datos de prueba. Llegó el correo `[ERROR]` con el nodo, el mensaje y el enlace a la ejecución. El Error workflow está asignado en Settings del workflow principal.

Evidencia: `capturas/correo-alerta-de-error.png`, `capturas/error-workflow-asignado.png` y `capturas/workflow-errores-canvas.png`.

## Indexación de la base de conocimiento

Se ejecutó `workflow-indexar-base.json`: 5 documentos, 10 fragmentos en la tabla `documents` de Supabase (embeddings de 1536 dimensiones).

Evidencia: `capturas/indexacion-ejecucion-exitosa.png` y `capturas/supabase-documents-indexados.png`.

## Pruebas no ejecutadas en esta entrega

| Prueba | Archivo | Resultado esperado |
|---|---|---|
| 2. Baja conversión, módulos estándar | `pedido-2` | Cotización con módulos y aviso del historial a los socios |
| 3. Fuera de alcance | `pedido-3` | Declinar con cortesía, borrador de rechazo |
| 4. Datos incompletos | `pedido-4` | Respuesta 400 sin consultar al agente |
