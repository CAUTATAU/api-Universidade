-- ============================================================
-- Script de criação do banco de dados - TCC Universidade
-- Execute no MySQL antes de rodar a API:
--   mysql -u root -p < database/init.sql
-- Em seguida execute: python seed.py
-- ============================================================

CREATE DATABASE IF NOT EXISTS tcc_universidade
    CHARACTER SET utf8mb4
    COLLATE utf8mb4_unicode_ci;

USE tcc_universidade;

-- ============================================================
-- Remove tabelas existentes (ordem inversa às FKs)
-- ============================================================

DROP TABLE IF EXISTS Desempenho;
DROP TABLE IF EXISTS Situacao_Academica;
DROP TABLE IF EXISTS Financeiro;
DROP TABLE IF EXISTS Disciplina;
DROP TABLE IF EXISTS Aluno;

-- ============================================================
-- Criação das tabelas
-- ============================================================

CREATE TABLE Aluno (
    id              INT PRIMARY KEY NOT NULL AUTO_INCREMENT,
    nome            VARCHAR(255) NOT NULL,
    CPF             VARCHAR(14) NOT NULL UNIQUE,
    senha           VARCHAR(255) NOT NULL,
    curso           VARCHAR(255) NOT NULL,
    semestre_atual  VARCHAR(255) NOT NULL,
    status_aluno    VARCHAR(20)
);

CREATE TABLE Disciplina (
    codDisciplina   VARCHAR(20) PRIMARY KEY NOT NULL,
    nome            VARCHAR(100) NOT NULL,
    professor       VARCHAR(100),
    horario         VARCHAR(50),
    data_prova_av1  DATE,
    data_prova_av2  DATE,
    data_prova_av3  DATE,
    carga_horaria   INT NOT NULL,
    tipo_disciplina VARCHAR(20),
    tipo_avaliacao  VARCHAR(20)
);

CREATE TABLE Situacao_Academica (
    id                                  INT PRIMARY KEY NOT NULL AUTO_INCREMENT,
    fk_matricula_aluno                  INT NOT NULL,
    carga_horaria_obrigatoria_obtida    INT NOT NULL,
    carga_horaria_obrigatoria_exigida   INT NOT NULL,
    carga_horaria_optativa_exigida      INT NOT NULL,
    carga_horaria_optativa_obtida       INT NOT NULL,
    FOREIGN KEY (fk_matricula_aluno) REFERENCES Aluno(id)
);

CREATE TABLE Financeiro (
    id                  INT PRIMARY KEY NOT NULL AUTO_INCREMENT,
    fk_matricula_aluno  INT NOT NULL,
    mes_referencia      VARCHAR(10),
    valor_integral      FLOAT NOT NULL,
    valor_desconto      FLOAT NOT NULL,
    status_pagamento    VARCHAR(20),
    FOREIGN KEY (fk_matricula_aluno) REFERENCES Aluno(id)
);

CREATE TABLE Desempenho (
    id                  INT PRIMARY KEY NOT NULL AUTO_INCREMENT,
    codigo_disciplina   VARCHAR(20) NOT NULL,
    matricula_aluno     INT NOT NULL,
    nota_av1            FLOAT,
    nota_av2            FLOAT,
    nota_av3            FLOAT,
    frequencia          FLOAT,
    num_faltas          INT,
    semestre_letivo     INT NOT NULL,
    situacao            VARCHAR(20),
    FOREIGN KEY (codigo_disciplina) REFERENCES Disciplina(codDisciplina),
    FOREIGN KEY (matricula_aluno)   REFERENCES Aluno(id)
);
