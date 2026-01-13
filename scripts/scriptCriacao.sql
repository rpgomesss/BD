-- MySQL Workbench Forward Engineering

SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0;
SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0;
SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION';

-- -----------------------------------------------------
-- Schema BelaVoyage
-- -----------------------------------------------------
CREATE DATABASE IF NOT EXISTS BelaVoyage
 CHARACTER SET utf8mb4
 COLLATE utf8mb4_unicode_ci;
USE BelaVoyage;

-- -----------------------------------------------------
-- Table Utilizador
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS Utilizador (
  Id INT NOT NULL,
  Nome VARCHAR(45) NOT NULL,
  Email VARCHAR(45) NOT NULL,
  Contacto INT NOT NULL,
  Funcao VARCHAR(45) NOT NULL,
  Localidade VARCHAR(45) NOT NULL,
  Rua VARCHAR(45) NOT NULL,
  Codigo_Postal VARCHAR(45) NOT NULL,
  
  PRIMARY KEY (Id)
  
) ENGINE = InnoDB;

-- -----------------------------------------------------
-- Table Medalha
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS Medalha (
  Id INT NOT NULL,
  Nome VARCHAR(45) NOT NULL,
  Descricao VARCHAR(45) NOT NULL,
  
  PRIMARY KEY (Id)
  
) ENGINE = InnoDB;

-- -----------------------------------------------------
-- Table Ganha
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS Ganha (
  Utilizador_Id INT NOT NULL,
  Medalha_Id INT NOT NULL,
  Codigo_Promocional VARCHAR(45) NOT NULL,
  
  PRIMARY KEY (Utilizador_Id, Medalha_Id),
  FOREIGN KEY (Utilizador_Id)
    REFERENCES Utilizador (Id),
  FOREIGN KEY (Medalha_Id)
    REFERENCES Medalha (Id)
    
) ENGINE = InnoDB;

-- -----------------------------------------------------
-- Table Colecao
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS Colecao (
  Id INT NOT NULL,
  Titulo VARCHAR(45) NOT NULL,
  Data DATETIME NOT NULL,
  Utilizador_Id INT NOT NULL,
  
  PRIMARY KEY (Id),
  FOREIGN KEY (Utilizador_Id)
    REFERENCES Utilizador (Id)
    
) ENGINE = InnoDB;

-- -----------------------------------------------------
-- Table Viagem
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS Viagem (
  Id INT NOT NULL,
  DataInicial DATETIME NOT NULL,
  DataFinal DATETIME NOT NULL,
  Titulo VARCHAR(45) NOT NULL,
  Pais VARCHAR(45) NOT NULL,
  Descricao VARCHAR(45),
  Utilizador_Id INT NOT NULL,
  
  PRIMARY KEY (Id),
  FOREIGN KEY (Utilizador_Id)
    REFERENCES Utilizador (Id)
    
) ENGINE = InnoDB;

-- -----------------------------------------------------
-- Table Possui
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS Possui (
  Colecao_Id INT NOT NULL,
  Viagem_Id INT NOT NULL,
  PRIMARY KEY (Colecao_Id, Viagem_Id),
  FOREIGN KEY (Colecao_Id)
    REFERENCES Colecao (Id),
  FOREIGN KEY (Viagem_Id)
    REFERENCES Viagem (Id)
)
ENGINE = InnoDB;

-- -----------------------------------------------------
-- Table Publicacao
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS Publicacao (
  Id INT NOT NULL,
  Data DATETIME NOT NULL,
  Descricao VARCHAR(45),
  Cidade VARCHAR(45) NOT NULL,
  Localidade VARCHAR(45) NOT NULL,
  Utilizador_Id INT NOT NULL,
  Viagem_Id INT NOT NULL,
  
  PRIMARY KEY (Id),
  FOREIGN KEY (Utilizador_Id)
    REFERENCES Utilizador (Id),
  FOREIGN KEY (Viagem_Id)
    REFERENCES Viagem (Id)
    
) ENGINE = InnoDB;

-- -----------------------------------------------------
-- Table Reage
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS Reage (
  Utilizador_Id INT NOT NULL,
  Publicacao_Id INT NOT NULL,
  Avaliacao INT NOT NULL,
  Comentario VARCHAR(45),
  
  PRIMARY KEY (Utilizador_Id, Publicacao_Id),
  FOREIGN KEY (Utilizador_Id)
    REFERENCES Utilizador (Id),
  FOREIGN KEY (Publicacao_Id)
    REFERENCES Publicacao (Id)
    
) ENGINE = InnoDB;

-- -----------------------------------------------------
-- Table Fotografia
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS Fotografia (
  Id INT NOT NULL,
  Publicacao_Id INT NOT NULL,
  Fotografia VARCHAR(45) NOT NULL,
  
  PRIMARY KEY (Id, Publicacao_Id),
  FOREIGN KEY (Publicacao_Id)
    REFERENCES Publicacao (Id)
    
) ENGINE = InnoDB;

-- -----------------------------------------------------
-- Table Segue
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS Segue (
  Utilizador_Id INT NOT NULL,
  Seguidor_Id INT NOT NULL,
  
  PRIMARY KEY (Utilizador_Id, Seguidor_Id),
  FOREIGN KEY (Utilizador_Id)
    REFERENCES Utilizador (Id),
  FOREIGN KEY (Seguidor_Id)
    REFERENCES Utilizador (Id)
    
) ENGINE = InnoDB;


SET SQL_MODE=@OLD_SQL_MODE;
SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS;
SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS;
