# Challenger SQL - Sistema de Ventas

## 1. Descripción del proyecto
Sistema de gestión relacional diseñado para una tienda de tecnología. Este proyecto modela las operaciones comerciales básicas, permitiendo registrar clientes, productos, ventas y el detalle de cada transacción. El objetivo es facilitar la toma de decisiones mediante la extracción de métricas clave de negocio utilizando consultas SQL interactivas.

## 2. Tecnologías utilizadas
* **Base de datos:** PostgreSQL 
* **Lenguaje:** SQL
* **Infraestructura:** Docker (Contenedor de PostgreSQL)

## 3. Instrucciones de uso
Para ejecutar este proyecto utilizando **Docker**, sigue estos pasos desde tu terminal en la carpeta raíz del proyecto:

### A. Levantar el entorno
1. Asegúrate de tener **Docker Desktop** iniciado.
2. Inicia el contenedor de PostgreSQL:
   ```bash
   docker run --name postgres-challenger -e POSTGRES_PASSWORD=tu_contraseña -p 5432:5432 -d postgres
   ```
3. Copia los archivos al contenedor:
```bash
docker cp schema.sql postgres-challenger:/schema.sql
docker cp seed.sql postgres-challenger:/seed.sql
docker cp report.sql postgres-challenger:/report.sql
```

### B. Ejecución de scripts
1. Entra a la consola del contenedor:
```bash
docker exec -it postgres-challenger psql -U postgres
```
2. Dentro de `psql`, ejecuta los archivos en el siguiente orden:
```sql
CREATE DATABASE sistema_ventas;
\c sistema_ventas
\i /schema.sql
\i /seed.sql
\i /report.sql
```

## 4. Diagrama ER (Entidad-Relación)
```mermaid
erDiagram
    CLIENTES ||--o{ VENTAS : "realiza"
    VENTAS ||--|{ DETALLE_VENTA : "contiene"
    PRODUCTOS ||--o{ DETALLE_VENTA : "es parte de"

    CLIENTES {
        int id_cliente PK
        varchar nombre
        varchar email
    }
    PRODUCTOS {
        int id_producto PK
        varchar nombre
        numeric precio
    }
    VENTAS {
        int id_venta PK
        date fecha
        int id_cliente FK
    }
    DETALLE_VENTA {
        int id_detalle PK
        int id_venta FK
        int id_producto FK
        int cantidad
    }
```

## 5. Nota sobre el nivel 6 (Consulta trampa)
La consulta trampa incluida en `report.sql` (`WHERE precio < 0`) no retorna resultados debido a la restricción `CHECK (precio > 0)` definida en el `schema.sql`. Esto garantiza la integridad de los datos, evitando valores negativos en el catálogo de productos.