# Plataforma Web Talentia - Backend

## Descripción General

Plataforma Web Talentia es una solución desarrollada para la gestión integral de Talento Humano, Nómina, Asistencia y Seguridad.

El proyecto está construido sobre tecnologías Java modernas utilizando Spring Boot como framework principal, PostgreSQL como motor de base de datos y una arquitectura basada en APIs REST.

---

# Características Principales

- Gestión de Empleados
- Gestión de Usuarios y Seguridad
- Control de Roles y Perfiles
- Gestión de Catálogos Paramétricos
- Gestión de Asistencia
- Gestión de Perfiles Horarios
- Gestión de Nómina
- Rubros Fijos y Variables
- Versionamiento Histórico de Información (SCD Tipo 2)
- APIs REST seguras mediante JWT

---

# Arquitectura Tecnológica

## Backend

- Java 21
- Spring Boot
- Spring Data JPA
- Hibernate
- Spring Security
- JWT Authentication
- Maven

## Base de Datos

- PostgreSQL

## Herramientas de Desarrollo

### Eclipse IDE

Desarrollado utilizando:

```text
Eclipse IDE for Enterprise Java and Web Developers

Version: 2025-03 (4.35.0)
Build id: 20250306-0812
```

### Administración de Base de Datos

```text
pgAdmin 4

Version: 9.12
```

### Pruebas de APIs

```text
Postman
```

---

# Requisitos Previos

Antes de ejecutar el proyecto localmente se debe tener instalado:

## Java

```text
Java 21
```

Validar instalación:

```bash
java -version
```

---

## Maven

Validar instalación:

```bash
mvn -version
```

---

## PostgreSQL

Versión recomendada:

```text
PostgreSQL 15 o superior
```

Validar instalación:

```bash
psql --version
```

---

# Estructura del Proyecto

```text
plataformawebtthh
│
├── projects/
├── database/
│   └── backup_talentia.sql
│
├── postman/
│   └── TFM.postman_collection.json
	 └── Prueba_Carga.postman_collection.json
	 └── Prueba_Rendimiento.postman_collection.json
│
├── docs/
│   ├── ArquitecturaTFMfinal.png
│
└── pom.xml
```

---

# Configuración de Base de Datos

## Restaurar Respaldo

El repositorio incluye un respaldo completo de la base de datos:

```text
database/backup_talentia.sql
```

Crear previamente la base:

```sql
CREATE DATABASE db_talento_humano;
```

Restaurar:

```bash
psql -U postgres \
     -h localhost \
     -p 5432 \
     -d db_talento_humano \
     -f backup_talentia.sql
```

---

# Configuración del Backend

Editar el archivo:

```text
src/main/resources/application.properties
```

o

```text
src/main/resources/application.yml
```

Configurando los parámetros correspondientes:

```properties
spring.datasource.url=jdbc:postgresql://localhost:5432/db_talento_humano
spring.datasource.username=postgres
spring.datasource.password=********
```

---

# Compilación del Proyecto

Ejecutar:

```bash
mvn clean install
```

Si la compilación es exitosa deberá generarse el artefacto correspondiente dentro de:

```text
target/
```

---

# Ejecución del Sistema

## Desde Eclipse

```text
Run As -> Spring Boot Application
```

---

## Desde Consola

```bash
mvn spring-boot:run
```

---

# Verificación de Inicio

Una vez iniciado correctamente se deberá visualizar en consola:

```text
Started Application
```

o

```text
Started PlataformaWebTTHHApplication
```

---

# Seguridad

La plataforma implementa autenticación basada en JWT.

Para consumir cualquier endpoint protegido se debe incluir:

```http
Authorization: Bearer <token>
```

---

# Gestión de Catálogos

La plataforma dispone de un servicio genérico de consulta de catálogos.

## Endpoint

```http
GET /api/v1/consultas/catalogo/{catalogo}
```

### Ejemplo

```http
GET /api/v1/consultas/catalogo/rhCargo?idSicom=1
```

---

# Gestión de Empleados

## Listar Empleados

```http
GET /api/v1/empleados/lista/{idSicom}
```

---

## Obtener Detalle

```http
GET /api/v1/empleados/detalle
```

---

## Buscar por Identificación

```http
GET /api/v1/empleados/detalleIdentificacion
```

---

## Registrar / Actualizar Empleado

```http
POST /api/v1/empleados/procesar
```

### Reglas de Negocio

#### Crear Empleado

```json
{
  "idGecon": null
}
```

---

#### Actualizar Empleado

```json
{
  "idGecon": 1
}
```

El mismo endpoint es utilizado tanto para registro como para actualización.

---

# Versionamiento Histórico

El módulo de empleados implementa una estrategia de versionamiento histórico basada en:

```text
SCD Tipo 2 (Slowly Changing Dimension Type 2)
```

Esto permite:

- Mantener historial de cambios.
- Preservar trazabilidad.
- Consultar versiones históricas de los empleados.

---

# Pruebas con Postman

El repositorio incluye una colección de Postman para facilitar las pruebas de las APIs.

Ubicación:

```text
postman/TFM.postman_collection.json
```

Importar la colección directamente en Postman.

---

# Respaldo de Base de Datos

Se recomienda generar un respaldo antes de realizar cambios estructurales.

Ejemplo:

```bash
pg_dump \
-U postgres \
-h localhost \
-p 5432 \
-F p \
-d db_talento_humano \
--create \
--clean \
--no-owner \
--verbose \
-f backup_talentia.sql
```

Este respaldo incluye:

- Tablas
- Datos
- Índices
- Restricciones
- Secuencias
- Funciones
- Triggers
- Relaciones

---

# Consideraciones Importantes

- No modificar manualmente registros históricos.
- Mantener la integridad referencial de las tablas de Nómina.
- Utilizar siempre los servicios de negocio para inserciones y actualizaciones.
- Realizar respaldos periódicos de la base de datos.
- Probar cambios funcionales utilizando la colección oficial de Postman.

---

# Autor

Proyecto desarrollado para la Plataforma Web TTHH.

Tecnologías principales:

- Java 21
- Spring Boot
- PostgreSQL
- JPA / Hibernate
- JWT
- Maven
- Eclipse IDE