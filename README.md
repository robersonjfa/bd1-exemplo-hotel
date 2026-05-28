# 🏨 Sistema de Gerenciamento Hoteleiro — Hotel Paraíso

> Trabalho Final A1 — Banco de Dados I | Ciência da Computação | UNOESC São Miguel do Oeste — 2026/01
> Professor: Roberson Junior Fernandes Alves

---

## Resumo

O **Hotel Paraíso** é um sistema fictício de gerenciamento hoteleiro desenvolvido como trabalho final da disciplina de Banco de Dados I. O projeto modela e implementa o banco de dados relacional que suporta o ciclo completo de uma hospedagem: desde o cadastro de hóspedes e quartos até o controle de reservas, consumo de serviços internos e pagamentos.

O modelo de dados foi projetado seguindo as regras de normalização até a **Terceira Forma Normal (3FN)**, garantindo integridade referencial, eliminação de redundâncias e consistência dos dados.

---

## Requisitos Funcionais

| ID | Descrição |
|----|-----------|
| RF01 | O sistema deve permitir o cadastro de hóspedes com nome, CPF, contato e endereço |
| RF02 | O sistema deve cadastrar quartos classificados por tipo (Solteiro, Duplo, Suíte) |
| RF03 | O sistema deve registrar reservas vinculando hóspede, quarto e período de estadia |
| RF04 | O sistema deve controlar o check-in e check-out real de cada reserva |
| RF05 | O sistema deve registrar o consumo de serviços (restaurante, spa, lavanderia) por reserva |
| RF06 | O sistema deve registrar pagamentos por reserva, permitindo múltiplos pagamentos parciais |
| RF07 | O sistema deve permitir consultar a taxa de ocupação dos quartos em um período |
| RF08 | O sistema deve listar as reservas por período com dados do hóspede e do quarto |
| RF09 | O sistema deve gerar ranking dos quartos mais utilizados e dos hóspedes mais frequentes |
| RF10 | O sistema deve consolidar o faturamento mensal e a receita por serviço |

## Requisitos Não Funcionais

| ID | Descrição |
|----|-----------|
| RNF01 | O banco de dados deve ser implementado em **PostgreSQL** (versão 14 ou superior) |
| RNF02 | O modelo deve estar normalizado até a **3FN** |
| RNF03 | Todos os campos obrigatórios devem ser protegidos com `NOT NULL` |
| RNF04 | CPFs devem ser armazenados somente com dígitos numéricos e validados via `CHECK` |
| RNF05 | Valores monetários devem usar o tipo `NUMERIC(10,2)` para precisão decimal |
| RNF06 | Datas de check-out devem ser sempre posteriores às datas de check-in (regra de negócio via `CHECK`) |
| RNF07 | Os status de reservas, quartos e pagamentos devem aceitar apenas valores predefinidos (`CHECK`) |
| RNF08 | Exclusões de registros pai (hóspede, quarto) não devem ser permitidas se houver reservas vinculadas (`RESTRICT`) |
| RNF09 | O histórico de preços dos serviços deve ser preservado no momento do consumo |
| RNF10 | O sistema deve suportar consultas eficientes sobre períodos de datas por meio de índices |

---

## Diagrama Entidade-Relacionamento

