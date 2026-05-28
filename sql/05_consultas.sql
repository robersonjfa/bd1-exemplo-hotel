-- =============================================================
-- BANCO DE DADOS I -- Hotel Paraiso
-- Script 05: Consultas / Relatorios
-- =============================================================

-- -------------------------------------------------------------
-- RELATORIO 1: Taxa de ocupacao por periodo
-- Mostra quantos quartos estavam ocupados em um intervalo de datas
-- comparando com o total de quartos disponiveis (excluindo manutencao).
-- -------------------------------------------------------------
SELECT
    COUNT(DISTINCT r.quarto_id)                           AS quartos_ocupados,
    (SELECT COUNT(*) FROM quarto
     WHERE status != 'MANUTENCAO')                        AS quartos_disponiveis,
    ROUND(
        COUNT(DISTINCT r.quarto_id) * 100.0 /
        NULLIF((SELECT COUNT(*) FROM quarto WHERE status != 'MANUTENCAO'), 0),
        2
    )                                                     AS taxa_ocupacao_pct
FROM reserva r
WHERE r.status IN ('EM_ANDAMENTO', 'CONCLUIDA')
  AND r.data_checkin_previsto  <= '2026-05-28'
  AND r.data_checkout_previsto >= '2026-05-25';

-- -------------------------------------------------------------
-- RELATORIO 2: Reservas por periodo
-- Lista as reservas dentro de um intervalo de datas com detalhes
-- do hospede e do quarto.
-- -------------------------------------------------------------
SELECT
    r.id                        AS reserva_id,
    h.nome                      AS hospede,
    q.numero                    AS quarto,
    tq.nome                     AS tipo_quarto,
    r.data_checkin_previsto,
    r.data_checkout_previsto,
    (r.data_checkout_previsto - r.data_checkin_previsto) AS diarias,
    r.status,
    r.valor_total
FROM reserva r
JOIN hospede     h  ON h.id  = r.hospede_id
JOIN quarto      q  ON q.id  = r.quarto_id
JOIN tipo_quarto tq ON tq.id = q.tipo_quarto_id
WHERE r.data_checkin_previsto BETWEEN '2026-05-01' AND '2026-06-30'
ORDER BY r.data_checkin_previsto;

-- -------------------------------------------------------------
-- RELATORIO 3: Quartos mais utilizados
-- Ranking dos quartos com maior numero de reservas concluidas.
-- -------------------------------------------------------------
SELECT
    q.numero                                                          AS quarto,
    tq.nome                                                           AS tipo,
    COUNT(r.id)                                                       AS total_reservas,
    SUM(r.data_checkout_previsto - r.data_checkin_previsto)           AS total_diarias,
    SUM(r.valor_total)                                                AS receita_total
FROM quarto q
JOIN tipo_quarto tq ON tq.id = q.tipo_quarto_id
LEFT JOIN reserva r ON r.quarto_id = q.id AND r.status = 'CONCLUIDA'
GROUP BY q.id, q.numero, tq.nome
ORDER BY total_reservas DESC, receita_total DESC;

-- -------------------------------------------------------------
-- RELATORIO 4: Hospedes mais frequentes
-- Lista os hospedes com maior numero de estadias concluidas.
-- -------------------------------------------------------------
SELECT
    h.nome                                                             AS hospede,
    h.cidade,
    h.estado,
    COUNT(r.id)                                                        AS total_estadias,
    SUM(r.data_checkout_previsto - r.data_checkin_previsto)            AS total_diarias,
    ROUND(AVG(r.valor_total), 2)                                       AS ticket_medio,
    MAX(r.data_checkout_previsto)                                      AS ultima_estadia
FROM hospede h
JOIN reserva r ON r.hospede_id = h.id AND r.status = 'CONCLUIDA'
GROUP BY h.id, h.nome, h.cidade, h.estado
ORDER BY total_estadias DESC, total_diarias DESC;

-- -------------------------------------------------------------
-- RELATORIO 5: Faturamento mensal
-- Agrupa a receita total por mes considerando pagamentos confirmados.
-- -------------------------------------------------------------
SELECT
    TO_CHAR(p.data_pagamento, 'YYYY-MM')    AS mes,
    COUNT(DISTINCT p.reserva_id)            AS reservas_pagas,
    SUM(p.valor)                            AS faturamento_total,
    ROUND(AVG(p.valor), 2)                  AS ticket_medio_pagamento
FROM pagamento p
WHERE p.status = 'PAGO'
GROUP BY TO_CHAR(p.data_pagamento, 'YYYY-MM')
ORDER BY mes;

-- -------------------------------------------------------------
-- RELATORIO 6: Servicos mais consumidos
-- Ranking dos servicos por quantidade e receita gerada.
-- -------------------------------------------------------------
SELECT
    s.nome                                     AS servico,
    s.categoria,
    SUM(cs.quantidade)                         AS quantidade_total,
    COUNT(DISTINCT cs.reserva_id)              AS reservas_com_servico,
    SUM(cs.quantidade * cs.valor_unitario)     AS receita_gerada
FROM servico s
JOIN consumo_servico cs ON cs.servico_id = s.id
GROUP BY s.id, s.nome, s.categoria
ORDER BY receita_gerada DESC;

-- -------------------------------------------------------------
-- RELATORIO 7: Disponibilidade de quartos por tipo
-- Mostra quantos quartos de cada tipo estao disponiveis agora.
-- -------------------------------------------------------------
SELECT
    tq.nome                                                            AS tipo_quarto,
    tq.capacidade,
    tq.preco_diaria,
    COUNT(q.id)                                                        AS total_quartos,
    COUNT(q.id) FILTER (WHERE q.status = 'DISPONIVEL')                AS disponiveis,
    COUNT(q.id) FILTER (WHERE q.status = 'OCUPADO')                   AS ocupados,
    COUNT(q.id) FILTER (WHERE q.status = 'RESERVADO')                 AS reservados,
    COUNT(q.id) FILTER (WHERE q.status = 'MANUTENCAO')                AS em_manutencao
FROM tipo_quarto tq
LEFT JOIN quarto q ON q.tipo_quarto_id = tq.id
GROUP BY tq.id, tq.nome, tq.capacidade, tq.preco_diaria
ORDER BY tq.preco_diaria;

-- -------------------------------------------------------------
-- RELATORIO 8: Receita por forma de pagamento
-- Agrupa o faturamento total por meio de pagamento utilizado.
-- -------------------------------------------------------------
SELECT
    forma_pagamento,
    COUNT(*)                AS quantidade_pagamentos,
    SUM(valor)              AS valor_total,
    ROUND(
        SUM(valor) * 100.0 / SUM(SUM(valor)) OVER (),
        2
    )                       AS percentual
FROM pagamento
WHERE status = 'PAGO'
GROUP BY forma_pagamento
ORDER BY valor_total DESC;
