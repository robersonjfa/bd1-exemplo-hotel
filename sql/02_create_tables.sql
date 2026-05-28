-- =============================================================
-- BANCO DE DADOS I — Hotel Paraíso
-- Script 02: Criação das tabelas e constraints de integridade
-- =============================================================

-- Conectar ao banco: \c hotel_paraiso

-- -------------------------------------------------------------
-- Tabela: tipo_quarto
-- -------------------------------------------------------------
CREATE TABLE tipo_quarto (
    id           SERIAL          PRIMARY KEY,
    nome         VARCHAR(50)     NOT NULL,
    descricao    TEXT,
    capacidade   SMALLINT        NOT NULL,
    preco_diaria NUMERIC(10,2)   NOT NULL,

    CONSTRAINT uq_tipo_quarto_nome   UNIQUE (nome),
    CONSTRAINT ck_capacidade_positiva CHECK (capacidade > 0),
    CONSTRAINT ck_preco_diaria        CHECK (preco_diaria > 0)
);

COMMENT ON TABLE  tipo_quarto              IS 'Categorias de quartos disponíveis no hotel';
COMMENT ON COLUMN tipo_quarto.preco_diaria IS 'Valor da diária em reais';

-- -------------------------------------------------------------
-- Tabela: quartos
-- -------------------------------------------------------------
CREATE TABLE quartos (
    id              SERIAL      PRIMARY KEY,
    numero          CHAR(10)    NOT NULL,
    andar           SMALLINT    NOT NULL,
    tipo_quarto_id  INT         NOT NULL,
    status          VARCHAR(20) NOT NULL DEFAULT 'DISPONIVEL',

    CONSTRAINT uq_quartos_numero  UNIQUE (numero),
    CONSTRAINT fk_quartos_tipo    FOREIGN KEY (tipo_quarto_id)
                                      REFERENCES tipo_quarto (id)
                                      ON DELETE RESTRICT
                                      ON UPDATE CASCADE,
    CONSTRAINT ck_quartos_andar   CHECK (andar > 0),
    CONSTRAINT ck_quartos_status  CHECK (status IN ('DISPONIVEL', 'OCUPADO', 'MANUTENCAO', 'RESERVADO'))
);

COMMENT ON TABLE quartos IS 'Unidades físicas de quartos do hotel';

-- -------------------------------------------------------------
-- Tabela: hospedes
-- -------------------------------------------------------------
CREATE TABLE hospedes (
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

    CONSTRAINT uq_hospedes_cpf   UNIQUE (cpf),
    CONSTRAINT ck_hospedes_cpf   CHECK (cpf ~ '^\d{11}$'),
    CONSTRAINT ck_hospedes_estado CHECK (estado ~ '^[A-Z]{2}$')
);

COMMENT ON TABLE  hospedes      IS 'Cadastro de hóspedes do hotel';
COMMENT ON COLUMN hospedes.cpf  IS 'CPF sem formatação (somente dígitos)';
COMMENT ON COLUMN hospedes.estado IS 'Sigla da UF com 2 letras maiúsculas';

-- -------------------------------------------------------------
-- Tabela: funcionarios
-- -------------------------------------------------------------
CREATE TABLE funcionarios (
    id              SERIAL          PRIMARY KEY,
    nome            VARCHAR(100)    NOT NULL,
    cpf             CHAR(11)        NOT NULL,
    cargo           VARCHAR(80)     NOT NULL,
    salario         NUMERIC(10,2),
    data_admissao   DATE            NOT NULL,
    data_demissao   DATE,

    CONSTRAINT uq_funcionarios_cpf    UNIQUE (cpf),
    CONSTRAINT ck_funcionarios_cpf    CHECK (cpf ~ '^\d{11}$'),
    CONSTRAINT ck_salario_positivo    CHECK (salario IS NULL OR salario >= 0),
    CONSTRAINT ck_demissao_posterior  CHECK (
        data_demissao IS NULL OR data_demissao > data_admissao
    )
);

COMMENT ON TABLE  funcionarios               IS 'Quadro de funcionários do hotel';
COMMENT ON COLUMN funcionarios.data_demissao IS 'NULL indica funcionário ativo';

