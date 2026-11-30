```mermaid
erDiagram
    CLIENTE ||--o{ FILA_ESPERA : "entra_em"
    CLIENTE ||--o{ RESERVA : "faz"
    FUNCIONARIO ||--o{ RESERVA : "gerencia"
    PACOTE ||--o{ RESERVA : "usa"
    PACOTE ||--|{ PACOTE_SERVICO : "contem"
    SERVICO ||--o{ PACOTE_SERVICO : "compoe"
    SERVICO ||--o{ FILA_ESPERA : "aguarda"
    RESERVA ||--|{ RESERVA_SERVICO : "inclui"
    SERVICO ||--o{ RESERVA_SERVICO : "referencia"
    RESERVA ||--o{ PAGAMENTO : "gera"

    CLIENTE {
        int id_cliente PK
        varchar nome
        varchar email
        varchar telefone
        varchar cpf
        decimal saldo_credito
        date data_cadastro
    }

    FUNCIONARIO {
        int id_funcionario PK
        varchar nome
        varchar especialidade
        varchar telefone
        varchar email
        varchar status
    }

    SERVICO {
        int id_servico PK
        varchar nome
        text descricao
        int duracao_minutos
        decimal preco
        varchar status
        varchar especialidade_requerida
    }

    PACOTE {
        int id_pacote PK
        varchar nome
        text descricao
        decimal preco_total
        decimal desconto_percentual
    }

    PACOTE_SERVICO {
        int id_pacote PK, FK
        int id_servico PK, FK
    }

    FILA_ESPERA {
        int id_fila PK
        int id_cliente FK
        int id_servico FK
        datetime data_hora_entrada
        varchar status
    }

    RESERVA {
        int id_reserva PK
        int id_cliente FK
        int id_funcionario FK
        int id_pacote FK
        datetime data_hora_inicio
        datetime data_hora_fim
        varchar status
        decimal valor_total
        varchar tipo
        datetime data_criacao
    }

    RESERVA_SERVICO {
        int id_reserva PK, FK
        int id_servico PK, FK
        int duracao
    }

    PAGAMENTO {
        int id_pagamento PK
        int id_reserva FK
        decimal valor
        varchar forma_pagamento
        varchar status
        datetime data_pagamento
    }
```
