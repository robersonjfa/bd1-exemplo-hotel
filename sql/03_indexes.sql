-- =============================================================
-- BANCO DE DADOS I -- Hotel Paraiso
-- Script 03: Criacao dos indices
-- =============================================================

-- Indices da tabela hospede
CREATE INDEX idx_hospede_nome
    ON hospede (nome);

CREATE INDEX idx_hospede_cidade_estado
    ON hospede (cidade, estado);

-- Indices da tabela quarto
CREATE INDEX idx_quarto_status
    ON quarto (status);

CREATE INDEX idx_quarto_tipo
    ON quarto (tipo_quarto_id);

-- Indices da tabela reserva
CREATE INDEX idx_reserva_hospede
    ON reserva (hospede_id);

CREATE INDEX idx_reserva_quarto
    ON reserva (quarto_id);

CREATE INDEX idx_reserva_status
    ON reserva (status);

CREATE INDEX idx_reserva_checkin
    ON reserva (data_checkin_previsto);

CREATE INDEX idx_reserva_checkout
    ON reserva (data_checkout_previsto);

-- Indice composto para consultas de ocupacao por periodo
CREATE INDEX idx_reserva_periodo
    ON reserva (data_checkin_previsto, data_checkout_previsto, status);

-- Indices da tabela consumo_servico
CREATE INDEX idx_consumo_reserva
    ON consumo_servico (reserva_id);

CREATE INDEX idx_consumo_servico
    ON consumo_servico (servico_id);

CREATE INDEX idx_consumo_data
    ON consumo_servico (data_consumo);

-- Indices da tabela pagamento
CREATE INDEX idx_pagamento_reserva
    ON pagamento (reserva_id);

CREATE INDEX idx_pagamento_data
    ON pagamento (data_pagamento);

CREATE INDEX idx_pagamento_status
    ON pagamento (status);
