# 🏦 Sistema de Banca Online - Sybase ASE 16.0

¡Bienvenido al repositorio del sistema **Banca Online**! Este proyecto contiene la estructura de base de datos completa para un sistema bancario transaccional robusto, optimizado para **SAP Sybase Adaptive Server Enterprise (ASE) 16.0**.

---

## 🚀 Guía de Instalación Paso a Paso

### 1. Instalación del Motor de Base de Datos (Adaptive Server Enterprise)
Para ejecutar este proyecto, necesitas una instancia de Sybase ASE funcionando.

1.  **Descarga**: Obtén el instalador de SAP ASE (Developer Edition es recomendada para pruebas).
2.  **Instalación**: 
    - Ejecuta el instalador y sigue el asistente.
    - Elige una ruta de instalación (ej: `C:\SAP\ASE-16_0`).
    - Configura el nombre del servidor (ej: `SYBASE_SRV`).
    - Define el puerto (predeterminado: `5000`).
3.  **Configuración de Memoria**: Asegúrate de que el servidor tenga suficientes recursos asignados para la creación de bases de datos de al menos 7MB (Default en el script).

### 2. Instalación del Manejador (Manager/GUI)
Recomendamos usar cualquiera de los siguientes:
-   **Interactive SQL (dbisql)**: Incluido en la instalación base de Sybase.
-   **SAP ASE Cockpit**: Para gestión web moderna.
-   **DBeaver**: Una alternativa universal (requiere el driver JDBC de Sybase `jconn4.jar`).

---

## 🛠️ Ejecución del Proyecto

Sigue estos pasos para crear todo el entorno (Tablas, Datos, Permisos):

1.  **Abrir el Manejador**: Conéctate a tu servidor con el usuario `sa`.
2.  **Cargar el Script**: Abre el archivo `setup_full.sql`.
3.  **Ejecutar**: Pulsa F5 o el botón de ejecutar. 
    - *Nota*: El script cambiará automáticamente entre `master` y `BANCAONLINE` según sea necesario.

---

## 🔒 Estructura de Seguridad

El sistema implementa tres niveles de acceso basados en grupos:

| Grupo | Usuario | Descripción |
| :--- | :--- | :--- |
| **ADMIN1** | `ansony` | Operaciones transaccionales y de gestión de clientes. |
| **ADMIN2** | `andres`, `michell` | Superusuarios con control total de transacciones y esquemas. |
| **ADMIN3** | `joel` | Consultas básicas y validación de usuarios. |

---

## 📊 Diagrama del Sistema

Puedes encontrar los diagramas visuales en la carpeta raíz:
- 🖼️ `Bancon Online Diseño Fisico.png`
- 🖼️ `Diagrama del sistema.png`
- 🖼️ `PERMISOS-GRUPOS.png`

---

## 📦 Contenido del Repositorio

- `setup_full.sql`: **¡Script Único!** Contiene todo lo necesario para empezar de cero.
- `01 - 09`: Scripts segmentados (legacy) por si prefieres ejecutar por partes.
- `3.1 & 3.2`: Gestión granular de usuarios y limpieza de permisos.

---
> [!IMPORTANT]
> **Versión de Sybase**: Este script ha sido diseñado y probado para **Sybase ASE 16.0**. El uso de versiones anteriores puede requerir ajustes en los tipos de datos (como `DATE` o `IDENTITY`).

---
Desarrollado con ❤️ para entornos de alto rendimiento.
