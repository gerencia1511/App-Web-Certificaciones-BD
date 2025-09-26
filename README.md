# SGAC-Aoxlab-Bd: Base de Datos para Gestión de Certificaciones

Este repositorio contiene el esquema, la documentación y los scripts de la base de datos para el **Sistema de Gestión de Expedientes de Certificación (SGAC)** de Aoxlab. El proyecto está diseñado en PostgreSQL y preparado para su futura integración con un backend en Django.

## Descripción del Proyecto

El objetivo de esta base de datos es centralizar y gestionar todo el ciclo de vida de los expedientes de certificación, desde la solicitud inicial hasta la emisión y seguimiento de certificados.

Para una descripción detallada del análisis, diseño y justificación, consulta el siguiente documento:
*   [**Visión General del Proyecto**]

## Estructura de la Base de Datos

El modelo de datos está diseñado para dar soporte a usuarios, empresas, solicitudes, evaluaciones, y más.

### Diagrama Entidad-Relación
El siguiente diagrama muestra las principales entidades y sus relaciones:
*   [**Ver Diagrama Entidad-Relación**]

### Diccionario de Datos
Para una descripción detallada de cada tabla y columna, consulta el diccionario de datos:
*   [**Ver Diccionario de Datos**]

## Cómo Empezar

Para desplegar esta base de datos en un entorno PostgreSQL local, sigue estos pasos.

### Prerrequisitos
- Tener instalado PostgreSQL.
- Tener un cliente de base de datos como `psql` o pgAdmin.

### Instalación

1.  **Clonar el repositorio:**
    ```
    git clone https://github.com/gerencia1511/App-Web-Certificaciones-BD.git
    cd SGAC-Aoxlab-Bd
    ```

2.  **Crear la base de datos** en PostgreSQL con el nombre `SGAC-Aoxlab-Bd`.

3.  **Ejecutar el script de creación del esquema:**
    Puedes ejecutar el script principal para crear todas las tablas y relaciones.
    ```
    psql -U TU_USUARIO_POSTGRES -d SGAC-Aoxlab-Bd -f database/scripts/01_initial_schema.sql
    ```
    Reemplaza `TU_USUARIO_POSTGRES` con tu nombre de usuario de PostgreSQL.

## Estructura del Repositorio

```
/
|-- database/     # Scripts SQL y migraciones
|-- docs/         # Documentación del proyecto
|-- .gitignore    # Archivos a ignorar por Git
`-- README.md     # Este archivo
```
```
¡Listo! Si ahora visitas la página de tu repositorio en GitHub, verás toda la estructura de carpetas, el `README.md` renderizado y los archivos de documentación listos para ser consultados. Esta organización te permitirá escalar tu proyecto de manera limpia y profesional.
