# Dicionário de Dados — Hotel Paraíso

---

## Tabela: `hospedes`

Armazena os dados cadastrais dos hóspedes do hotel.

| Coluna | Tipo | Nulo | Restrições | Descrição |
|--------|------|------|------------|-----------|
| `id` | SERIAL | NÃO | PK | Identificador único do hóspede |
| `nome` | VARCHAR(100) | NÃO | NOT NULL | Nome completo do hóspede |
| `cpf` | CHAR(11) | NÃO | UNIQUE, NOT NULL | CPF sem formatação |
| `email` | VARCHAR(150) | SIM | — | E-mail de contato |
| `telefone` | VARCHAR(20) | SIM | — | Telefone com DDD |
| `data_nascimento` | DATE | SIM | — | Data de nascimento |
| `endereco` | VARCHAR(200) | SIM | — | Logradouro completo |
| `cidade` | VARCHAR(100) | SIM | — | Cidade de origem |
| `estado` | CHAR(2) | SIM | CHECK (2 letras maiúsculas) | UF |
| `data_cadastro` | TIMESTAMP | NÃO | DEFAULT NOW() | Data/hora do cadastro |

---

## Tabela: `tipo_quarto`

Classifica os quartos disponíveis no hotel por categoria.

| Coluna | Tipo | Nulo | Restrições | Descrição |
|--------|------|------|------------|-----------|
| `id` | SERIAL | NÃO | PK | Identificador do tipo |
| `nome` | VARCHAR(50) | NÃO | NOT NULL, UNIQUE | Nome do tipo (ex: Solteiro, Duplo, Suíte) |
| `descricao` | TEXT | SIM | — | Descrição das comodidades |
| `capacidade` | SMALLINT | NÃO | CHECK > 0 | Número máximo de hóspedes |
| `preco_diaria` | NUMERIC(10,2) | NÃO | CHECK > 0 | Valor da diária em R$ |

---

## Tabela: `quartos`

Representa cada unidade física de quarto do hotel.

| Coluna | Tipo | Nulo | Restrições | Descrição |
|--------|------|------|------------|-----------|
| `id` | SERIAL | NÃO | PK | Identificador do quarto |
| `numero` | CHAR(10) | NÃO | NOT NULL, UNIQUE | Número/código do quarto (ex: 101, 202A) |
| `andar` | SMALLINT | NÃO | CHECK > 0 | Andar onde o quarto está localizado |
| `tipo_quarto_id` | INT | NÃO | FK → tipo_quarto.id | Categoria do quarto |
| `status` | VARCHAR(20) | NÃO | CHECK (valores fixos) | Situação atual: `DISPONIVEL`, `OCUPADO`, `MANUTENCAO`, `RESERVADO` |

---

## Tabela: `funcionarios`

Cadastro dos funcionários do hotel.

| Coluna | Tipo | Nulo | Restrições | Descrição |
|--------|------|------|------------|-----------|
| `id` | SERIAL | NÃO | PK | Identificador do funcionário |
| `nome` | VARCHAR(100) | NÃO | NOT NULL | Nome completo |
| `cpf` | CHAR(11) | NÃO | UNIQUE, NOT NULL | CPF sem formatação |
| `cargo` | VARCHAR(80) | NÃO | NOT NULL | Cargo/função exercida |
| `salario` | NUMERIC(10,2) | SIM | CHECK ≥ 0 | Salário mensal em R$ |
| `data_admissao` | DATE | NÃO | NOT NULL | Data de contratação |
| `data_demissao` | DATE | SIM | CHECK > data_admissao | Data de desligamento (NULL = ativo) |

---

## Tabela: `reservas`

Registra as reservas realizadas pelos hóspedes.

