# Microservicio de Ofertas

Microservicio desarrollado con Spring Boot 3.5.6 y Lombok para gestionar ofertas, categorías, descuentos, medias y reseñas.

## 📋 Tecnologías

- **Java 17**
- **Spring Boot 3.5.6**
- **Spring Data JPA**
- **PostgreSQL**
- **Lombok**
- **Maven**
- **SpringDoc OpenAPI (Swagger) 2.6.0**

## 🗂️ Estructura del Proyecto

```
src/main/java/com/example/demo/
├── config/              # Configuraciones
│   └── OpenApiConfig.java
├── controller/          # Controladores REST
│   ├── CategoriaController.java
│   └── OfertaController.java
├── dto/                 # Data Transfer Objects
│   ├── CategoriaDTO.java
│   ├── OfertaRequestDTO.java
│   ├── OfertaResponseDTO.java
│   ├── OfertaMediaDTO.java
│   ├── PrecioDescuentoRequestDTO.java
│   ├── PrecioDescuentoDTO.java
│   └── ResenaDTO.java
├── entity/              # Entidades JPA
│   ├── Categoria.java
│   ├── Oferta.java
│   ├── OfertaMedia.java
│   ├── PrecioDescuento.java
│   └── Resena.java
├── exception/           # Excepciones personalizadas
│   ├── BadRequestException.java
│   ├── ResourceNotFoundException.java
│   ├── ErrorResponse.java
│   └── GlobalExceptionHandler.java
├── repository/          # Repositorios JPA
│   ├── CategoriaRepository.java
│   ├── OfertaRepository.java
│   ├── OfertaMediaRepository.java
│   ├── PrecioDescuentoRepository.java
│   └── ResenaRepository.java
└── service/             # Servicios de negocio
    ├── CategoriaService.java
    └── OfertaService.java
```

## 🚀 Configuración

### Base de Datos

1. Crear una base de datos PostgreSQL llamada `ofertas_db`:
```sql
CREATE DATABASE ofertas_db;
```

2. Configurar las credenciales en `application.properties`:
```properties
spring.datasource.url=jdbc:postgresql://localhost:5432/ofertas_db
spring.datasource.username=postgres
spring.datasource.password=admin
```

3. Las tablas se crearán automáticamente al iniciar la aplicación gracias a `spring.jpa.hibernate.ddl-auto=update`

### Ejecutar la Aplicación

```bash
# Con Maven Wrapper
./mvnw spring-boot:run

# O en Windows
mvnw.cmd spring-boot:run
```

La aplicación se ejecutará en `http://localhost:8080`

## � Documentación de la API (Swagger)

La documentación interactiva de la API está disponible a través de Swagger UI:

- **Swagger UI**: http://localhost:8080/swagger-ui.html
- **OpenAPI JSON**: http://localhost:8080/api-docs

Swagger UI te permite:
- ✅ Ver todos los endpoints disponibles
- ✅ Probar los endpoints directamente desde el navegador
- ✅ Ver los modelos de datos (DTOs)
- ✅ Ver las respuestas de ejemplo
- ✅ Ver las validaciones y restricciones

## �📡 Endpoints API

### Categorías

| Método | Endpoint | Descripción |
|--------|----------|-------------|
| POST | `/categorias` | Crear una nueva categoría |
| GET | `/categorias` | Obtener todas las categorías |
| GET | `/categorias/{id}` | Obtener una categoría por ID |
| PUT | `/categorias/{id}` | Actualizar una categoría |
| DELETE | `/categorias/{id}` | Eliminar una categoría |

### Ofertas

| Método | Endpoint | Descripción |
|--------|----------|-------------|
| POST | `/ofertas` | Crear una nueva oferta |
| GET | `/ofertas` | Obtener todas las ofertas activas |
| GET | `/ofertas/categoria/{idCategoria}` | Obtener ofertas filtradas por categoría |
| PUT | `/ofertas/{id}` | Editar una oferta (total o parcialmente) |
| DELETE | `/ofertas/{id}` | Borrado lógico (activo=false, estado='archivado') |
| POST | `/ofertas/{id}/descuentos` | Añadir descuento a una oferta |
| DELETE | `/ofertas/{id}/descuentos/{idDescuento}` | Eliminar descuento de una oferta |

## 📝 Ejemplos de Uso

### 1. Crear una Categoría

**POST** `/categorias`
```json
{
  "detalle": "Electrónica"
}
```

Respuesta:
```json
{
  "idCategoria": 1,
  "detalle": "Electrónica"
}
```

### 2. Obtener todas las Categorías

**GET** `/categorias`

Respuesta:
```json
[
  {
    "idCategoria": 1,
    "detalle": "Electrónica"
  },
  {
    "idCategoria": 2,
    "detalle": "Ropa"
  }
]
```

### 3. Crear una Oferta

