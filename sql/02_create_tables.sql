-- =============================================================
-- BANCO DE DADOS I -- Hotel Paraiso
-- Script 02: Criacao das tabelas e constraints de integridade
-- =============================================================

-- -------------------------------------------------------------
-- Tabela: tipo_quarto
-- -------------------------------------------------------------
CREATE TABLE tipo_quarto (
    id           SERIAL          PRIMARY KEY,
    nome         VARCHAR(50)     NOT NULL,
    descricao    TEXT,
    capacidade   SMALLINT        NOT NULL,
    preco_diaria NUMERIC(10,2)   NOT NULL,

    CONSTRAINT uq_tipo_quarto_nome    UNIQUE (nome),
    CONSTRAINT ck_tipo_quarto_cap     CHECK (capacidade > 0),
    CONSTRAINT ck_tipo_quarto_preco   CHECK (preco_diaria > 0)
);

-- -------------------------------------------------------------
-- Tabela: quarto
-- -------------------------------------------------------------
CREATE TABLE quarto (
    id             SERIAL      PRIMARY KEY,
    numero         CHAR(10)    NOT NULL,
    andar          SMALLINT    NOT NULL,
    tipo_quarto_id INT         NOT NULL,
    status         VARCHAR(20) NOT NULL DEFAULT 'DISPONIVEL',

    CONSTRAINT uq_quarto_numero   UNIQUE (numero),
    CONSTRAINT fk_quarto_tipo     FOREIGN KEY (tipo_quarto_id)
                                      REFERENCES tipo_quarto (id)
                                      ON DELETE RESTRICT
                                      ON UPDATE CASCADE,
    CONSTRAINT ck_quarto_andar    CHECK (andar > 0),
    CONSTRAINT ck_quarto_status   CHECK (status IN ('DISPONIVEL', 'OCUPADO', 'MANUTENCAO', 'RESERVADO'))
);

-- -------------------------------------------------------------
-- Tabela: hospede
-- -------------------------------------------------------------
CREATE TABLE hospede (
    id               SERIAL          PRIMARY KEY,
    nome             VARCHAR(100)    NOT NULL,
    cpf              CHAR(11)        NOT NULL,
    email            VARCHAR(150),
    telefone         VARCHAR(20),
    data_nascimento  DATE,
    endereco         VARCHAR(200),
    cidade           VARCHAR(100),
    estado           CHAR(2),
    data_cadastro    TIMESTAMP       NOT NULL DEFAULT NOW(),

    CONSTRAINT uq_hospede_cpf    UNIQUE (cpf),
    CONSTRAINT ck_hospede_cpf    CHECK (cpf ~ '^\d{11}$'),
    CONSTRAINT ck_hospede_estado CHECK (estado ~ '^[A-Z]{2}$')
);

-- -------------------------------------------------------------
-- Tabela: funcionario
-- -------------------------------------------------------------
CREATE TABLE funcionario (
    id              SERIAL          PRIMARY KEY,
    nome            VARCHAR(100)    NOT NULL,
    cpf             CHAR(11)        NOT NULL,
    cargo           VARCHAR(80)     NOT NULL,
    salario         NUMERIC(10,2),
    data_admissao   DATE            NOT NULL,
    data_demissao   DATE,

    CONSTRAINT uq_funcionario_cpf      UNIQUE (cpf),
    CONSTRAINT ck_funcionario_cpf      CHECK (cpf ~ '^\d{11}$'),
    CONSTRAINT ck_funcionario_salario  CHECK (salario IS NULL OR salario >= 0),
    CONSTRAINT ck_funcionario_demissao CHECK (
        data_demissao IS NULL OR data_demissao > data_admissao
    )
);

