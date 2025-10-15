# Documentación de API con Swagger (OpenAPI 3)

Este microservicio incluye documentación automática e interactiva de la API mediante **SpringDoc OpenAPI** (Swagger).

## 🌐 Acceso a la Documentación

Una vez que la aplicación esté en ejecución, puedes acceder a la documentación en:

### Swagger UI (Interfaz Interactiva)
```
http://localhost:8080/swagger-ui.html
```

### OpenAPI JSON (Especificación)
```
http://localhost:8080/api-docs
```

## 📚 ¿Qué es Swagger UI?

Swagger UI es una interfaz web interactiva que te permite:

- ✅ **Ver todos los endpoints** disponibles en la API
- ✅ **Probar endpoints** directamente desde el navegador sin necesidad de Postman
- ✅ **Ver modelos de datos** (DTOs) con sus propiedades y validaciones
- ✅ **Ver respuestas de ejemplo** para cada endpoint
- ✅ **Autenticar** y probar endpoints protegidos
- ✅ **Exportar** la especificación OpenAPI en JSON o YAML

## 🎯 Características Implementadas

### 1. Información de la API

La documentación incluye:
- **Título**: API de Microservicio de Ofertas
- **Versión**: 1.0.0
- **Descripción**: API RESTful para gestionar ofertas, categorías, descuentos, medias y reseñas
- **Servidor**: http://localhost:8080 (Desarrollo)
- **Contacto**: contacto@ofertas.com

### 2. Agrupación por Tags

Los endpoints están organizados en grupos lógicos:

#### 📦 **Categorías**
- Crear, listar, actualizar y eliminar categorías

#### 🛍️ **Ofertas**
- Gestión completa de ofertas
- Gestión de descuentos asociados a ofertas

### 3. Documentación Detallada de Endpoints

Cada endpoint incluye:
- **Descripción** detallada de su funcionalidad
- **Parámetros** requeridos y opcionales
- **Códigos de respuesta HTTP** con sus significados
- **Modelos de request** y **response**
- **Ejemplos** de datos

### 4. Schemas de Datos (DTOs)

Todos los DTOs están documentados con:
- **Descripción** de cada campo
- **Tipo de dato**
- **Validaciones** (requerido, tamaño, formato, etc.)
- **Ejemplos** de valores

## 🚀 Cómo Usar Swagger UI

### Paso 1: Iniciar la Aplicación

```bash
mvnw.cmd spring-boot:run
```

### Paso 2: Abrir Swagger UI

Navega a: http://localhost:8080/swagger-ui.html

### Paso 3: Explorar los Endpoints

1. **Ver grupos de endpoints**: Haz clic en "Categorías" u "Ofertas"
2. **Expandir un endpoint**: Haz clic en el método HTTP (GET, POST, PUT, DELETE)
3. **Ver detalles**: Revisa la descripción, parámetros y respuestas

### Paso 4: Probar un Endpoint

#### Ejemplo: Crear una Categoría

1. Expande **POST /categorias**
2. Haz clic en **"Try it out"**
3. Edita el JSON del request:
   ```json
   {
     "detalle": "Electrónica"
   }
   ```
4. Haz clic en **"Execute"**
5. Verás la respuesta completa con:
   - Código de estado HTTP
   - Body de la respuesta
   - Headers

#### Ejemplo: Crear una Oferta

1. Expande **POST /ofertas**
2. Haz clic en **"Try it out"**
3. Edita el JSON:
   ```json
   {
     "proveedorId": 1,
     "titulo": "Laptop HP i5 8GB RAM",
     "idCategoria": 1,
     "descripcion": "Laptop HP con procesador Intel i5",
     "precioBase": 899.99,
     "estado": "publicado",
     "activo": true,
     "urlsMedia": [
       "https://example.com/laptop1.jpg"
     ]
   }
   ```
4. Haz clic en **"Execute"**

## 📋 Endpoints Documentados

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
| GET | `/ofertas/categoria/{idCategoria}` | Obtener ofertas por categoría |
| PUT | `/ofertas/{id}` | Actualizar una oferta |
| DELETE | `/ofertas/{id}` | Eliminar oferta (borrado lógico) |
| POST | `/ofertas/{id}/descuentos` | Añadir descuento a una oferta |
| DELETE | `/ofertas/{id}/descuentos/{idDescuento}` | Eliminar descuento |