```mermaid
erDiagram
    HOSPEDES {
        serial   id               PK
        varchar  nome
        char     cpf              UK
        varchar  email
        varchar  telefone
        date     data_nascimento
        varchar  cidade
        char     estado
        timestamp data_cadastro
    }
    TIPO_QUARTO {
        serial   id               PK
        varchar  nome             UK
        text     descricao
        smallint capacidade
        numeric  preco_diaria
    }
    QUARTOS {
        serial   id               PK
        char     numero           UK
        smallint andar
        int      tipo_quarto_id   FK
        varchar  status
    }
    FUNCIONARIOS {
        serial   id               PK
        varchar  nome
        char     cpf              UK
        varchar  cargo
        numeric  salario
        date     data_admissao
        date     data_demissao
    }
    RESERVAS {
        serial    id                      PK
        int       hospede_id              FK
        int       quarto_id               FK
        int       funcionario_id          FK
        timestamp data_reserva
        date      data_checkin_previsto
        date      data_checkout_previsto
        timestamp data_checkin_real
        timestamp data_checkout_real
        varchar   status
        numeric   valor_total
    }
    SERVICOS {
        serial  id         PK
        varchar nome        UK
        text    descricao
        numeric preco
        varchar categoria
    }
    CONSUMO_SERVICOS {
        serial    id              PK
        int       reserva_id      FK
        int       servico_id      FK
        int       funcionario_id  FK
        smallint  quantidade
        numeric   valor_unitario
        timestamp data_consumo
    }
    PAGAMENTOS {
        serial    id               PK
        int       reserva_id       FK
        timestamp data_pagamento
        numeric   valor
        varchar   forma_pagamento
        varchar   status
    }

    HOSPEDES        ||--o{ RESERVAS          : "realiza"
    QUARTOS         ||--o{ RESERVAS          : "alocado em"
    TIPO_QUARTO     ||--o{ QUARTOS           : "classifica"
    FUNCIONARIOS    ||--o{ RESERVAS          : "registra"
    RESERVAS        ||--o{ CONSUMO_SERVICOS  : "gera"
    SERVICOS        ||--o{ CONSUMO_SERVICOS  : "incluído em"
    RESERVAS        ||--o{ PAGAMENTOS        : "gera"
    FUNCIONARIOS    ||--o{ CONSUMO_SERVICOS  : "registra"
```

> O modelo lógico detalhado com justificativas de normalização está em [`docs/diagrama-relacional.md`](docs/diagrama-relacional.md).

---

## Tecnologias utilizadas

| Tecnologia | Finalidade |
|------------|------------|
| PostgreSQL 16 | Sistema Gerenciador de Banco de Dados (SGBD) |
| SQL (DDL / DML) | Criação do esquema, constraints, índices e consultas |
| Git / GitHub | Versionamento e entrega do projeto |

---

## Estrutura do repositório

```
bd1-exemplo-hotel/
├── docs/
│   ├── diagrama-relacional.md   # Modelo lógico com cardinalidades e normalização
│   └── dicionario-de-dados.md  # Dicionário de dados completo (8 tabelas)
└── sql/
    ├── 01_create_database.sql   # Criação do banco de dados
    ├── 02_create_tables.sql     # Tabelas e constraints (PK, FK, UK, CHECK, DEFAULT)
    ├── 03_indexes.sql           # Índices para otimização de consultas
    ├── 04_dados_exemplo.sql     # Dados de exemplo para testes
    └── 05_consultas.sql         # 8 relatórios gerenciais
```

## Como executar

Pré-requisito: PostgreSQL 14 ou superior instalado.

```bash
# 1. Cria o banco de dados
psql -U postgres -f sql/01_create_database.sql

# 2. Cria as tabelas e constraints
psql -U postgres -d hotel_paraiso -f sql/02_create_tables.sql

# 3. Cria os índices
psql -U postgres -d hotel_paraiso -f sql/03_indexes.sql

# 4. Insere dados de exemplo (opcional)
psql -U postgres -d hotel_paraiso -f sql/04_dados_exemplo.sql

# 5. Executa os relatórios
psql -U postgres -d hotel_paraiso -f sql/05_consultas.sql
```

---

## Desenvolvedores

<table>
  <tr>
    <td align="center">
      <img src="https://randomuser.me/api/portraits/women/44.jpg" width="100" style="border-radius:50%"><br/>
      <strong>Ana Beatriz Ferreira da Silva</strong><br/>
      Matrícula: 2024001
    </td>
    <td align="center">
      <img src="https://randomuser.me/api/portraits/men/32.jpg" width="100" style="border-radius:50%"><br/>
      <strong>Carlos Eduardo Mendonça</strong><br/>
      Matrícula: 2024002
    </td>
    <td align="center">
      <img src="https://randomuser.me/api/portraits/women/68.jpg" width="100" style="border-radius:50%"><br/>
      <strong>Juliana Ramos Pereira</strong><br/>
      Matrícula: 2024003
    </td>
  </tr>
</table>
