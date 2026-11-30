CREATE DATABASE IF NOT EXISTS salao_beleza
  DEFAULT CHARACTER SET utf8mb4
  DEFAULT COLLATE utf8mb4_unicode_ci;

USE salao_beleza;

CREATE TABLE CLIENTE (
    id_cliente INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(120) NOT NULL,
    email VARCHAR(150) NOT NULL UNIQUE,
    telefone VARCHAR(20) NOT NULL,
    cpf VARCHAR(14) NOT NULL UNIQUE,
    saldo_credito DECIMAL(10,2) NOT NULL DEFAULT 0.00,
    data_cadastro DATE NOT NULL DEFAULT (CURRENT_DATE)
);

CREATE TABLE FUNCIONARIO (
    id_funcionario INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(120) NOT NULL,
    especialidade VARCHAR(100) NOT NULL,
    telefone VARCHAR(20),
    email VARCHAR(150) UNIQUE,
    status VARCHAR(20) NOT NULL DEFAULT 'ATIVO'
);

CREATE TABLE SERVICO (
    id_servico INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(120) NOT NULL,
    descricao TEXT,
    duracao_minutos INT NOT NULL,
    preco DECIMAL(10,2) NOT NULL,
    status VARCHAR(20) NOT NULL DEFAULT 'ATIVO',
    especialidade_requerida VARCHAR(100) NOT NULL
);

CREATE TABLE PACOTE (
    id_pacote INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(120) NOT NULL,
    descricao TEXT,
    preco_total DECIMAL(10,2) NOT NULL,
    desconto_percentual DECIMAL(5,2) NOT NULL DEFAULT 0.00
);

CREATE TABLE PACOTE_SERVICO (
    id_pacote INT NOT NULL,
    id_servico INT NOT NULL,
    PRIMARY KEY (id_pacote, id_servico),
    CONSTRAINT fk_pacote_servico_pacote
        FOREIGN KEY (id_pacote) REFERENCES PACOTE(id_pacote)
        ON DELETE CASCADE ON UPDATE CASCADE,
    CONSTRAINT fk_pacote_servico_servico
        FOREIGN KEY (id_servico) REFERENCES SERVICO(id_servico)
        ON DELETE RESTRICT ON UPDATE CASCADE
);

CREATE TABLE FILA_ESPERA (
    id_fila INT AUTO_INCREMENT PRIMARY KEY,
    id_cliente INT NOT NULL,
    id_servico INT NOT NULL,
    data_hora_entrada DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    status VARCHAR(20) NOT NULL DEFAULT 'AGUARDANDO',
    CONSTRAINT fk_fila_cliente
        FOREIGN KEY (id_cliente) REFERENCES CLIENTE(id_cliente)
        ON DELETE CASCADE ON UPDATE CASCADE,
    CONSTRAINT fk_fila_servico
        FOREIGN KEY (id_servico) REFERENCES SERVICO(id_servico)
        ON DELETE RESTRICT ON UPDATE CASCADE
);

CREATE TABLE RESERVA (
    id_reserva INT AUTO_INCREMENT PRIMARY KEY,
    id_cliente INT NOT NULL,
    id_funcionario INT NOT NULL,
    id_pacote INT NULL,
    data_hora_inicio DATETIME NOT NULL,
    data_hora_fim DATETIME NOT NULL,
    status VARCHAR(20) NOT NULL DEFAULT 'PENDENTE',
    valor_total DECIMAL(10,2) NOT NULL,
    tipo VARCHAR(20) NOT NULL DEFAULT 'INDIVIDUAL',
    data_criacao DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_reserva_cliente
        FOREIGN KEY (id_cliente) REFERENCES CLIENTE(id_cliente)
        ON DELETE RESTRICT ON UPDATE CASCADE,
    CONSTRAINT fk_reserva_funcionario
        FOREIGN KEY (id_funcionario) REFERENCES FUNCIONARIO(id_funcionario)
        ON DELETE RESTRICT ON UPDATE CASCADE,
    CONSTRAINT fk_reserva_pacote
        FOREIGN KEY (id_pacote) REFERENCES PACOTE(id_pacote)
        ON DELETE SET NULL ON UPDATE CASCADE,
    CONSTRAINT chk_reserva_datas
        CHECK (data_hora_fim > data_hora_inicio)
);

CREATE TABLE RESERVA_SERVICO (
    id_reserva INT NOT NULL,
    id_servico INT NOT NULL,
    duracao INT NOT NULL,
    PRIMARY KEY (id_reserva, id_servico),
    CONSTRAINT fk_reserva_servico_reserva
        FOREIGN KEY (id_reserva) REFERENCES RESERVA(id_reserva)
        ON DELETE CASCADE ON UPDATE CASCADE,
    CONSTRAINT fk_reserva_servico_servico
        FOREIGN KEY (id_servico) REFERENCES SERVICO(id_servico)
        ON DELETE RESTRICT ON UPDATE CASCADE
);

CREATE TABLE PAGAMENTO (
    id_pagamento INT AUTO_INCREMENT PRIMARY KEY,
    id_reserva INT NOT NULL,
    valor DECIMAL(10,2) NOT NULL,
    forma_pagamento VARCHAR(30) NOT NULL,
    status VARCHAR(20) NOT NULL DEFAULT 'PENDENTE',
    data_pagamento DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_pagamento_reserva
        FOREIGN KEY (id_reserva) REFERENCES RESERVA(id_reserva)
        ON DELETE RESTRICT ON UPDATE CASCADE,
    CONSTRAINT chk_pagamento_valor
        CHECK (valor > 0)
);
