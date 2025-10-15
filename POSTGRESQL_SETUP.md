# Guía de Configuración de PostgreSQL para el Microservicio de Ofertas

## 📦 Instalación de PostgreSQL

### Windows
1. Descargar PostgreSQL desde: https://www.postgresql.org/download/windows/
2. Ejecutar el instalador
3. Durante la instalación:
   - Puerto por defecto: **5432**
   - Usuario por defecto: **postgres**
   - Establecer contraseña (ejemplo: **admin**)

### Linux (Ubuntu/Debian)
```bash
sudo apt update
sudo apt install postgresql postgresql-contrib
sudo systemctl start postgresql
sudo systemctl enable postgresql
```

### macOS
```bash
brew install postgresql@15
brew services start postgresql@15
```

## 🔧 Configuración Inicial

### 1. Acceder a PostgreSQL

**Windows:**
```bash
# Usando psql desde el menú de inicio o:
psql -U postgres
```

**Linux/macOS:**
```bash
sudo -u postgres psql
```

### 2. Crear la Base de Datos

```sql
-- Crear la base de datos
CREATE DATABASE ofertas_db;

-- Verificar que se creó
\l

-- Conectarse a la base de datos
\c ofertas_db

-- Verificar conexión
SELECT current_database();
```

### 3. Crear las Tablas

Puedes elegir una de estas opciones:

#### Opción A: Dejar que Spring Boot cree las tablas (Recomendado para desarrollo)

Con la configuración actual en `application.properties`:
```properties
spring.jpa.hibernate.ddl-auto=update
```

Spring Boot creará automáticamente las tablas al iniciar la aplicación.

#### Opción B: Crear las tablas manualmente

Ejecutar el script SQL incluido en el proyecto:

```bash
psql -U postgres -d ofertas_db -f database-schema.sql
```

O desde psql:
```sql
\c ofertas_db
\i 'C:/Users/epicg/Documents/taller 3/demo/database-schema.sql'
```

### 4. Insertar Datos de Prueba

```sql
-- Conectarse a la base de datos
\c ofertas_db

-- Insertar categorías
INSERT INTO categorias (detalle) VALUES 
    ('Electrónica'),
    ('Ropa'),
    ('Hogar'),
    ('Deportes'),
    ('Libros');

-- Verificar
SELECT * FROM categorias;

-- Insertar una oferta de ejemplo
INSERT INTO ofertas (proveedor_id, titulo, id_categoria, descripcion, precio_base, estado, activo)
VALUES 
    (1, 'Laptop HP i5 8GB RAM', 1, 'Laptop HP con procesador Intel i5', 899.99, 'publicado', true);

-- Verificar
SELECT * FROM ofertas;
```

## 🔍 Comandos Útiles de PostgreSQL

### Comandos básicos en psql

```sql
-- Listar todas las bases de datos
\l

-- Conectarse a una base de datos
\c ofertas_db

-- Listar todas las tablas
\dt

-- Describir una tabla
\d ofertas

-- Ver datos de una tabla
SELECT * FROM ofertas;

-- Salir de psql
\q
```

### Consultas útiles

```sql
-- Ver todas las ofertas con sus categorías
SELECT o.id_ofertas, o.titulo, c.detalle as categoria, o.precio_base, o.estado
FROM ofertas o
INNER JOIN categorias c ON o.id_categoria = c.id_categoria;

-- Ver ofertas con descuentos
SELECT o.titulo, pd.nombre as descuento, pd.tipo_descuento, pd.valor
FROM ofertas o
LEFT JOIN preciosdescuentos pd ON o.id_ofertas = pd.id_ofertas;

-- Contar ofertas por categoría
SELECT c.detalle, COUNT(o.id_ofertas) as total_ofertas
FROM categorias c
LEFT JOIN ofertas o ON c.id_categoria = o.id_categoria
GROUP BY c.detalle;

-- Ver ofertas activas
SELECT * FROM ofertas WHERE activo = true;
```

## 🔐 Configuración de Seguridad (Producción)

### Crear un usuario específico para la aplicación