**POST** `/ofertas`
```json
{
  "proveedorId": 1,
  "titulo": "Laptop HP i5",
  "idCategoria": 1,
  "descripcion": "Laptop HP con procesador i5, 8GB RAM, 256GB SSD",
  "precioBase": 899.99,
  "estado": "publicado",
  "activo": true,
  "urlsMedia": [
    "https://example.com/imagen1.jpg",
    "https://example.com/imagen2.jpg"
  ]
}
```

### 4. Obtener todas las Ofertas Activas

**GET** `/ofertas`

Respuesta:
```json
[
  {
    "idOfertas": 1,
    "proveedorId": 1,
    "titulo": "Laptop HP i5",
    "categoria": {
      "idCategoria": 1,
      "detalle": "Electrónica"
    },
    "descripcion": "Laptop HP con procesador i5, 8GB RAM, 256GB SSD",
    "precioBase": 899.99,
    "estado": "publicado",
    "creadoEn": "2025-10-15T10:30:00",
    "actualizadoEn": "2025-10-15T10:30:00",
    "activo": true,
    "medias": [
      {
        "idMedia": 1,
        "url": "https://example.com/imagen1.jpg"
      }
    ],
    "descuentos": [],
    "resenas": []
  }
]
```

### 5. Añadir Descuento a una Oferta

**POST** `/ofertas/1/descuentos`
```json
{
  "nombre": "Black Friday",
  "tipoDescuento": "porcentaje",
  "fechaInicio": "2025-11-25T00:00:00",
  "fechaFin": "2025-11-30T23:59:59",
  "valor": 20.00
}
```

### 6. Actualizar una Oferta

**PUT** `/ofertas/1`
```json
{
  "titulo": "Laptop HP i5 - Actualizada",
  "precioBase": 849.99,
  "estado": "publicado"
}
```

### 7. Eliminar una Oferta (Borrado Lógico)

**DELETE** `/ofertas/1`

Esto establecerá `activo=false` y `estado='archivado'`

## 🛡️ Validaciones

El sistema incluye validaciones automáticas:

- **Título**: Obligatorio, máximo 150 caracteres
- **Precio Base**: Obligatorio, mayor a 0
- **Estado**: Solo puede ser 'borrador', 'publicado' o 'archivado'
- **Tipo de Descuento**: Solo 'porcentaje' o 'monto'
- **Fechas de Descuento**: La fecha de fin debe ser posterior a la de inicio
- **Calificación**: Entre 1 y 5

## ⚠️ Manejo de Errores

El sistema cuenta con un `GlobalExceptionHandler` que maneja:

- **404 Not Found**: Recursos no encontrados
- **400 Bad Request**: Datos inválidos o validaciones fallidas
- **500 Internal Server Error**: Errores del servidor

Ejemplo de respuesta de error:
```json
{
  "status": 404,
  "message": "Oferta no encontrada con ID: 99",
  "timestamp": "2025-10-15T10:30:00"
}
```

## 🔄 Características Principales

1. **Borrado Lógico**: Las ofertas no se eliminan físicamente, solo se marcan como inactivas
2. **Auditoría**: Fechas de creación y actualización automáticas
3. **Relaciones Bidireccionales**: Entre ofertas, categorías, medias, descuentos y reseñas
4. **Validación de Datos**: Con Bean Validation (Jakarta Validation)
5. **Manejo Global de Excepciones**: Respuestas consistentes en caso de error
6. **Transacciones**: Operaciones atómicas con `@Transactional`

## 📊 Modelo de Datos

```
Categorias
  └── Ofertas (1:N)
       ├── OfertasMedia (1:N)
       ├── PreciosDescuentos (1:N)
       └── Resenas (1:N)
```

## 🔧 Personalización

Para cambiar el puerto del servidor, modifica en `application.properties`:
```properties
server.port=8081
```

Para cambiar el comportamiento de creación de tablas:
```properties
# Opciones: create, create-drop, update, validate, none
spring.jpa.hibernate.ddl-auto=update
```

## 📦 Compilar el Proyecto

```bash
./mvnw clean package
```

El archivo JAR se generará en `target/demo-0.0.1-SNAPSHOT.jar`

## 🐳 Docker (Opcional)

Puedes usar Docker para PostgreSQL:
```bash
docker run --name postgres-ofertas -e POSTGRES_PASSWORD=admin -e POSTGRES_DB=ofertas_db -p 5432:5432 -d postgres:15
```

## 📚 Documentación Adicional

- **[SWAGGER_GUIDE.md](SWAGGER_GUIDE.md)** - Guía completa de uso de Swagger/OpenAPI
- **[POSTGRESQL_SETUP.md](POSTGRESQL_SETUP.md)** - Configuración detallada de PostgreSQL
- **[database-schema.sql](database-schema.sql)** - Script SQL para crear las tablas
- **[postman-collection.json](postman-collection.json)** - Colección de Postman para probar la API

---

**Desarrollado con ❤️ usando Spring Boot y Lombok**
