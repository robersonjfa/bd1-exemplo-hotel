-- =============================================================
-- BANCO DE DADOS I — Hotel Paraíso
-- Script 03: Criação dos índices
-- =============================================================

-- Índices da tabela hospedes
CREATE INDEX idx_hospedes_nome
    ON hospedes (nome);

CREATE INDEX idx_hospedes_cidade_estado
    ON hospedes (cidade, estado);

-- Índices da tabela quartos
CREATE INDEX idx_quartos_status
    ON quartos (status);

CREATE INDEX idx_quartos_tipo_quarto
    ON quartos (tipo_quarto_id);

-- Índices da tabela reservas
CREATE INDEX idx_reservas_hospede
    ON reservas (hospede_id);

CREATE INDEX idx_reservas_quarto
    ON reservas (quarto_id);

CREATE INDEX idx_reservas_status
    ON reservas (status);

CREATE INDEX idx_reservas_checkin_previsto
    ON reservas (data_checkin_previsto);

CREATE INDEX idx_reservas_checkout_previsto
    ON reservas (data_checkout_previsto);

-- Índice composto útil para relatório de ocupação por período
CREATE INDEX idx_reservas_periodo
    ON reservas (data_checkin_previsto, data_checkout_previsto, status);

-- Índices da tabela consumo_servicos
CREATE INDEX idx_consumo_reserva
    ON consumo_servicos (reserva_id);

CREATE INDEX idx_consumo_servico
    ON consumo_servicos (servico_id);

CREATE INDEX idx_consumo_data
    ON consumo_servicos (data_consumo);

-- Índices da tabela pagamentos
CREATE INDEX idx_pagamentos_reserva
    ON pagamentos (reserva_id);

CREATE INDEX idx_pagamentos_data
    ON pagamentos (data_pagamento);

CREATE INDEX idx_pagamentos_status
    ON pagamentos (status);
