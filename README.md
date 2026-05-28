# Sistema de Gerenciamento Hoteleiro — Hotel Paraíso

## Resumo do trabalho

Este projeto implementa o banco de dados relacional do **Hotel Paraíso**, um sistema fictício de gerenciamento hoteleiro desenvolvido como trabalho final da disciplina de Banco de Dados I.

O sistema controla o ciclo completo de uma hospedagem: cadastro de hóspedes e funcionários, tipos de quartos, reservas, consumo de serviços internos (restaurante, spa, lavanderia) e pagamentos. O modelo foi projetado seguindo as formas normais até a **3FN**, garantindo integridade referencial e ausência de redundâncias.

**Funcionalidades implementadas:**
- Cadastro e consulta de hóspedes e quartos
- Registro de reservas com controle de check-in/check-out
- Controle de consumo de serviços por reserva
- Registro de pagamentos por reserva
- Relatórios gerenciais: ocupação, faturamento, serviços mais consumidos e hóspedes frequentes

## Desenvolvedores

| Nome | Matrícula |
|------|-----------|
| Ana Beatriz Ferreira da Silva | 2024001 |
| Carlos Eduardo Mendonça | 2024002 |
| Juliana Ramos Pereira | 2024003 |

## Tecnologias utilizadas

| Tecnologia | Finalidade |
|------------|------------|
| PostgreSQL 16 | Sistema Gerenciador de Banco de Dados (SGBD) |
| SQL (DDL / DML) | Criação do esquema, constraints e consultas |
| dbdiagram.io | Elaboração do diagrama relacional |
| Git / GitHub | Versionamento e entrega do projeto |

---

## Estrutura do repositório

```
bd1-exemplo-hotel/
├── docs/
│   ├── diagrama-relacional.md   # Diagrama relacional (modelo lógico)
│   └── dicionario-de-dados.md  # Dicionário de dados completo
└── sql/
    ├── 01_create_database.sql   # Criação do banco de dados
    ├── 02_create_tables.sql     # Criação das tabelas e constraints
    ├── 03_indexes.sql           # Criação dos índices
    ├── 04_dados_exemplo.sql     # Dados de exemplo para testes
    └── 05_consultas.sql         # Consultas dos relatórios
```

## Como executar

1. Certifique-se de ter o PostgreSQL instalado (versão 14 ou superior).
2. Execute os scripts na ordem numérica:

```bash
psql -U postgres -f sql/01_create_database.sql
psql -U postgres -d hotel_paraiso -f sql/02_create_tables.sql
psql -U postgres -d hotel_paraiso -f sql/03_indexes.sql
psql -U postgres -d hotel_paraiso -f sql/04_dados_exemplo.sql
psql -U postgres -d hotel_paraiso -f sql/05_consultas.sql
```

---

## Diagrama relacional (visão geral)

```
hospedes ──< reservas >── quartos >── tipo_quarto
                │
                ├──< consumo_servicos >── servicos
                │
                └──< pagamentos
```

> O diagrama completo com cardinalidades e atributos está em [`docs/diagrama-relacional.md`](docs/diagrama-relacional.md).

---

*Disciplina: Banco de Dados I — Ciência da Computação — UNOESC São Miguel do Oeste — 2026/01*
