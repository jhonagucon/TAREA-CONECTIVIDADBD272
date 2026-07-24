# 🖥️ Sistema de Conectividad a Base de Datos (PHP + MySQL)

**Materia:** INF-272 — Taller de Base de Datos  
**Carrera:** Informática — UMSA  
**Estudiante:** Jonathan Gerson Gutierrez Condori  
**Usuario GitHub:** `@jhonagucon`  
**Registro Universitario (RU):** 1794689  

---

## 📌 Descripción del Proyecto

Aplicación web interactiva desarrollada para demostrar la conectividad entre **PHP** y **MySQL** en un entorno local (XAMPP). El proyecto está compuesto por dos módulos principales:

1. 💻 **Consola SQL Terminal (`index.html`)**: Entorno web interactivo que permite escribir y ejecutar consultas SQL dinámicas (DDL, DML, Funciones, Triggers, Cursores y Transacciones) mostrando los resultados en pantalla en tiempo real sin recargar la página.
2. 🎮 **Catálogo GOTY Vault (`juego.html`)**: Interfaz de presentación que consume datos en vivo desde MySQL mediante peticiones asíncronas `fetch()` en formato JSON.

---

## 📁 Estructura del Proyecto

```
TAREA-CONECTIVIDADBD272/
├── conexionj.php       # Conexión principal a MySQL (Base de datos: bdjuegos)
├── ejecutar.php        # Motor de procesamiento de consultas SQL dinámicas
├── obtener.php         # Endpoint API JSON para el catálogo de juegos
├── index.html          # Interfaz de la Consola SQL Terminal
├── juego.html          # Interfaz del Catálogo GOTY Vault
├── script.sql          # Script SQL completo (DDL + DML + Función + Trigger + Cursor)
└── README.md           # Documentación del proyecto
```

---

## 🗄️ Base de Datos (`bdjuegos`)

El script `script.sql` incluye la creación y estructuración completa de la base de datos:

- **Tablas**: `categorias`, `juegos`, `premios_juegos`, `auditoria_juegos`, `estadisticas_genero`.
- **Función Almacenada**: `fn_estado_goty_juego(id_juego)` — Determina el estado de premiación de cada título.
- **Trigger**: `trg_auditoria_nuevo_juego` — Log automático de auditoría en inserciones.
- **Procedimiento Almacenado con Cursor**: `sp_recalcular_estadisticas_genero()` — Recorre géneros mediante cursor y recalcula estadísticas.

---

## ⚙️ Pasos de Instalación en XAMPP

1. Colocar los archivos en la carpeta `C:\xampp\htdocs\TAREA-CONECTIVIDADBD272\`.
2. Iniciar los servicios de **Apache** y **MySQL** desde el Panel de Control de XAMPP.
3. Ingresar a `http://localhost/phpmyadmin` e importar el archivo `script.sql`.
4. Abrir en el navegador:
   - Consola SQL: `http://localhost/TAREA-CONECTIVIDADBD272/index.html`
   - Catálogo de Juegos: `http://localhost/TAREA-CONECTIVIDADBD272/juego.html`

---

## 🛠️ Tecnologías Utilizadas

- **Backend:** PHP 7+ (`mysqli`)
- **Base de Datos:** MySQL / MariaDB
- **Frontend:** HTML5, CSS3, JavaScript (Fetch API / Async-Await)
- **Servidor:** XAMPP / Apache

---

© 2026 Jonathan Gerson Gutierrez Condori. Todos los derechos reservados.
