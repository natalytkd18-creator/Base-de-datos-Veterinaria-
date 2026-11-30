CREATE DATABASE if NOT EXISTS veterinaria;
USE veterinaria;


CREATE TABLE propietarios (
    id_propietario INT AUTO_INCREMENT PRIMARY KEY,
    nombre         VARCHAR(100) NOT NULL,
    telefono       VARCHAR(20)  NOT NULL,
    email          VARCHAR(100) UNIQUE
);

CREATE TABLE mascotas (
    id_mascota     INT AUTO_INCREMENT PRIMARY KEY,
    nombre         VARCHAR(50)  NOT NULL,
    especie        VARCHAR(30)  NOT NULL,
    raza           VARCHAR(50),
    edad           TINYINT UNSIGNED,
    id_propietario INT NOT NULL,
    CONSTRAINT fk_mascota_propietario
        FOREIGN KEY (id_propietario) REFERENCES propietarios(id_propietario)
        ON UPDATE CASCADE ON DELETE RESTRICT
);

CREATE TABLE consultas (
    id_consulta INT AUTO_INCREMENT PRIMARY KEY,
    fecha       DATE          NOT NULL,
    motivo      VARCHAR(150)  NOT NULL,
    costo       DECIMAL(10,2) NOT NULL CHECK (costo >= 0),
    id_mascota  INT NOT NULL,
    CONSTRAINT fk_consulta_mascota
        FOREIGN KEY (id_mascota) REFERENCES mascotas(id_mascota)
        ON UPDATE CASCADE ON DELETE CASCADE
);