| Coluna | Tipo | Nulo | Restrições | Descrição |
|--------|------|------|------------|-----------|
| `id` | SERIAL | NÃO | PK | Identificador da reserva |
| `hospede_id` | INT | NÃO | FK → hospedes.id | Hóspede responsável |
| `quarto_id` | INT | NÃO | FK → quartos.id | Quarto reservado |
| `funcionario_id` | INT | SIM | FK → funcionarios.id | Funcionário que registrou |
| `data_reserva` | TIMESTAMP | NÃO | DEFAULT NOW() | Momento do registro da reserva |
| `data_checkin_previsto` | DATE | NÃO | NOT NULL | Data prevista de check-in |
| `data_checkout_previsto` | DATE | NÃO | CHECK > checkin | Data prevista de check-out |
| `data_checkin_real` | TIMESTAMP | SIM | — | Momento efetivo de check-in |
| `data_checkout_real` | TIMESTAMP | SIM | — | Momento efetivo de check-out |
| `status` | VARCHAR(20) | NÃO | CHECK (valores fixos) | `CONFIRMADA`, `CANCELADA`, `EM_ANDAMENTO`, `CONCLUIDA` |
| `valor_total` | NUMERIC(10,2) | SIM | CHECK ≥ 0 | Valor total calculado da estadia + serviços |
| `observacoes` | TEXT | SIM | — | Observações livres |

---

## Tabela: `servicos`

Catálogo de serviços oferecidos pelo hotel.

| Coluna | Tipo | Nulo | Restrições | Descrição |
|--------|------|------|------------|-----------|
| `id` | SERIAL | NÃO | PK | Identificador do serviço |
| `nome` | VARCHAR(100) | NÃO | NOT NULL, UNIQUE | Nome do serviço |
| `descricao` | TEXT | SIM | — | Descrição detalhada |
| `preco` | NUMERIC(10,2) | NÃO | CHECK > 0 | Preço unitário em R$ |
| `categoria` | VARCHAR(30) | NÃO | CHECK (valores fixos) | `RESTAURANTE`, `SPA`, `LAVANDERIA`, `TRANSPORTE`, `OUTROS` |

---

## Tabela: `consumo_servicos`

Registra os serviços consumidos durante cada reserva.

| Coluna | Tipo | Nulo | Restrições | Descrição |
|--------|------|------|------------|-----------|
| `id` | SERIAL | NÃO | PK | Identificador do consumo |
| `reserva_id` | INT | NÃO | FK → reservas.id | Reserva vinculada |
| `servico_id` | INT | NÃO | FK → servicos.id | Serviço consumido |
| `funcionario_id` | INT | SIM | FK → funcionarios.id | Funcionário que registrou o consumo |
| `quantidade` | SMALLINT | NÃO | CHECK > 0 | Quantidade consumida |
| `valor_unitario` | NUMERIC(10,2) | NÃO | CHECK > 0 | Preço no momento do consumo |
| `data_consumo` | TIMESTAMP | NÃO | DEFAULT NOW() | Data/hora do consumo |

> **Nota:** `valor_unitario` é registrado no momento do consumo para preservar o histórico financeiro, independentemente de alterações futuras no preço do serviço.

---

## Tabela: `pagamentos`

Registra os pagamentos realizados por reserva.

| Coluna | Tipo | Nulo | Restrições | Descrição |
|--------|------|------|------------|-----------|
| `id` | SERIAL | NÃO | PK | Identificador do pagamento |
| `reserva_id` | INT | NÃO | FK → reservas.id | Reserva correspondente |
| `data_pagamento` | TIMESTAMP | NÃO | DEFAULT NOW() | Momento do pagamento |
| `valor` | NUMERIC(10,2) | NÃO | CHECK > 0 | Valor pago em R$ |
| `forma_pagamento` | VARCHAR(20) | NÃO | CHECK (valores fixos) | `CREDITO`, `DEBITO`, `PIX`, `DINHEIRO`, `TRANSFERENCIA` |
| `status` | VARCHAR(20) | NÃO | DEFAULT 'PENDENTE' | `PENDENTE`, `PAGO`, `ESTORNADO` |
