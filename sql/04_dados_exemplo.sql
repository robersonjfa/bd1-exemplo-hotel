-- =============================================================
-- BANCO DE DADOS I -- Hotel Paraiso
-- Script 04: Dados de exemplo para testes e demonstracao
-- =============================================================

-- Tipos de quarto
INSERT INTO tipo_quarto (nome, descricao, capacidade, preco_diaria) VALUES
    ('Solteiro',       'Quarto individual com cama de solteiro, TV e ar-condicionado',               1, 150.00),
    ('Duplo Standard', 'Quarto duplo com cama de casal, TV, frigobar e ar-condicionado',             2, 250.00),
    ('Duplo Superior', 'Quarto duplo superior com varanda, cofre, TV 50 pol e frigobar',             2, 380.00),
    ('Suite Junior',   'Suite com sala de estar separada, banheira e vista para o jardim',           2, 580.00),
    ('Suite Master',   'Suite presidencial com jacuzzi, sala, cozinha americana e vista panoramica', 4, 950.00);

-- Quartos
INSERT INTO quarto (numero, andar, tipo_quarto_id, status) VALUES
    ('101', 1, 1, 'DISPONIVEL'),
    ('102', 1, 1, 'DISPONIVEL'),
    ('103', 1, 2, 'DISPONIVEL'),
    ('104', 1, 2, 'OCUPADO'),
    ('201', 2, 2, 'DISPONIVEL'),
    ('202', 2, 3, 'DISPONIVEL'),
    ('203', 2, 3, 'RESERVADO'),
    ('204', 2, 3, 'MANUTENCAO'),
    ('301', 3, 4, 'DISPONIVEL'),
    ('302', 3, 4, 'OCUPADO'),
    ('401', 4, 5, 'DISPONIVEL'),
    ('402', 4, 5, 'DISPONIVEL');

-- Funcionarios
INSERT INTO funcionario (nome, cpf, cargo, salario, data_admissao) VALUES
    ('Marcos Antonio da Silva',  '11122233344', 'Gerente Geral',  8500.00, '2018-03-10'),
    ('Fernanda Oliveira Costa',  '22233344455', 'Recepcionista',  2800.00, '2020-07-15'),
    ('Rafael Souza Mendes',      '33344455566', 'Recepcionista',  2800.00, '2021-02-01'),
    ('Patricia Lima Barbosa',    '44455566677', 'Camareira',      2200.00, '2019-11-20'),
    ('Joao Carlos Pereira',      '55566677788', 'Concierge',      3100.00, '2022-05-08');

-- Hospedes
INSERT INTO hospede (nome, cpf, email, telefone, data_nascimento, cidade, estado) VALUES
    ('Maria Clara Santos',     '98765432100', 'maria.clara@email.com',  '49991234567', '1985-04-22', 'Chapeco',        'SC'),
    ('Paulo Roberto Alves',    '87654321099', 'paulo.alves@email.com',  '11987651234', '1978-09-10', 'Sao Paulo',      'SP'),
    ('Camila Fernandes Lima',  '76543210988', 'camila.lima@email.com',  '41992345678', '1992-12-05', 'Curitiba',       'PR'),
    ('Roberto Nascimento',     '65432109877', 'roberto.n@email.com',    '51983456789', '1965-07-30', 'Porto Alegre',   'RS'),
    ('Luciana Moraes Cardoso', '54321098766', 'luciana.mc@email.com',   '49994567890', '1990-03-18', 'Florianopolis',  'SC'),
    ('Andre Felipe Teixeira',  '43210987655', 'andre.ft@email.com',     '62985678901', '1983-11-27', 'Goiania',        'GO'),
    ('Beatriz Costa Ramos',    '32109876544', 'beatriz.cr@email.com',   '21996789012', '1997-06-14', 'Rio de Janeiro', 'RJ'),
    ('Carlos Eduardo Martins', '21098765433', 'carlos.em@email.com',    '49987890123', '1975-02-08', 'Sao Miguel',     'SC');

-- Servicos
INSERT INTO servico (nome, descricao, preco, categoria) VALUES
    ('Cafe da manha',      'Buffet completo servido das 6h as 10h',              35.00, 'RESTAURANTE'),
    ('Almoco',             'Prato executivo no restaurante do hotel',             65.00, 'RESTAURANTE'),
    ('Jantar',             'Menu completo com entrada, prato e sobremesa',        85.00, 'RESTAURANTE'),
    ('Massagem relaxante', 'Sessao de 60 minutos com aromaterapia',             180.00, 'SPA'),
    ('Hidroterapia',       'Circuito de hidroterapia por pessoa',                 90.00, 'SPA'),
    ('Lavagem de roupa',   'Lavagem e secagem por peca',                          25.00, 'LAVANDERIA'),
    ('Lavagem e passagem', 'Lavagem, secagem e passagem por peca',                35.00, 'LAVANDERIA'),
    ('Transfer aeroporto', 'Traslado hotel-aeroporto em veiculo privativo',      120.00, 'TRANSPORTE'),
    ('Aluguel de bicicleta','Bicicleta por periodo de 4 horas',                   40.00, 'OUTROS'),
    ('Estacionamento',     'Vaga coberta por diaria',                             30.00, 'OUTROS');

