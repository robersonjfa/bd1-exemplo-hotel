# Diagrama Relacional — Hotel Paraíso

## Modelo Lógico Relacional

```
┌─────────────────────────────┐
│          hospedes           │
├─────────────────────────────┤
│ PK  id            SERIAL    │
│     nome          VARCHAR   │
│ UK  cpf           CHAR(11)  │
│     email         VARCHAR   │
│     telefone      VARCHAR   │
│     data_nascimento DATE    │
│     endereco      VARCHAR   │
│     cidade        VARCHAR   │
│     estado        CHAR(2)   │
│     data_cadastro TIMESTAMP │
└────────────┬────────────────┘
             │ 1
             │
             │ N
┌────────────┴────────────────────────────────┐
│                  reservas                    │
├──────────────────────────────────────────────┤
│ PK  id                    SERIAL             │
│ FK  hospede_id            INT → hospedes.id  │
│ FK  quarto_id             INT → quartos.id   │
│ FK  funcionario_id        INT → funcionarios.id │
│     data_reserva          TIMESTAMP          │
│     data_checkin_previsto DATE               │
│     data_checkout_previsto DATE              │
│     data_checkin_real     TIMESTAMP          │
│     data_checkout_real    TIMESTAMP          │
│     status    VARCHAR  (CONFIRMADA|CANCELADA │
│                         EM_ANDAMENTO|CONCLUIDA)│
│     valor_total           NUMERIC(10,2)      │
│     observacoes           TEXT               │
└──────┬─────────────────────┬────────────────-┘
       │ 1                   │ 1
       │                     │
       │ N                   │ N
┌──────┴──────────────┐  ┌───┴──────────────────┐
│  consumo_servicos   │  │      pagamentos       │
├─────────────────────┤  ├──────────────────────┤
│ PK id     SERIAL    │  │ PK id       SERIAL    │
│ FK reserva_id  INT  │  │ FK reserva_id   INT   │
│ FK servico_id  INT  │  │    data_pagamento DATE│
│ FK funcionario_id INT│  │    valor   NUMERIC   │
│    quantidade  INT  │  │    forma_pagamento    │
│    valor_unitario   │  │    VARCHAR            │
│       NUMERIC       │  │    (CREDITO|DEBITO    │
│    data_consumo DATE│  │     PIX|DINHEIRO      │
└──────┬──────────────┘  │     TRANSFERENCIA)    │
       │ N               │    status VARCHAR     │
       │                 │    (PENDENTE|PAGO     │
       │ 1               │     ESTORNADO)        │
┌──────┴──────────┐      └──────────────────────┘
│    servicos     │
├─────────────────┤
│ PK id   SERIAL  │
│    nome VARCHAR │
│    descricao    │
│       TEXT      │
│    preco        │
│       NUMERIC   │
│    categoria    │
│       VARCHAR   │
└─────────────────┘

┌─────────────────────────────┐     ┌─────────────────────────────┐
│           quartos           │     │         tipo_quarto         │
├─────────────────────────────┤     ├─────────────────────────────┤
│ PK  id            SERIAL    │     │ PK  id          SERIAL      │
│     numero        CHAR(10)  │     │     nome        VARCHAR     │
│     andar         SMALLINT  │     │     descricao   TEXT        │
│ FK  tipo_quarto_id INT ─────┼─────┤     capacidade  SMALLINT    │
│     status        VARCHAR   │     │     preco_diaria NUMERIC    │
│ (DISPONIVEL|OCUPADO|        │     └─────────────────────────────┘
│  MANUTENCAO|RESERVADO)      │
└─────────────────────────────┘

┌─────────────────────────────┐
│        funcionarios         │
├─────────────────────────────┤
│ PK  id            SERIAL    │
│     nome          VARCHAR   │
│ UK  cpf           CHAR(11)  │
│     cargo         VARCHAR   │
│     salario       NUMERIC   │
│     data_admissao DATE      │
│     data_demissao DATE      │
└─────────────────────────────┘
```

## Relacionamentos e Cardinalidades

| Relacionamento | Cardinalidade | Descrição |
|----------------|---------------|-----------|
| hospedes → reservas | 1:N | Um hóspede pode ter várias reservas |
| quartos → reservas | 1:N | Um quarto pode ter várias reservas (em períodos distintos) |
| tipo_quarto → quartos | 1:N | Um tipo de quarto classifica vários quartos |
| funcionarios → reservas | 1:N | Um funcionário pode registrar várias reservas |
| reservas → consumo_servicos | 1:N | Uma reserva pode ter vários consumos de serviços |
| servicos → consumo_servicos | 1:N | Um serviço pode aparecer em vários consumos |
| reservas → pagamentos | 1:N | Uma reserva pode ter múltiplos pagamentos (parcial) |

## Normalização

O modelo está na **Terceira Forma Normal (3FN)**:

- **1FN**: todos os atributos são atômicos; não há grupos repetitivos.
- **2FN**: todas as dependências parciais foram eliminadas; cada atributo depende da chave primária completa.
- **3FN**: não há dependências transitivas; o `preco_diaria` foi isolado em `tipo_quarto`, e os valores de consumo registram `valor_unitario` no momento do consumo (evitando dependência do preço atual do serviço).