## 🎨 Personalización de Swagger

### Configuración Actual

En `application.properties`:

```properties
# Configuración de Swagger/OpenAPI
springdoc.api-docs.path=/api-docs
springdoc.swagger-ui.path=/swagger-ui.html
springdoc.swagger-ui.tags-sorter=alpha
springdoc.swagger-ui.operations-sorter=alpha
springdoc.show-actuator=false
```

### Opciones Adicionales

Puedes agregar más configuraciones:

```properties
# Habilitar documentación de actuator
springdoc.show-actuator=true

# Cambiar la ruta de Swagger UI
springdoc.swagger-ui.path=/documentation

# Deshabilitar Swagger UI (solo producción)
springdoc.swagger-ui.enabled=false

# Personalizar el orden de tags
springdoc.swagger-ui.tags-sorter=alpha
springdoc.swagger-ui.operations-sorter=method

# Establecer servidor por defecto
springdoc.swagger-ui.tryItOutEnabled=true
```

## 📖 Modelos de Datos Documentados

### CategoriaDTO
```json
{
  "idCategoria": 1,         // ID único (READ-ONLY)
  "detalle": "Electrónica"  // Nombre de la categoría (máx. 50 caracteres)
}
```

### OfertaRequestDTO
```json
{
  "proveedorId": 1,                    // ID del proveedor (obligatorio)
  "titulo": "Laptop HP i5",             // Título (obligatorio, máx. 150 caracteres)
  "idCategoria": 1,                     // ID de categoría (obligatorio)
  "descripcion": "Descripción...",      // Descripción (opcional, máx. 400 caracteres)
  "precioBase": 899.99,                 // Precio base (obligatorio, > 0)
  "estado": "publicado",                // Estado: borrador, publicado o archivado
  "activo": true,                       // Si está activa
  "urlsMedia": ["url1.jpg", "url2.jpg"] // URLs de imágenes
}
```

### PrecioDescuentoRequestDTO
```json
{
  "nombre": "Black Friday",              // Nombre del descuento (obligatorio)
  "tipoDescuento": "porcentaje",         // Tipo: porcentaje o monto
  "fechaInicio": "2025-11-25T00:00:00",  // Fecha de inicio
  "fechaFin": "2025-11-30T23:59:59",     // Fecha de fin
  "valor": 20.00                         // Valor del descuento
}
```

## 🔧 Deshabilitando Swagger en Producción

Para deshabilitar Swagger en producción, agrega en `application-prod.properties`:

```properties
springdoc.api-docs.enabled=false
springdoc.swagger-ui.enabled=false
```

O usa perfiles de Spring:

```bash
java -jar demo.jar --spring.profiles.active=prod
```

## 📦 Exportar la Especificación OpenAPI

### Formato JSON
```
http://localhost:8080/api-docs
```

### Guardar localmente
```bash
curl http://localhost:8080/api-docs > api-specification.json
```

Luego puedes importar esta especificación en:
- **Postman**: Import → Upload Files
- **Insomnia**: Import → From URL
- **Swagger Editor**: https://editor.swagger.io/

## 🎯 Ventajas de Usar Swagger

1. **Documentación Automática**: Se actualiza automáticamente con cada cambio en el código
2. **Testing Interactivo**: Prueba endpoints sin herramientas externas
3. **Generación de Clientes**: Genera código cliente en diferentes lenguajes
4. **Estándar de Industria**: OpenAPI es el estándar para documentar APIs REST
5. **Colaboración**: Comparte la URL de Swagger con tu equipo
6. **Validación**: Verifica que tu API cumpla con las especificaciones

## 🔗 Enlaces Útiles

- **SpringDoc OpenAPI**: https://springdoc.org/
- **OpenAPI Specification**: https://swagger.io/specification/
- **Swagger Editor**: https://editor.swagger.io/
- **Swagger UI**: https://swagger.io/tools/swagger-ui/

---

**¡Disfruta de una documentación de API profesional y siempre actualizada!** 🚀
