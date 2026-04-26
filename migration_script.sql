-- ----------------------------------------------------------------------------
-- MySQL Workbench Migration
-- Migrated Schemata: tecnostar_2
-- Source Schemata: tecnostar_db
-- Created: Sun Apr 26 08:05:47 2026
-- Workbench Version: 8.0.46
-- ----------------------------------------------------------------------------

SET FOREIGN_KEY_CHECKS = 0;

-- ----------------------------------------------------------------------------
-- Schema tecnostar_2
-- ----------------------------------------------------------------------------
DROP SCHEMA IF EXISTS `tecnostar_2` ;
CREATE SCHEMA IF NOT EXISTS `tecnostar_2` ;

-- ----------------------------------------------------------------------------
-- Table tecnostar_2.clientes
-- ----------------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS `tecnostar_2`.`clientes` (
  `id_cliente` INT NOT NULL AUTO_INCREMENT,
  `nombre` VARCHAR(100) NULL DEFAULT NULL,
  `email` VARCHAR(100) NULL DEFAULT NULL,
  `departamento` VARCHAR(50) NULL DEFAULT NULL,
  PRIMARY KEY (`id_cliente`))
ENGINE = InnoDB
AUTO_INCREMENT = 201
DEFAULT CHARACTER SET = utf8mb4
COLLATE = utf8mb4_0900_ai_ci;

-- ----------------------------------------------------------------------------
-- Table tecnostar_2.pedidos
-- ----------------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS `tecnostar_2`.`pedidos` (
  `id_pedido` INT NOT NULL AUTO_INCREMENT,
  `id_cliente` INT NULL DEFAULT NULL,
  `id_producto` INT NULL DEFAULT NULL,
  `cantidad` INT NULL DEFAULT NULL,
  `fecha_pedido` DATE NULL DEFAULT NULL,
  PRIMARY KEY (`id_pedido`),
  INDEX `id_cliente` (`id_cliente` ASC) VISIBLE,
  INDEX `id_producto` (`id_producto` ASC) VISIBLE,
  CONSTRAINT `pedidos_ibfk_1`
    FOREIGN KEY (`id_cliente`)
    REFERENCES `tecnostar_2`.`clientes` (`id_cliente`),
  CONSTRAINT `pedidos_ibfk_2`
    FOREIGN KEY (`id_producto`)
    REFERENCES `tecnostar_2`.`productos` (`id_producto`))
ENGINE = InnoDB
AUTO_INCREMENT = 201
DEFAULT CHARACTER SET = utf8mb4
COLLATE = utf8mb4_0900_ai_ci;

-- ----------------------------------------------------------------------------
-- Table tecnostar_2.productos
-- ----------------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS `tecnostar_2`.`productos` (
  `id_producto` INT NOT NULL AUTO_INCREMENT,
  `nombre` VARCHAR(100) NULL DEFAULT NULL,
  `categoria` VARCHAR(50) NULL DEFAULT NULL,
  `precio` DECIMAL(10,2) NULL DEFAULT NULL,
  `stock` INT NULL DEFAULT NULL,
  PRIMARY KEY (`id_producto`))
ENGINE = InnoDB
AUTO_INCREMENT = 201
DEFAULT CHARACTER SET = utf8mb4
COLLATE = utf8mb4_0900_ai_ci;
SET FOREIGN_KEY_CHECKS = 1;
