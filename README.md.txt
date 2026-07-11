
Gabriela Rivadero

1. ¿Por qué usaste LEFT JOIN para la Consulta 1 y no INNER JOIN? ¿Qué se perdería si usaras INNER JOIN?

Se utilizó `LEFT JOIN` porque la pregunta de negocio busca identificar qué productos del catálogo nunca fueron vendidos.

En la consulta, la tabla principal es `productos`, por lo que necesitamos conservar todos sus registros, incluso si no existe una venta asociada.

```sql
FROM productos p
LEFT JOIN ventas v
ON p.producto_id = v.producto_id
El LEFT JOIN devuelve todos los productos y agrega la información de ventas únicamente cuando existe coincidencia.

Si se hubiera utilizado un INNER JOIN, solamente aparecerían los productos que poseen al menos una venta registrada, eliminando del resultado los productos nunca vendidos.

En este ejercicio se perderían los siguientes productos:

Producto 108 → Hub USB-C 7p
Producto 109 → Parlante Bluetooth

Estos productos son precisamente los que el área de operaciones necesita identificar para analizar problemas de rotación de inventario, promociones o decisiones de discontinuación.

2. ¿Por qué usaste RIGHT JOIN para la Consulta 2? ¿Qué tabla está a la izquierda y cuál a la derecha en tu consulta?

La Consulta 2 tiene como objetivo detectar ventas registradas con productos inexistentes en el catálogo, es decir, registros huérfanos.

La consulta utilizada fue:

FROM productos p
RIGHT JOIN ventas v
ON p.producto_id = v.producto_id

En esta consulta:

Tabla izquierda: productos
Tabla derecha: ventas

Se utilizó RIGHT JOIN porque necesitamos conservar todas las filas de la tabla ventas, incluso aquellas que no tengan coincidencia en la tabla productos.

Gracias a esto fue posible identificar la siguiente inconsistencia:

venta_id	producto_id
10	999

El producto 999 no existe en el catálogo, por lo que las columnas provenientes de la tabla productos aparecen como NULL.

Este tipo de análisis es muy importante porque permite detectar errores de carga, problemas de migración de datos o fallas en la integridad referencial del sistema.

3. ¿Qué representan los valores NULL en cada resultado?

Los valores NULL obtenidos en los OUTER JOIN no representan errores de la consulta, sino información muy valiosa para el análisis.

Consulta 1

Cuando venta_id aparece como NULL, significa que el producto existe en el catálogo pero nunca fue vendido.

Ejemplo:

producto_id	nombre	venta_id
108	Hub USB-C 7p	NULL
109	Parlante Bluetooth	NULL

Esto indica que dichos productos no poseen registros asociados en la tabla ventas.

Desde el punto de vista del negocio, esta información puede utilizarse para:

analizar baja demanda;
aplicar promociones;
revisar el stock disponible;
considerar la discontinuación del producto.
Consulta 2

Cuando las columnas provenientes de productos aparecen como NULL, significa que existe una venta registrada cuyo producto no figura en el catálogo.

Ejemplo:

venta_id	producto_id
10	999

En este caso, la venta existe pero el producto no.

Esto representa un registro huérfano y puede indicar:

errores de carga manual;
eliminación incorrecta de productos;
problemas de integración entre sistemas;
fallas en la definición de claves foráneas.
4. ¿Cuándo usarías FULL OUTER JOIN en un caso real de negocio?

El FULL OUTER JOIN se utiliza cuando se necesita realizar una auditoría completa sin perder registros de ninguna de las tablas involucradas.

Este tipo de unión permite visualizar simultáneamente:

registros correctamente relacionados;
registros existentes únicamente en la primera tabla;
registros existentes únicamente en la segunda tabla.

Algunos ejemplos reales son:

Auditoría de inventario

Comparar el catálogo de productos con las ventas para detectar productos sin movimiento y ventas asociadas a productos inexistentes.

Integración de sistemas

Comparar información proveniente de un ERP y un CRM para detectar registros faltantes en alguno de los sistemas.

Migración de bases de datos

Validar que todos los registros hayan sido transferidos correctamente al nuevo sistema.

Análisis de clientes

Detectar clientes registrados que nunca realizaron compras y compras que quedaron asociadas a clientes inexistentes.

En este ejercicio, el FULL OUTER JOIN permitió obtener una vista completa del estado de los datos, mostrando:

Productos vendidos correctamente.
Productos que nunca tuvieron ventas.
Ventas asociadas a productos inexistentes.

De esta forma se logra una auditoría integral de la calidad de los datos antes de construir reportes o dashboards.