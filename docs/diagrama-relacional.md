# Diagrama Relacional — Hotel Paraiso

## Modelo Logico Relacional

```
+-----------------------------+
|           hospede           |
+-----------------------------+
| PK  id            SERIAL    |
|     nome          VARCHAR   |
| UK  cpf           CHAR(11)  |
|     email         VARCHAR   |
|     telefone      VARCHAR   |
|     data_nascimento DATE    |
|     endereco      VARCHAR   |
|     cidade        VARCHAR   |
|     estado        CHAR(2)   |
|     data_cadastro TIMESTAMP |
+------------+----------------+
             |
             | 1:N
             |
+------------+------------------------------------------+
|                          reserva                      |
+-------------------------------------------------------+
| PK  id                    SERIAL                      |
| FK  hospede_id            INT -> hospede.id            |
| FK  quarto_id             INT -> quarto.id             |
| FK  funcionario_id        INT -> funcionario.id        |
|     data_reserva          TIMESTAMP                   |
|     data_checkin_previsto  DATE                       |
|     data_checkout_previsto DATE                       |
|     data_checkin_real     TIMESTAMP                   |
|     data_checkout_real    TIMESTAMP                   |
|     status    VARCHAR  (CONFIRMADA | CANCELADA |      |
|                         EM_ANDAMENTO | CONCLUIDA)     |
|     valor_total           NUMERIC(10,2)               |
|     observacoes           TEXT                        |
+-------+---------------------------------------+-------+
        |                                       |
        | 1:N                                   | 1:N
        |                                       |
+-------+--------------------+     +------------+----------+
|     consumo_servico        |     |         pagamento     |
+----------------------------+     +-----------------------+
| PK id          SERIAL      |     | PK id       SERIAL    |
| FK reserva_id  INT         |     | FK reserva_id   INT   |
| FK servico_id  INT         |     |    data_pagamento     |
| FK funcionario_id INT      |     |       TIMESTAMP       |
|    quantidade  SMALLINT    |     |    valor   NUMERIC    |
|    valor_unitario NUMERIC  |     |    forma_pagamento    |
|    data_consumo TIMESTAMP  |     |       VARCHAR         |
+--------+-------------------+     |    status VARCHAR     |
         |                         +-----------------------+
         | N:1
         |
+--------+---------+
|      servico     |
+------------------+
| PK id   SERIAL   |
|    nome VARCHAR  |
|    descricao TEXT|
|    preco NUMERIC |
|    categoria     |
|       VARCHAR    |
+------------------+

+-----------------------------+     +-----------------------------+
|           quarto            |     |         tipo_quarto         |
+-----------------------------+     +-----------------------------+
| PK  id            SERIAL    |     | PK  id          SERIAL      |
|     numero        CHAR(10)  |     |     nome        VARCHAR     |
|     andar         SMALLINT  |     |     descricao   TEXT        |
| FK  tipo_quarto_id INT -----+---->|     capacidade  SMALLINT    |
|     status        VARCHAR   |     |     preco_diaria NUMERIC    |
| (DISPONIVEL | OCUPADO |     |     +-----------------------------+
|  MANUTENCAO | RESERVADO)    |
+-----------------------------+

+-----------------------------+
|        funcionario          |
+-----------------------------+
| PK  id            SERIAL    |
|     nome          VARCHAR   |
| UK  cpf           CHAR(11)  |
|     cargo         VARCHAR   |
|     salario       NUMERIC   |
|     data_admissao DATE      |
|     data_demissao DATE      |
+-----------------------------+
```

## Relacionamentos e Cardinalidades

| Relacionamento | Cardinalidade | Descricao |
|----------------|---------------|-----------|
| hospede -> reserva | 1:N | Um hospede pode ter varias reservas |
| quarto -> reserva | 1:N | Um quarto pode ter varias reservas em periodos distintos |
| tipo_quarto -> quarto | 1:N | Um tipo de quarto classifica varios quartos |
| funcionario -> reserva | 1:N | Um funcionario pode registrar varias reservas |
| reserva -> consumo_servico | 1:N | Uma reserva pode ter varios consumos de servicos |
| servico -> consumo_servico | 1:N | Um servico pode aparecer em varios consumos |
| reserva -> pagamento | 1:N | Uma reserva pode ter multiplos pagamentos parciais |
| funcionario -> consumo_servico | 1:N | Um funcionario pode registrar varios consumos |

## Normalizacao

O modelo esta na **Terceira Forma Normal (3FN)**:

- **1FN**: todos os atributos sao atomicos; nao ha grupos repetitivos.
- **2FN**: todas as dependencias parciais foram eliminadas; cada atributo depende da chave primaria completa.
- **3FN**: nao ha dependencias transitivas; o `preco_diaria` foi isolado em `tipo_quarto`, e o `valor_unitario` e registrado no momento do consumo em `consumo_servico` para evitar dependencia do preco atual de `servico`.