-- Reservas
INSERT INTO reserva (hospede_id, quarto_id, funcionario_id, data_checkin_previsto, data_checkout_previsto, status, valor_total)
VALUES
    (1, 3,  2, '2026-05-10', '2026-05-14', 'CONCLUIDA',    1120.00),
    (2, 6,  3, '2026-05-12', '2026-05-15', 'CONCLUIDA',    1140.00),
    (3, 9,  2, '2026-05-20', '2026-05-23', 'CONCLUIDA',    1920.00),
    (4, 4,  3, '2026-05-25', '2026-05-28', 'EM_ANDAMENTO', 1000.00),
    (5, 10, 2, '2026-05-25', '2026-05-27', 'EM_ANDAMENTO',  840.00),
    (6, 7,  3, '2026-06-01', '2026-06-05', 'CONFIRMADA',   1900.00),
    (7, 11, 2, '2026-06-03', '2026-06-07', 'CONFIRMADA',   4000.00),
    (8, 1,  3, '2026-06-10', '2026-06-12', 'CONFIRMADA',    420.00),
    (1, 5,  2, '2026-06-15', '2026-06-18', 'CONFIRMADA',   1000.00),
    (2, 3,  3, '2026-04-05', '2026-04-07', 'CONCLUIDA',     620.00);

-- Atualizando check-ins e checkouts reais das reservas concluidas
UPDATE reserva SET data_checkin_real = '2026-05-10 14:30:00', data_checkout_real = '2026-05-14 11:00:00' WHERE id = 1;
UPDATE reserva SET data_checkin_real = '2026-05-12 15:00:00', data_checkout_real = '2026-05-15 10:45:00' WHERE id = 2;
UPDATE reserva SET data_checkin_real = '2026-05-20 13:20:00', data_checkout_real = '2026-05-23 11:00:00' WHERE id = 3;
UPDATE reserva SET data_checkin_real = '2026-04-05 16:00:00', data_checkout_real = '2026-04-07 10:00:00' WHERE id = 10;

-- Consumo de servicos
INSERT INTO consumo_servico (reserva_id, servico_id, funcionario_id, quantidade, valor_unitario, data_consumo) VALUES
    (1,  1, 4, 4,  35.00, '2026-05-11 08:00:00'),
    (1,  4, 4, 1, 180.00, '2026-05-12 15:00:00'),
    (1,  7, 4, 3,  35.00, '2026-05-13 10:00:00'),
    (2,  1, 5, 3,  35.00, '2026-05-13 08:30:00'),
    (2,  3, 5, 1,  85.00, '2026-05-13 20:00:00'),
    (2,  8, 5, 1, 120.00, '2026-05-15 09:30:00'),
    (3,  1, 4, 3,  35.00, '2026-05-21 08:00:00'),
    (3,  4, 4, 2, 180.00, '2026-05-21 16:00:00'),
    (3,  5, 4, 2,  90.00, '2026-05-22 14:00:00'),
    (4,  1, 5, 1,  35.00, '2026-05-26 08:00:00'),
    (4,  9, 5, 2,  40.00, '2026-05-26 10:00:00'),
    (5,  2, 4, 1,  65.00, '2026-05-26 13:00:00'),
    (10, 1, 4, 2,  35.00, '2026-04-06 08:15:00'),
    (10, 6, 4, 5,  25.00, '2026-04-06 18:00:00');

-- Pagamentos
INSERT INTO pagamento (reserva_id, data_pagamento, valor, forma_pagamento, status) VALUES
    (1,  '2026-05-14 11:00:00', 1120.00, 'CREDITO',  'PAGO'),
    (2,  '2026-05-15 10:45:00',  900.00, 'PIX',      'PAGO'),
    (2,  '2026-05-15 11:00:00',  240.00, 'DEBITO',   'PAGO'),
    (3,  '2026-05-23 11:00:00', 1920.00, 'PIX',      'PAGO'),
    (4,  '2026-05-28 00:00:00', 1000.00, 'CREDITO',  'PENDENTE'),
    (5,  '2026-05-27 00:00:00',  840.00, 'PIX',      'PENDENTE'),
    (10, '2026-04-07 10:00:00',  620.00, 'DINHEIRO', 'PAGO');