```sql
-- Crear usuario
CREATE USER ofertas_user WITH PASSWORD 'ofertas_password';

-- Otorgar permisos
GRANT ALL PRIVILEGES ON DATABASE ofertas_db TO ofertas_user;

-- Conectarse a la base de datos
\c ofertas_db

-- Otorgar permisos en el schema
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO ofertas_user;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO ofertas_user;

-- Para permisos en tablas futuras
ALTER DEFAULT PRIVILEGES IN SCHEMA public
GRANT ALL PRIVILEGES ON TABLES TO ofertas_user;

ALTER DEFAULT PRIVILEGES IN SCHEMA public
GRANT ALL PRIVILEGES ON SEQUENCES TO ofertas_user;
```

Luego actualizar en `application.properties`:
```properties
spring.datasource.username=ofertas_user
spring.datasource.password=ofertas_password
```

## 🐳 Configuración con Docker

### Ejecutar PostgreSQL en Docker

```bash
# Descargar y ejecutar PostgreSQL
docker run --name postgres-ofertas \
  -e POSTGRES_USER=postgres \
  -e POSTGRES_PASSWORD=admin \
  -e POSTGRES_DB=ofertas_db \
  -p 5432:5432 \
  -d postgres:15

# Verificar que está corriendo
docker ps

# Ver logs
docker logs postgres-ofertas

# Conectarse al contenedor
docker exec -it postgres-ofertas psql -U postgres -d ofertas_db
```

### Docker Compose (Recomendado)

Crear un archivo `docker-compose.yml` en la raíz del proyecto:

```yaml
version: '3.8'

services:
  postgres:
    image: postgres:15
    container_name: postgres-ofertas
    environment:
      POSTGRES_USER: postgres
      POSTGRES_PASSWORD: admin
      POSTGRES_DB: ofertas_db
    ports:
      - "5432:5432"
    volumes:
      - postgres_data:/var/lib/postgresql/data
      - ./database-schema.sql:/docker-entrypoint-initdb.d/init.sql
    networks:
      - ofertas-network

volumes:
  postgres_data:

networks:
  ofertas-network:
    driver: bridge
```

Ejecutar:
```bash
# Iniciar
docker-compose up -d

# Ver logs
docker-compose logs -f

# Detener
docker-compose down

# Detener y eliminar volúmenes
docker-compose down -v
```

## 🔧 Troubleshooting

### Error: "role does not exist"
```sql
-- Verificar usuarios existentes
\du

-- Crear el usuario si no existe
CREATE USER postgres WITH PASSWORD 'admin' SUPERUSER;
```

### Error: "database does not exist"
```sql
-- Listar bases de datos
\l

-- Crear la base de datos
CREATE DATABASE ofertas_db;
```

### Error: "password authentication failed"
```bash
# Editar pg_hba.conf (Windows)
# Ubicación: C:\Program Files\PostgreSQL\15\data\pg_hba.conf

# Cambiar de 'md5' a 'trust' temporalmente para resetear password
# Luego reiniciar el servicio PostgreSQL
```

### Verificar conexión desde Java

Puedes probar la conexión con este pequeño código:

```java
import java.sql.Connection;
import java.sql.DriverManager;

public class TestConnection {
    public static void main(String[] args) {
        String url = "jdbc:postgresql://localhost:5432/ofertas_db";
        String user = "postgres";
        String password = "admin";
        
        try (Connection conn = DriverManager.getConnection(url, user, password)) {
            System.out.println("Conexión exitosa!");
        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}
```

## 📊 Herramientas GUI Recomendadas

- **pgAdmin 4**: https://www.pgadmin.org/
- **DBeaver**: https://dbeaver.io/
- **DataGrip**: https://www.jetbrains.com/datagrip/

## 🔄 Backup y Restore

### Crear backup
```bash
pg_dump -U postgres -d ofertas_db -f ofertas_backup.sql
```

### Restaurar backup
```bash
psql -U postgres -d ofertas_db -f ofertas_backup.sql
```

---

**Nota**: Asegúrate de que PostgreSQL esté corriendo antes de iniciar la aplicación Spring Boot.
