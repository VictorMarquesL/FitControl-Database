CREATE DATABASE IF NOT EXISTS FitControl;
USE FitControl;

CREATE TABLE Plano (
    id_plano INT AUTO_INCREMENT PRIMARY KEY,
    nome_plano VARCHAR(100) NOT NULL,
    valor DECIMAL(10,2) NOT NULL,
    duracao_meses INT NOT NULL
) ENGINE=InnoDB;

CREATE TABLE Professor (
    id_professor INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    especialidade VARCHAR(100),
    telefone VARCHAR(20),
    email VARCHAR(100)
) ENGINE=InnoDB;

CREATE TABLE Aluno (
    id_aluno INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    data_nascimento DATE NOT NULL,
    telefone VARCHAR(20),
    email VARCHAR(100),
    data_cadastro DATE,
    id_plano INT,
    FOREIGN KEY(id_plano) REFERENCES Plano(id_plano)
) ENGINE=InnoDB;

CREATE TABLE Aula (
    id_aula INT AUTO_INCREMENT PRIMARY KEY,
    id_professor INT,
    nome_aula VARCHAR(100) NOT NULL,
    horario DATETIME NOT NULL,
    capacidade_maxima INT NOT NULL,
    FOREIGN KEY(id_professor) REFERENCES Professor(id_professor)
) ENGINE=InnoDB;

CREATE TABLE Pagamento (
    id_pagamento INT AUTO_INCREMENT PRIMARY KEY,
    id_aluno INT,
    data_pagamento DATE NOT NULL,
    valor_pago DECIMAL(10,2) NOT NULL,
    status_pagamento VARCHAR(50),
    FOREIGN KEY(id_aluno) REFERENCES Aluno(id_aluno)
) ENGINE=InnoDB;

CREATE TABLE Presenca (
    id_presenca INT AUTO_INCREMENT PRIMARY KEY,
    id_aluno INT,
    id_aula INT,
    data_presenca DATE NOT NULL,
    status VARCHAR(20),
    FOREIGN KEY(id_aluno) REFERENCES Aluno(id_aluno),
    FOREIGN KEY(id_aula) REFERENCES Aula(id_aula)
) ENGINE=InnoDB;
