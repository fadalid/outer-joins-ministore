# Práctica SQL: Análisis de Inventario y Ventas con Outer JOINs (MiniStore)

## 📌 Descripción del Proyecto
Este proyecto analiza la integridad de los datos entre el catálogo de productos y el historial de ventas de MiniStore. El objetivo principal es realizar una auditoría de calidad de datos para identificar:  
- Productos del catálogo que nunca fueron vendidos (inventario inmovilizado).  
- Transacciones registradas con IDs de productos inexistentes (registros huérfanos/errores de carga).  
- Una vista consolidada de auditoría completa sobre ambas entidades.  

## 🛠️ Estructura del Repositorio

outer-joins-ministore/  
├── schema.sql      # Creación de tablas e inserción de datos de prueba  
├── soluciones.sql  # Consultas SQL para auditoría (LEFT, RIGHT y FULL JOINs)  
└── README.md       # Documentación y análisis de los resultados  

## 💡 Preguntas de Análisis y Justificación Técnica

### 1. ¿Por qué se utilizó LEFT JOIN para la Consulta 1 y no INNER JOIN?  
**Razón técnica:** En la Consulta 1 se buscaba auditar todo el catálogo de productos. Al colocar la tabla productos a la izquierda (FROM productos LEFT JOIN ventas...), garantizamos que los 9 productos del catálogo aparezcan en el resultado, tengan o no ventas asociadas.  

**¿Qué se perdería con INNER JOIN?:** Un INNER JOIN devuelve únicamente las filas donde existe coincidencia exacta entre ambas tablas. Si hubiésemos usado INNER JOIN, los productos 108 (Hub USB-C 7p) y 109 (Parlante Bluetooth) habrían quedado descartados del resultado, ocultando el hecho de que nunca se vendieron.  

### 2. ¿Por qué se utilizó RIGHT JOIN para la Consulta 2?
**Razón técnica:** Para responder si existen ventas con productos no catalogados, la tabla de interés primario pasa a ser ventas. Al hacer FROM productos RIGHT JOIN ventas..., la tabla ventas queda a la derecha, obligando a la consulta a traer el 100% de las transacciones, buscando su correspondencia en productos.  

Ubicación de tablas: 
- **Tabla a la izquierda:** productos  
- **Tabla a la derecha:** ventas  
(Nota: Conceptualmente equivale a un LEFT JOIN invirtiendo el orden de las tablas: FROM ventas LEFT JOIN productos...).

### 3. ¿Qué representan los valores NULL en los resultados?
En las uniones externas, los valores NULL no son un error del sistema, sino indicadores clave de falta de coincidencia:  
- **Consulta 1** (ventas.venta_id IS NULL): Ejemplo concreto: El producto 108 (Hub USB-C 7p) aparece con todas las columnas provenientes de ventas en NULL. Esto confirma de forma directa que ese producto está en el catálogo pero jamás registró una venta.  
- **Consulta 2** (productos.producto_id IS NULL): Ejemplo concreto: La transacción venta_id = 10 fue registrada para el producto_id = 999. Dado que el ID 999 no existe en la tabla productos, las columnas del catálogo devuelven NULL. Esto revela un registro huérfano (un error de tipeo en caja o una inconsistencia de clave foránea).  

### 4. ¿Cuándo usarías FULL OUTER JOIN en un caso real de negocio?  
Un FULL OUTER JOIN (o su equivalente con UNION en MySQL) es la herramienta idónea durante procesos de ETL y auditorías de migración de datos:  
**Caso real:** Cuando fusionás dos sistemas distintos (por ejemplo, tras la adquisición de una nueva tienda o la unificación de dos bases de datos legacy). El FULL OUTER JOIN te permite generar un tablero de control único donde detectás en una sola ejecución:  
- Registros que existen solo en el Sistema A.  
- Registros que existen solo en el Sistema B.  
- Registros que coinciden perfectamente en ambos.
