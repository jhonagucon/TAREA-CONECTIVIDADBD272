-- ============================================================================
-- BASE DE DATOS GOTY 2015 - 2016 (MySQL / XAMPP)
-- Estudiante: Jonathan Gerson Gutierrez Condori (jhonagucon) | RU: 1794689
-- Materia: INF-272 Taller de Base de Datos
-- Base de Datos: bdjuegos
-- ============================================================================

CREATE DATABASE IF NOT EXISTS `bdjuegos` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE `bdjuegos`;

-- BLOQUE 1: ESTRUCTURA DE TABLAS (DDL)
START TRANSACTION;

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
  `clasificacion_esrb` VARCHAR(10) DEFAULT 'M',
  `precio_lanzamiento` DECIMAL(5,2) DEFAULT 59.99,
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

-- BLOQUE 2: CARGA MASIVA DE DATOS
START TRANSACTION;

INSERT INTO `categorias` (`id_categoria`, `nombre_categoria`, `descripcion`) VALUES
(1, 'Game of the Year', 'Premio al mejor videojuego del año'),
(2, 'Best Game Direction', 'Premio a la mejor dirección y visión creativa'),
(3, 'Best Narrative', 'Mejor historia y desarrollo de guión'),
(4, 'Best Art Direction', 'Mejor diseño visual y estilo artístico'),
(5, 'Best Score/Music', 'Mejor banda sonora y composición musical'),
(6, 'Best Performance', 'Mejor actuación de voz o captura de movimiento'),
(7, 'Best Action Game', 'Mejor juego centrado en combate y acción'),
(8, 'Best Action/Adventure', 'Mejor combinación de acción y exploración'),
(9, 'Best Role Playing Game', 'Mejor RPG con progresión profunda de personaje'),
(10, 'Best Fighting Game', 'Mejor juego de lucha versus'),
(11, 'Best Family Game', 'Mejor título enfocado a todo público y familia'),
(12, 'Best Sports/Racing', 'Mejor título de deportes o conducción'),
(13, 'Best Multiplayer', 'Mejor experiencia de juego en línea/cooperativo'),
(14, 'Best Independent Game', 'Mejor juego creado por un estudio independiente'),
(15, 'Best Mobile/Handheld', 'Mejor juego para plataformas móviles o portátiles');