-- -------------------------------------------------------------
-- Tabela: reservas
-- -------------------------------------------------------------
CREATE TABLE reservas (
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

    CONSTRAINT fk_reservas_hospede      FOREIGN KEY (hospede_id)
                                            REFERENCES hospedes (id)
                                            ON DELETE RESTRICT,
    CONSTRAINT fk_reservas_quarto       FOREIGN KEY (quarto_id)
                                            REFERENCES quartos (id)
                                            ON DELETE RESTRICT,
    CONSTRAINT fk_reservas_funcionario  FOREIGN KEY (funcionario_id)
                                            REFERENCES funcionarios (id)
                                            ON DELETE SET NULL,
    CONSTRAINT ck_reservas_status       CHECK (status IN (
                                            'CONFIRMADA', 'CANCELADA',
                                            'EM_ANDAMENTO', 'CONCLUIDA'
                                        )),
    CONSTRAINT ck_checkout_posterior    CHECK (
        data_checkout_previsto > data_checkin_previsto
    ),
    CONSTRAINT ck_valor_total           CHECK (valor_total IS NULL OR valor_total >= 0)
);

COMMENT ON TABLE reservas IS 'Reservas de hospedagem realizadas';

-- -------------------------------------------------------------
-- Tabela: servicos
-- -------------------------------------------------------------
CREATE TABLE servicos (
    id          SERIAL          PRIMARY KEY,
    nome        VARCHAR(100)    NOT NULL,
    descricao   TEXT,
    preco       NUMERIC(10,2)   NOT NULL,
    categoria   VARCHAR(30)     NOT NULL,

    CONSTRAINT uq_servicos_nome   UNIQUE (nome),
    CONSTRAINT ck_servicos_preco  CHECK (preco > 0),
    CONSTRAINT ck_servicos_cat    CHECK (categoria IN (
                                      'RESTAURANTE', 'SPA', 'LAVANDERIA',
                                      'TRANSPORTE', 'OUTROS'
                                  ))
);

COMMENT ON TABLE servicos IS 'Catálogo de serviços oferecidos pelo hotel';

-- -------------------------------------------------------------
-- Tabela: consumo_servicos
-- -------------------------------------------------------------
CREATE TABLE consumo_servicos (
    id              SERIAL          PRIMARY KEY,
    reserva_id      INT             NOT NULL,
    servico_id      INT             NOT NULL,
    funcionario_id  INT,
    quantidade      SMALLINT        NOT NULL DEFAULT 1,
    valor_unitario  NUMERIC(10,2)   NOT NULL,
    data_consumo    TIMESTAMP       NOT NULL DEFAULT NOW(),

    CONSTRAINT fk_consumo_reserva     FOREIGN KEY (reserva_id)
                                          REFERENCES reservas (id)
                                          ON DELETE RESTRICT,
    CONSTRAINT fk_consumo_servico     FOREIGN KEY (servico_id)
                                          REFERENCES servicos (id)
                                          ON DELETE RESTRICT,
    CONSTRAINT fk_consumo_funcionario FOREIGN KEY (funcionario_id)
                                          REFERENCES funcionarios (id)
                                          ON DELETE SET NULL,
    CONSTRAINT ck_quantidade_positiva CHECK (quantidade > 0),
    CONSTRAINT ck_valor_unit_positivo CHECK (valor_unitario > 0)
);

COMMENT ON TABLE  consumo_servicos              IS 'Serviços consumidos durante cada reserva';
COMMENT ON COLUMN consumo_servicos.valor_unitario IS
    'Preço registrado no momento do consumo para preservar histórico financeiro';

-- -------------------------------------------------------------
-- Tabela: pagamentos
-- -------------------------------------------------------------
CREATE TABLE pagamentos (
    id               SERIAL          PRIMARY KEY,
    reserva_id       INT             NOT NULL,
    data_pagamento   TIMESTAMP       NOT NULL DEFAULT NOW(),
    valor            NUMERIC(10,2)   NOT NULL,
    forma_pagamento  VARCHAR(20)     NOT NULL,
    status           VARCHAR(20)     NOT NULL DEFAULT 'PENDENTE',

    CONSTRAINT fk_pagamentos_reserva  FOREIGN KEY (reserva_id)
                                          REFERENCES reservas (id)
                                          ON DELETE RESTRICT,
    CONSTRAINT ck_pagamento_valor     CHECK (valor > 0),
    CONSTRAINT ck_forma_pagamento     CHECK (forma_pagamento IN (
                                          'CREDITO', 'DEBITO', 'PIX',
                                          'DINHEIRO', 'TRANSFERENCIA'
                                      )),
    CONSTRAINT ck_pagamento_status    CHECK (status IN ('PENDENTE', 'PAGO', 'ESTORNADO'))
);

COMMENT ON TABLE pagamentos IS 'Pagamentos realizados para cada reserva';
