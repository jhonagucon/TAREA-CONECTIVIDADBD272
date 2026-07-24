# ⚽ Sistema de Conectividad a Base de Datos - Tienda Deportiva (PHP + MySQL)

**Materia:** INF-272 — Taller de Base de Datos  
**Carrera:** Informática — UMSA  
**Estudiante:** Jonathan Gerson Gutierrez Condori  
**Usuario GitHub:** `@jhonagucon`  
**Registro Universitario (RU):** 1794689  

---

## 📌 Descripción del Proyecto

Aplicación web interactiva desarrollada para la gestión de inventario y catálogo de una **Tienda Deportiva (Sport Vault)** con conectividad entre **PHP** y **MySQL** (`bddeportes`):

1. 💻 **Consola SQL Terminal (`index.html`)**: Entorno web interactivo que permite escribir y ejecutar consultas SQL dinámicas (DDL, DML, Funciones, Triggers, Cursores y Transacciones) sobre la base de datos deportiva.
2. ⚽ **Catálogo Deportivo (`tienda.html`)**: Interfaz de productos deportivos que consume datos en vivo desde MySQL (`bddeportes`) mediante peticiones asíncronas `fetch()` en formato JSON.

---

## 📁 Estructura del Proyecto

```
TAREA-CONECTIVIDADBD272/
├── conexionj.php       # Conexión principal a MySQL (Base de datos: bddeportes)
├── ejecutar.php        # Motor de procesamiento de consultas SQL dinámicas
├── obtener.php         # Endpoint API JSON para el catálogo de productos deportivos
├── index.html          # Interfaz de la Consola SQL Terminal
├── tienda.html         # Interfaz del Catálogo Deportivo (Sport Vault)
├── scripttienda.sql    # Script SQL completo (DDL + DML + Función + Trigger + Cursor)
└── README.md           # Documentación del proyecto
```

---

## 🗄️ Base de Datos (`bddeportes`)

El script `scripttienda.sql` incluye la creación y estructuración completa de la base de datos de la tienda deportiva:

- **Tablas**: `categorias` (Calzado, Indumentaria, Balones, etc.), `juegos` (Productos), `premios_juegos` (Destacados/Promociones), `auditoria_juegos`, `estadisticas_genero`.
- **Función Almacenada**: `fn_estado_goty_juego(id_juego)` — Determina el estado de stock y destacado del producto deportivo.
- **Trigger**: `trg_auditoria_nuevo_juego` — Registro automático de auditoría al agregar nuevos productos deportivos.
- **Procedimiento Almacenado con Cursor**: `sp_recalcular_estadisticas_genero()` — Recorre las disciplinas mediante cursor y recalcula promedios y productos destacados.

---

## ⚙️ Pasos de Instalación en XAMPP

1. Colocar los archivos en la carpeta `C:\xampp\htdocs\TAREA-CONECTIVIDADBD272\`.
2. Iniciar los servicios de **Apache** y **MySQL** desde el Panel de Control de XAMPP.
3. Ingresar a `http://localhost/phpmyadmin` e importar el archivo `scripttienda.sql` (creará la base de datos `bddeportes`).
4. Abrir en el navegador:
   - Consola SQL: `http://localhost/TAREA-CONECTIVIDADBD272/index.html`
   - Catálogo Deportivo: `http://localhost/TAREA-CONECTIVIDADBD272/tienda.html`

---

## 🛠️ Tecnologías Utilizadas

- **Backend:** PHP 7+ (`mysqli`)
- **Base de Datos:** MySQL / MariaDB
- **Frontend:** HTML5, CSS3 (Sport Emerald Theme), JavaScript (Fetch API / Async-Await)
- **Servidor:** XAMPP / Apache

---

© 2026 Jonathan Gerson Gutierrez Condori. Todos los derechos reservados.