INSERT INTO `juegos` (`id_juego`, `titulo`, `anio`, `genero`, `plataforma`, `desarrollador`, `puntuacion_metacritic`, `clasificacion_esrb`, `precio_lanzamiento`) VALUES
(1, 'The Witcher 3: Wild Hunt', 2015, 'RPG', 'PC, PS4, Xbox One', 'CD Projekt Red', 93.0, 'M', 59.99),
(2, 'Overwatch', 2016, 'Shooter', 'PC, PS4, Xbox One', 'Blizzard Entertainment', 91.0, 'T', 59.99),
(3, 'Bloodborne', 2015, 'Action/RPG', 'PS4', 'FromSoftware', 92.0, 'M', 59.99),
(4, 'Uncharted 4: A Thief End', 2016, 'Action/Adventure', 'PS4', 'Naughty Dog', 93.0, 'T', 59.99),
(5, 'Metal Gear Solid V: Phantom Pain', 2015, 'Action/Adventure', 'PC, PS4, Xbox One', 'Kojima Productions', 93.0, 'M', 59.99),
(6, 'DOOM', 2016, 'Shooter', 'PC, PS4, Xbox One', 'id Software', 85.0, 'M', 59.99),
(7, 'Fallout 4', 2015, 'RPG', 'PC, PS4, Xbox One', 'Bethesda Game Studios', 87.0, 'M', 59.99),
(8, 'Inside', 2016, 'Indie/Puzzle', 'PC, Xbox One, PS4', 'Playdead', 93.0, 'T', 19.99),
(9, 'Rocket League', 2015, 'Sports', 'PC, PS4, Xbox One', 'Psyonix', 85.0, 'E', 19.99),
(10, 'Titanfall 2', 2016, 'Shooter', 'PC, PS4, Xbox One', 'Respawn Entertainment', 89.0, 'M', 59.99),
(11, 'Ori and the Blind Forest', 2015, 'Indie/Platformer', 'PC, Xbox One', 'Moon Studios', 88.0, 'E', 19.99),
(12, 'Dishonored 2', 2016, 'Action/Stealth', 'PC, PS4, Xbox One', 'Arkane Studios', 88.0, 'M', 59.99),
(13, 'Super Mario Maker', 2015, 'Platformer', 'Wii U', 'Nintendo', 88.0, 'E', 59.99),
(14, 'Pokemon GO', 2016, 'Mobile/AR', 'iOS, Android', 'Niantic', 68.0, 'E', 0.00),
(15, 'Her Story', 2015, 'Indie/Mystery', 'PC, iOS', 'Sam Barlow', 86.0, 'T', 5.99),
(16, 'Dark Souls III', 2016, 'Action/RPG', 'PC, PS4, Xbox One', 'FromSoftware', 89.0, 'M', 59.99),
(17, 'Splatoon', 2015, 'Shooter', 'Wii U', 'Nintendo', 81.0, 'E', 59.99),
(18, 'Street Fighter V', 2016, 'Fighting', 'PC, PS4', 'Capcom', 77.0, 'T', 59.99),
(19, 'Lara Croft GO', 2015, 'Puzzle', 'iOS, Android, PC', 'Square Enix Montreal', 83.0, 'E', 4.99),
(20, 'Forza Horizon 3', 2016, 'Sports/Racing', 'PC, Xbox One', 'Playground Games', 91.0, 'E', 59.99),
(21, 'Undertale', 2015, 'Indie/RPG', 'PC', 'Toby Fox', 92.0, 'E', 9.99),
(22, 'Civilization VI', 2016, 'Strategy', 'PC', 'Firaxis Games', 88.0, 'E', 59.99),
(23, 'Life is Strange', 2015, 'Adventure', 'PC, PS4, Xbox One', 'Dontnod Entertainment', 85.0, 'M', 19.99),
(24, 'Firewatch', 2016, 'Indie/Adventure', 'PC, PS4, Xbox One', 'Campo Santo', 81.0, 'M', 19.99),
(25, 'Mortal Kombat X', 2015, 'Fighting', 'PC, PS4, Xbox One', 'NetherRealm Studios', 83.0, 'M', 59.99);

INSERT INTO `premios_juegos` (`id_premio`, `id_juego`, `id_categoria`, `anio_premio`, `es_ganador_goty`) VALUES
(1, 1, 1, 2015, 1), (2, 1, 9, 2015, 1), (3, 1, 2, 2015, 1),
(4, 2, 1, 2016, 1), (5, 2, 13, 2016, 1), (6, 2, 2, 2016, 1),
(7, 3, 1, 2015, 0), (8, 3, 4, 2015, 0), (9, 4, 1, 2016, 0),
(10, 4, 3, 2016, 1), (11, 4, 6, 2016, 1), (12, 5, 1, 2015, 0),
(13, 5, 8, 2015, 1), (14, 6, 1, 2016, 0), (15, 6, 7, 2016, 1),
(16, 6, 5, 2016, 1), (17, 7, 1, 2015, 0), (18, 7, 9, 2015, 0),
(19, 8, 1, 2016, 0), (20, 8, 4, 2016, 1), (21, 8, 14, 2016, 1),
(22, 9, 12, 2015, 1), (23, 9, 14, 2015, 1), (24, 10, 7, 2016, 0),
(25, 11, 4, 2015, 1), (26, 11, 5, 2015, 0), (27, 12, 8, 2016, 1),
(28, 13, 11, 2015, 1), (29, 14, 15, 2016, 1), (30, 14, 11, 2016, 1),
(31, 15, 14, 2015, 0), (32, 15, 3, 2015, 1), (33, 16, 9, 2016, 0),
(34, 17, 13, 2015, 1), (35, 17, 7, 2015, 1), (36, 18, 10, 2016, 1),
(37, 19, 15, 2015, 1), (38, 20, 12, 2016, 1), (39, 21, 9, 2015, 0),
(40, 22, 8, 2016, 0);

