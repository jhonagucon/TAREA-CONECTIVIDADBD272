-- ============================================================================
-- BASE DE DATOS TIENDA DEPORTIVA (MySQL / XAMPP)
-- Estudiante: Jonathan Gerson Gutierrez Condori (jhonagucon) | RU: 1794689
-- Materia: INF-272 Taller de Base de Datos
-- Base de Datos: bddeportes
-- ============================================================================

CREATE DATABASE IF NOT EXISTS `bddeportes` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE `bddeportes`;

-- BLOQUE 1: ESTRUCTURA DE TABLAS (DDL)
START TRANSACTION;

DROP TABLE IF EXISTS `premios_juegos`;
DROP TABLE IF EXISTS `auditoria_juegos`;
DROP TABLE IF EXISTS `estadisticas_genero`;
DROP TABLE IF EXISTS `juegos`;
DROP TABLE IF EXISTS `categorias`;

CREATE TABLE IF NOT EXISTS `categorias` (
  `id_categoria` INT AUTO_INCREMENT PRIMARY KEY,
  `nombre_categoria` VARCHAR(100) NOT NULL,
  `descripcion` TEXT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS `juegos` (
  `id_juego` INT AUTO_INCREMENT PRIMARY KEY,
  `titulo` VARCHAR(150) NOT NULL,
  `anio` INT NOT NULL,
  `genero` VARCHAR(50) NOT NULL,
  `plataforma` VARCHAR(100) NOT NULL,
  `desarrollador` VARCHAR(100) NOT NULL,
  `puntuacion_metacritic` DECIMAL(3,1) NOT NULL,
  `clasificacion_esrb` VARCHAR(10) DEFAULT 'Pro',
  `precio_lanzamiento` DECIMAL(6,2) DEFAULT 99.99,
  `fecha_creacion` DATETIME DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS `premios_juegos` (
  `id_premio` INT AUTO_INCREMENT PRIMARY KEY,
  `id_juego` INT NOT NULL,
  `id_categoria` INT NOT NULL,
  `anio_premio` INT NOT NULL,
  `es_ganador_goty` TINYINT(1) DEFAULT 0,
  FOREIGN KEY (`id_juego`) REFERENCES `juegos`(`id_juego`) ON DELETE CASCADE,
  FOREIGN KEY (`id_categoria`) REFERENCES `categorias`(`id_categoria`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS `auditoria_juegos` (
  `id_auditoria` INT AUTO_INCREMENT PRIMARY KEY,
  `id_juego` INT,
  `accion` VARCHAR(50),
  `detalle` VARCHAR(255),
  `fecha_registro` DATETIME DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS `estadisticas_genero` (
  `genero` VARCHAR(50) PRIMARY KEY,
  `total_juegos` INT DEFAULT 0,
  `promedio_puntuacion` DECIMAL(4,2) DEFAULT 0.00,
  `total_premios_ganados` INT DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

COMMIT;

-- BLOQUE 2: CARGA MASIVA DE DATOS (DML)
START TRANSACTION;

INSERT INTO `categorias` (`id_categoria`, `nombre_categoria`, `descripcion`) VALUES
(1, 'Calzado Deportivo', 'Zapatillas especializadas para running, fútbol y baloncesto'),
(2, 'Indumentaria Oficial', 'Camisetas y uniformes de equipos profesionales'),
(3, 'Balones Profesionales', 'Balones oficiales homologados por FIFA y FIBA'),
(4, 'Equipamiento de Raqueta', 'Raquetas, palas y accesorios de tenis y pádel'),
(5, 'Fitness & Entrenamiento', 'Pesas, mancuernas, bandas y equipo de gimnasio');

INSERT INTO `juegos` (`id_juego`, `titulo`, `anio`, `genero`, `plataforma`, `desarrollador`, `puntuacion_metacritic`, `clasificacion_esrb`, `precio_lanzamiento`) VALUES
(1, 'Zapatillas Nike Vaporfly 3', 2026, 'Running', 'Talla 40-44', 'Nike Performance', 98.5, 'Pro', 249.99),
(2, 'Balón Adidas UEFA Champions League 2026', 2026, 'Fútbol', 'Tamaño 5', 'Adidas Football', 96.0, 'Oficial', 149.99),
(3, 'Camiseta Argentina Oficial 3 Estrellas', 2025, 'Indumentaria', 'Talla S-XL', 'Adidas Sports', 97.0, 'Oficial', 119.99),
(4, 'Raqueta Wilson Pro Staff 97 v14', 2025, 'Tenis', 'Grip 3', 'Wilson Sports', 95.0, 'Pro', 269.99),
(5, 'Zapatillas Jordan Retro 4 SE', 2026, 'Baloncesto', 'Talla 41-45', 'Jordan Brand', 99.0, 'Edición', 210.00),
(6, 'Balón Molten BG5000 FIBA Official', 2025, 'Baloncesto', 'Tamaño 7', 'Molten', 94.5, 'Oficial', 129.99),
(7, 'Camiseta Real Madrid Edición Especial', 2026, 'Indumentaria', 'Talla M-L', 'Adidas Football', 95.5, 'Oficial', 125.00),
(8, 'Zapatillas Puma Future Ultimate FG', 2025, 'Fútbol', 'Talla 40-43', 'Puma Soccer', 92.0, 'Pro', 189.99),
(9, 'Kit Mancuernas Ajustables 24kg Bowflex', 2026, 'Fitness', 'Par 24kg', 'Bowflex Fitness', 96.5, 'Home Gym', 399.99),
(10, 'Guantes de Boxeo Cleto Reyes 14oz', 2025, 'Boxeo/Combate', 'Cuero 14oz', 'Cleto Reyes', 98.0, 'Pro', 179.99),
(11, 'Bicicleta Trek Madone SL 7', 2026, 'Ciclismo', 'Cuadro 54cm', 'Trek Bicycles', 99.5, 'Elite', 4500.00),
(12, 'Reloj Deportivo Garmin Forerunner 965', 2025, 'Tecnología', 'GPS AMOLED', 'Garmin', 97.5, 'Tech', 599.99),
(13, 'Pala de Pádel Bullpadel Hack 03', 2026, 'Pádel', 'Forma Diamante', 'Bullpadel', 94.0, 'Pro', 280.00),
(14, 'Zapatillas Asics Gel-Nimbus 26', 2025, 'Running', 'Talla 39-44', 'Asics Running', 93.5, 'Pro', 160.00),
(15, 'Camiseta FC Barcelona Edición 2026', 2026, 'Indumentaria', 'Talla S-XL', 'Nike Football', 94.0, 'Oficial', 120.00);

INSERT INTO `premios_juegos` (`id_premio`, `id_juego`, `id_categoria`, `anio_premio`, `es_ganador_goty`) VALUES
(1, 1, 1, 2026, 1),
(2, 2, 3, 2026, 1),
(3, 3, 2, 2025, 1),
(4, 4, 4, 2025, 0),
(5, 5, 1, 2026, 1),
(6, 9, 5, 2026, 0);

COMMIT;

-- BLOQUE 3: FUNCIÓN ALMACENADA
DELIMITER //
DROP FUNCTION IF EXISTS fn_estado_goty_juego //
CREATE FUNCTION fn_estado_goty_juego(p_id_juego INT) 
RETURNS VARCHAR(100)
DETERMINISTIC
READS SQL DATA
BEGIN
    DECLARE v_es_ganador INT DEFAULT 0;
    DECLARE v_total_premios INT DEFAULT 0;
    DECLARE v_resultado VARCHAR(100);

    SELECT COUNT(*) INTO v_es_ganador 
    FROM premios_juegos 
    WHERE id_juego = p_id_juego AND es_ganador_goty = 1;

    SELECT COUNT(*) INTO v_total_premios 
    FROM premios_juegos 
    WHERE id_juego = p_id_juego;

    IF v_es_ganador > 0 THEN
        SET v_resultado = '🔥 PRODUCTO DESTACADO / TOP VENTAS';
    ELSEIF v_total_premios > 0 THEN
        SET v_resultado = '⚡ EN OFERTA ESPECIAL';
    ELSE
        SET v_resultado = '✅ DISPONIBLE EN STOCK';
    END IF;

    RETURN v_resultado;
END //
DELIMITER ;

-- BLOQUE 4: TRIGGER DE AUDITORÍA
DELIMITER //
DROP TRIGGER IF EXISTS trg_auditoria_nuevo_juego //
CREATE TRIGGER trg_auditoria_nuevo_juego
AFTER INSERT ON juegos
FOR EACH ROW
BEGIN
    INSERT INTO auditoria_juegos (id_juego, accion, detalle)
    VALUES (
        NEW.id_juego, 
        'INSERT_PRODUCTO', 
        CONCAT('Nuevo producto registrado: ', NEW.titulo, ' | Precio: $', NEW.precio_lanzamiento)
    );
END //
DELIMITER ;

-- BLOQUE 5: PROCEDIMIENTO ALMACENADO CON CURSOR
DELIMITER //
DROP PROCEDURE IF EXISTS sp_recalcular_estadisticas_genero //
CREATE PROCEDURE sp_recalcular_estadisticas_genero()
BEGIN
    DECLARE v_fin INT DEFAULT 0;
    DECLARE v_genero VARCHAR(50);
    DECLARE v_total INT;
    DECLARE v_promedio DECIMAL(4,2);
    DECLARE v_premios INT;

    DECLARE cur_generos CURSOR FOR 
        SELECT DISTINCT genero FROM juegos;

    DECLARE CONTINUE HANDLER FOR NOT FOUND SET v_fin = 1;

    TRUNCATE TABLE estadisticas_genero;

    OPEN cur_generos;

    read_loop: LOOP
        FETCH cur_generos INTO v_genero;
        IF v_fin = 1 THEN
            LEAVE read_loop;
        END IF;

        SELECT COUNT(*), IFNULL(AVG(puntuacion_metacritic), 0)
        INTO v_total, v_promedio
        FROM juegos
        WHERE genero = v_genero;

        SELECT COUNT(*)
        INTO v_premios
        FROM premios_juegos pj
        JOIN juegos j ON pj.id_juego = j.id_juego
        WHERE j.genero = v_genero AND pj.es_ganador_goty = 1;

        INSERT INTO estadisticas_genero (genero, total_juegos, promedio_puntuacion, total_premios_ganados)
        VALUES (v_genero, v_total, v_promedio, v_premios);

    END LOOP;

    CLOSE cur_generos;
END //
DELIMITER ;

-- Recalcular estadísticas iniciales
CALL sp_recalcular_estadisticas_genero();
