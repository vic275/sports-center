
DROP DATABASE IF EXISTS sports_center;
CREATE DATABASE sports_center CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE sports_center;


CREATE TABLE usuario (
  id_usuario    INT UNSIGNED NOT NULL AUTO_INCREMENT,
  nombre        VARCHAR(100) NOT NULL,
  email         VARCHAR(150) NOT NULL,
  password_hash VARCHAR(255) NOT NULL,            -- hash, nunca texto plano (RNF02)
  rol           ENUM('jugador','admin') NOT NULL DEFAULT 'jugador',
  fecha_alta    TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (id_usuario),
  UNIQUE KEY uq_usuario_email (email)
) ENGINE=InnoDB;


CREATE TABLE equipo (
  id_equipo INT UNSIGNED NOT NULL AUTO_INCREMENT,
  nombre    VARCHAR(100) NOT NULL,
  deporte   VARCHAR(50)  NOT NULL,
  categoria VARCHAR(50)  NOT NULL,
  activo    TINYINT(1)   NOT NULL DEFAULT 1,
  PRIMARY KEY (id_equipo)
) ENGINE=InnoDB;


CREATE TABLE jugador (
  id_jugador INT UNSIGNED NOT NULL AUTO_INCREMENT,
  id_equipo  INT UNSIGNED NOT NULL,
  id_usuario INT UNSIGNED NULL,
  nombre     VARCHAR(100) NOT NULL,
  dorsal     TINYINT UNSIGNED NULL,
  posicion   VARCHAR(50)  NULL,
  contacto   VARCHAR(150) NULL,
  PRIMARY KEY (id_jugador),
  UNIQUE KEY uq_jugador_usuario (id_usuario),
  UNIQUE KEY uq_jugador_dorsal (id_equipo, dorsal),
  CONSTRAINT fk_jugador_equipo  FOREIGN KEY (id_equipo)
    REFERENCES equipo (id_equipo)   ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT fk_jugador_usuario FOREIGN KEY (id_usuario)
    REFERENCES usuario (id_usuario) ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE=InnoDB;


CREATE TABLE partido (
  id_partido INT UNSIGNED NOT NULL AUTO_INCREMENT,
  id_equipo  INT UNSIGNED NOT NULL,
  fecha_hora DATETIME     NOT NULL,
  lugar      VARCHAR(150) NOT NULL,
  rival      VARCHAR(100) NOT NULL,
  es_local   TINYINT(1)   NOT NULL DEFAULT 1,
  estado     ENUM('pendiente','jugado') NOT NULL DEFAULT 'pendiente',
  PRIMARY KEY (id_partido),
  KEY idx_partido_equipo_fecha (id_equipo, fecha_hora),
  CONSTRAINT fk_partido_equipo FOREIGN KEY (id_equipo)
    REFERENCES equipo (id_equipo) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB;


CREATE TABLE entrenamiento (
  id_entrenamiento INT UNSIGNED NOT NULL AUTO_INCREMENT,
  id_equipo        INT UNSIGNED NOT NULL,
  fecha_hora       DATETIME     NOT NULL,
  lugar            VARCHAR(150) NOT NULL,
  observaciones    TEXT NULL,
  PRIMARY KEY (id_entrenamiento),
  KEY idx_entrenamiento_equipo_fecha (id_equipo, fecha_hora),
  CONSTRAINT fk_entrenamiento_equipo FOREIGN KEY (id_equipo)
    REFERENCES equipo (id_equipo) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB;


CREATE TABLE resultado (
  id_partido    INT UNSIGNED NOT NULL,
  puntos_equipo SMALLINT UNSIGNED NOT NULL,
  puntos_rival  SMALLINT UNSIGNED NOT NULL,
  PRIMARY KEY (id_partido),
  CONSTRAINT fk_resultado_partido FOREIGN KEY (id_partido)
    REFERENCES partido (id_partido) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB;



INSERT INTO usuario (nombre, email, password_hash, rol) VALUES
('Administrador', 'admin@sportscenter.local', '$2y$10$1HQ4ZEO9qv0kiE85IXt7gOej3i73UK2fDvj0Vwy99HdrBlWNvCK4y', 'admin'),
('Carlos Ruiz',   'carlos@sportscenter.local', '$2y$10$H1qrZAGij0csIefdMXftx.jBFuQQcpGZg8LUmHuepmXTEU1hJ31qe', 'jugador'),
('Lucía Martín',  'lucia@sportscenter.local',  '$2y$10$H1qrZAGij0csIefdMXftx.jBFuQQcpGZg8LUmHuepmXTEU1hJ31qe', 'jugador');

INSERT INTO equipo (nombre, deporte, categoria, activo) VALUES
('Torrevigía FC',  'Fútbol',     'Juvenil', 1),
('Tigres Sala',    'Fútbol sala','Senior',  1);

INSERT INTO jugador (id_equipo, id_usuario, nombre, dorsal, posicion, contacto) VALUES
(1, 2,    'Carlos Ruiz',   9,  'Delantero', 'carlos@sportscenter.local'),
(1, 3,    'Lucía Martín',  7,  'Centrocampista', 'lucia@sportscenter.local'),
(1, NULL, 'Pablo Gómez',   1,  'Portero', '600111222'),
(1, NULL, 'Marta Díaz',    4,  'Defensa', '600333444'),
(2, NULL, 'Iván Soler',    10, 'Pívot', '600555666');

INSERT INTO partido (id_equipo, fecha_hora, lugar, rival, es_local, estado) VALUES
(1, '2027-01-10 11:00:00', 'Campo municipal', 'CD Vega',     1, 'jugado'),
(1, '2027-01-24 12:30:00', 'Campo del rival', 'UD Norte',    0, 'jugado'),
(1, '2027-02-07 11:00:00', 'Campo municipal', 'Atlético Sur',1, 'pendiente'),
(2, '2027-02-13 19:00:00', 'Pabellón',        'Sala Centro', 1, 'pendiente');

INSERT INTO resultado (id_partido, puntos_equipo, puntos_rival) VALUES
(1, 3, 1),
(2, 0, 2);

INSERT INTO entrenamiento (id_equipo, fecha_hora, lugar, observaciones) VALUES
(1, '2027-01-12 18:00:00', 'Campo municipal', 'Trabajo físico y balón parado'),
(1, '2027-01-14 18:00:00', 'Campo municipal', NULL),
(2, '2027-01-13 20:00:00', 'Pabellón',        'Táctica de ataque');