COMMIT;

-- BLOQUE 3: FUNCIÓN ALMACENADA
DROP FUNCTION IF EXISTS `fn_estado_goty_juego`;
DELIMITER //
CREATE FUNCTION `fn_estado_goty_juego`(p_id_juego INT) 
RETURNS VARCHAR(50)
DETERMINISTIC READS SQL DATA
BEGIN
    DECLARE v_es_ganador INT DEFAULT 0;
    DECLARE v_resultado VARCHAR(50);
    
    SELECT COUNT(*) INTO v_es_ganador 
    FROM `premios_juegos` 
    WHERE `id_juego` = p_id_juego AND `es_ganador_goty` = 1 AND `id_categoria` = 1;
    
    IF v_es_ganador > 0 THEN
        SET v_resultado = '¡GANADOR GOTY PRINCIPAL!';
    ELSE
        SELECT COUNT(*) INTO v_es_ganador FROM `premios_juegos` WHERE `id_juego` = p_id_juego;
        IF v_es_ganador > 0 THEN
            SET v_resultado = 'Ganador / Nominado Categorías';
        ELSE
            SET v_resultado = 'Sin Premios Registrados';
        END IF;
    END IF;
    RETURN v_resultado;
END //
DELIMITER ;

-- BLOQUE 4: TRIGGER DE AUDITORÍA
DROP TRIGGER IF EXISTS `trg_auditoria_nuevo_juego`;
DELIMITER //
CREATE TRIGGER `trg_auditoria_nuevo_juego`
AFTER INSERT ON `juegos`
FOR EACH ROW
BEGIN
    INSERT INTO `auditoria_juegos` (`id_juego`, `accion`, `detalle`)
    VALUES (NEW.id_juego, 'INSERT', CONCAT('Nuevo juego registrado: ', NEW.titulo, ' (', NEW.anio, ')'));
END //
DELIMITER ;

-- BLOQUE 5: PROCEDIMIENTO ALMACENADO CON CURSOR
DROP PROCEDURE IF EXISTS `sp_recalcular_estadisticas_genero`;
DELIMITER //
CREATE PROCEDURE `sp_recalcular_estadisticas_genero`()
BEGIN
    DECLARE v_fin INT DEFAULT 0;
    DECLARE v_genero VARCHAR(50);
    DECLARE v_total INT;
    DECLARE v_promedio DECIMAL(4,2);
    DECLARE v_premios INT;
    
    DECLARE cur_generos CURSOR FOR SELECT DISTINCT `genero` FROM `juegos`;
    DECLARE CONTINUE HANDLER FOR NOT FOUND SET v_fin = 1;
    
    TRUNCATE TABLE `estadisticas_genero`;
    OPEN cur_generos;
    
    bucle_genero: LOOP
        FETCH cur_generos INTO v_genero;
        IF v_fin = 1 THEN LEAVE bucle_genero; END IF;
        
        SELECT COUNT(*), AVG(`puntuacion_metacritic`) INTO v_total, v_promedio
        FROM `juegos` WHERE `genero` = v_genero;
        
        SELECT COUNT(p.`id_premio`) INTO v_premios
        FROM `premios_juegos` p JOIN `juegos` j ON p.`id_juego` = j.`id_juego`
        WHERE j.`genero` = v_genero;
        
        INSERT INTO `estadisticas_genero` (`genero`, `total_juegos`, `promedio_puntuacion`, `total_premios_ganados`)
        VALUES (v_genero, v_total, IFNULL(v_promedio, 0.00), IFNULL(v_premios, 0));
    END LOOP bucle_genero;
    
    CLOSE cur_generos;
END //
DELIMITER ;

CALL `sp_recalcular_estadisticas_genero`();