-- -------------------------------------------------------------
-- Tabela: reserva
-- -------------------------------------------------------------
CREATE TABLE reserva (
    id                      SERIAL          PRIMARY KEY,
    hospede_id              INT             NOT NULL,
    quarto_id               INT             NOT NULL,
    funcionario_id          INT,
    data_reserva            TIMESTAMP       NOT NULL DEFAULT NOW(),
    data_checkin_previsto   DATE            NOT NULL,
    data_checkout_previsto  DATE            NOT NULL,
    data_checkin_real       TIMESTAMP,
    data_checkout_real      TIMESTAMP,
    status                  VARCHAR(20)     NOT NULL DEFAULT 'CONFIRMADA',
    valor_total             NUMERIC(10,2),
    observacoes             TEXT,

    CONSTRAINT fk_reserva_hospede     FOREIGN KEY (hospede_id)
                                          REFERENCES hospede (id)
                                          ON DELETE RESTRICT,
    CONSTRAINT fk_reserva_quarto      FOREIGN KEY (quarto_id)
                                          REFERENCES quarto (id)
                                          ON DELETE RESTRICT,
    CONSTRAINT fk_reserva_funcionario FOREIGN KEY (funcionario_id)
                                          REFERENCES funcionario (id)
                                          ON DELETE SET NULL,
    CONSTRAINT ck_reserva_status      CHECK (status IN (
                                          'CONFIRMADA', 'CANCELADA',
                                          'EM_ANDAMENTO', 'CONCLUIDA'
                                      )),
    CONSTRAINT ck_reserva_checkout    CHECK (data_checkout_previsto > data_checkin_previsto),
    CONSTRAINT ck_reserva_valor       CHECK (valor_total IS NULL OR valor_total >= 0)
);

-- -------------------------------------------------------------
-- Tabela: servico
-- -------------------------------------------------------------
CREATE TABLE servico (
    id          SERIAL          PRIMARY KEY,
    nome        VARCHAR(100)    NOT NULL,
    descricao   TEXT,
    preco       NUMERIC(10,2)   NOT NULL,
    categoria   VARCHAR(30)     NOT NULL,

    CONSTRAINT uq_servico_nome   UNIQUE (nome),
    CONSTRAINT ck_servico_preco  CHECK (preco > 0),
    CONSTRAINT ck_servico_cat    CHECK (categoria IN (
                                     'RESTAURANTE', 'SPA', 'LAVANDERIA',
                                     'TRANSPORTE', 'OUTROS'
                                 ))
);

-- -------------------------------------------------------------
-- Tabela: consumo_servico
-- -------------------------------------------------------------
CREATE TABLE consumo_servico (
    id              SERIAL          PRIMARY KEY,
    reserva_id      INT             NOT NULL,
    servico_id      INT             NOT NULL,
    funcionario_id  INT,
    quantidade      SMALLINT        NOT NULL DEFAULT 1,
    valor_unitario  NUMERIC(10,2)   NOT NULL,
    data_consumo    TIMESTAMP       NOT NULL DEFAULT NOW(),

    CONSTRAINT fk_consumo_reserva     FOREIGN KEY (reserva_id)
                                          REFERENCES reserva (id)
                                          ON DELETE RESTRICT,
    CONSTRAINT fk_consumo_servico     FOREIGN KEY (servico_id)
                                          REFERENCES servico (id)
                                          ON DELETE RESTRICT,
    CONSTRAINT fk_consumo_funcionario FOREIGN KEY (funcionario_id)
                                          REFERENCES funcionario (id)
                                          ON DELETE SET NULL,
    CONSTRAINT ck_consumo_qtd         CHECK (quantidade > 0),
    CONSTRAINT ck_consumo_valor       CHECK (valor_unitario > 0)
);

-- -------------------------------------------------------------
-- Tabela: pagamento
-- -------------------------------------------------------------
CREATE TABLE pagamento (
    id               SERIAL          PRIMARY KEY,
    reserva_id       INT             NOT NULL,
    data_pagamento   TIMESTAMP       NOT NULL DEFAULT NOW(),
    valor            NUMERIC(10,2)   NOT NULL,
    forma_pagamento  VARCHAR(20)     NOT NULL,
    status           VARCHAR(20)     NOT NULL DEFAULT 'PENDENTE',

    CONSTRAINT fk_pagamento_reserva  FOREIGN KEY (reserva_id)
                                         REFERENCES reserva (id)
                                         ON DELETE RESTRICT,
    CONSTRAINT ck_pagamento_valor    CHECK (valor > 0),
    CONSTRAINT ck_pagamento_forma    CHECK (forma_pagamento IN (
                                         'CREDITO', 'DEBITO', 'PIX',
                                         'DINHEIRO', 'TRANSFERENCIA'
                                     )),
    CONSTRAINT ck_pagamento_status   CHECK (status IN ('PENDENTE', 'PAGO', 'ESTORNADO'))
);
