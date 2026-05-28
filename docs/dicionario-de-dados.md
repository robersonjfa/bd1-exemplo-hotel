# Dicionario de Dados — Hotel Paraiso

---

## Tabela: `hospede`

Armazena os dados cadastrais dos hospedes do hotel.

| Coluna | Tipo | Nulo | Restricoes | Descricao |
|--------|------|------|------------|-----------|
| `id` | SERIAL | NAO | PK | Identificador unico do hospede |
| `nome` | VARCHAR(100) | NAO | NOT NULL | Nome completo do hospede |
| `cpf` | CHAR(11) | NAO | UNIQUE, NOT NULL | CPF sem formatacao (somente digitos) |
| `email` | VARCHAR(150) | SIM | — | E-mail de contato |
| `telefone` | VARCHAR(20) | SIM | — | Telefone com DDD |
| `data_nascimento` | DATE | SIM | — | Data de nascimento |
| `endereco` | VARCHAR(200) | SIM | — | Logradouro completo |
| `cidade` | VARCHAR(100) | SIM | — | Cidade de origem |
| `estado` | CHAR(2) | SIM | CHECK (2 letras maiusculas) | Sigla da UF |
| `data_cadastro` | TIMESTAMP | NAO | DEFAULT NOW() | Data e hora do cadastro |

---

## Tabela: `tipo_quarto`

Classifica os quartos disponiveis no hotel por categoria.

| Coluna | Tipo | Nulo | Restricoes | Descricao |
|--------|------|------|------------|-----------|
| `id` | SERIAL | NAO | PK | Identificador do tipo |
| `nome` | VARCHAR(50) | NAO | NOT NULL, UNIQUE | Nome do tipo (ex: Solteiro, Duplo, Suite) |
| `descricao` | TEXT | SIM | — | Descricao das comodidades |
| `capacidade` | SMALLINT | NAO | CHECK > 0 | Numero maximo de hospedes |
| `preco_diaria` | NUMERIC(10,2) | NAO | CHECK > 0 | Valor da diaria em R$ |

---

## Tabela: `quarto`

Representa cada unidade fisica de quarto do hotel.

| Coluna | Tipo | Nulo | Restricoes | Descricao |
|--------|------|------|------------|-----------|
| `id` | SERIAL | NAO | PK | Identificador do quarto |
| `numero` | CHAR(10) | NAO | NOT NULL, UNIQUE | Numero ou codigo do quarto (ex: 101, 202A) |
| `andar` | SMALLINT | NAO | CHECK > 0 | Andar onde o quarto esta localizado |
| `tipo_quarto_id` | INT | NAO | FK -> tipo_quarto.id | Categoria do quarto |
| `status` | VARCHAR(20) | NAO | CHECK (valores fixos) | Situacao atual: `DISPONIVEL`, `OCUPADO`, `MANUTENCAO`, `RESERVADO` |

---

## Tabela: `funcionario`

Cadastro dos funcionarios do hotel.

| Coluna | Tipo | Nulo | Restricoes | Descricao |
|--------|------|------|------------|-----------|
| `id` | SERIAL | NAO | PK | Identificador do funcionario |
| `nome` | VARCHAR(100) | NAO | NOT NULL | Nome completo |
| `cpf` | CHAR(11) | NAO | UNIQUE, NOT NULL | CPF sem formatacao (somente digitos) |
| `cargo` | VARCHAR(80) | NAO | NOT NULL | Cargo ou funcao exercida |
| `salario` | NUMERIC(10,2) | SIM | CHECK >= 0 | Salario mensal em R$ |
| `data_admissao` | DATE | NAO | NOT NULL | Data de contratacao |
| `data_demissao` | DATE | SIM | CHECK > data_admissao | Data de desligamento (NULL = ativo) |

---

## Tabela: `reserva`

Registra as reservas realizadas pelos hospedes.

