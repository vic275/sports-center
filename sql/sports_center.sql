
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