| Coluna | Tipo | Nulo | Restricoes | Descricao |
|--------|------|------|------------|-----------|
| `id` | SERIAL | NAO | PK | Identificador da reserva |
| `hospede_id` | INT | NAO | FK -> hospede.id | Hospede responsavel |
| `quarto_id` | INT | NAO | FK -> quarto.id | Quarto reservado |
| `funcionario_id` | INT | SIM | FK -> funcionario.id | Funcionario que registrou |
| `data_reserva` | TIMESTAMP | NAO | DEFAULT NOW() | Momento do registro da reserva |
| `data_checkin_previsto` | DATE | NAO | NOT NULL | Data prevista de check-in |
| `data_checkout_previsto` | DATE | NAO | CHECK > checkin | Data prevista de check-out |
| `data_checkin_real` | TIMESTAMP | SIM | — | Momento efetivo de check-in |
| `data_checkout_real` | TIMESTAMP | SIM | — | Momento efetivo de check-out |
| `status` | VARCHAR(20) | NAO | CHECK (valores fixos) | `CONFIRMADA`, `CANCELADA`, `EM_ANDAMENTO`, `CONCLUIDA` |
| `valor_total` | NUMERIC(10,2) | SIM | CHECK >= 0 | Valor total da estadia mais servicos |
| `observacoes` | TEXT | SIM | — | Observacoes livres |

---

## Tabela: `servico`

Catalogo de servicos oferecidos pelo hotel.

| Coluna | Tipo | Nulo | Restricoes | Descricao |
|--------|------|------|------------|-----------|
| `id` | SERIAL | NAO | PK | Identificador do servico |
| `nome` | VARCHAR(100) | NAO | NOT NULL, UNIQUE | Nome do servico |
| `descricao` | TEXT | SIM | — | Descricao detalhada |
| `preco` | NUMERIC(10,2) | NAO | CHECK > 0 | Preco unitario em R$ |
| `categoria` | VARCHAR(30) | NAO | CHECK (valores fixos) | `RESTAURANTE`, `SPA`, `LAVANDERIA`, `TRANSPORTE`, `OUTROS` |

---

## Tabela: `consumo_servico`

Registra os servicos consumidos durante cada reserva.

| Coluna | Tipo | Nulo | Restricoes | Descricao |
|--------|------|------|------------|-----------|
| `id` | SERIAL | NAO | PK | Identificador do consumo |
| `reserva_id` | INT | NAO | FK -> reserva.id | Reserva vinculada |
| `servico_id` | INT | NAO | FK -> servico.id | Servico consumido |
| `funcionario_id` | INT | SIM | FK -> funcionario.id | Funcionario que registrou o consumo |
| `quantidade` | SMALLINT | NAO | CHECK > 0 | Quantidade consumida |
| `valor_unitario` | NUMERIC(10,2) | NAO | CHECK > 0 | Preco no momento do consumo |
| `data_consumo` | TIMESTAMP | NAO | DEFAULT NOW() | Data e hora do consumo |

> **Nota:** `valor_unitario` e registrado no momento do consumo para preservar o historico financeiro, independentemente de alteracoes futuras no preco do servico.

---

## Tabela: `pagamento`

Registra os pagamentos realizados por reserva.

| Coluna | Tipo | Nulo | Restricoes | Descricao |
|--------|------|------|------------|-----------|
| `id` | SERIAL | NAO | PK | Identificador do pagamento |
| `reserva_id` | INT | NAO | FK -> reserva.id | Reserva correspondente |
| `data_pagamento` | TIMESTAMP | NAO | DEFAULT NOW() | Momento do pagamento |
| `valor` | NUMERIC(10,2) | NAO | CHECK > 0 | Valor pago em R$ |
| `forma_pagamento` | VARCHAR(20) | NAO | CHECK (valores fixos) | `CREDITO`, `DEBITO`, `PIX`, `DINHEIRO`, `TRANSFERENCIA` |
| `status` | VARCHAR(20) | NAO | DEFAULT 'PENDENTE' | `PENDENTE`, `PAGO`, `ESTORNADO` |
