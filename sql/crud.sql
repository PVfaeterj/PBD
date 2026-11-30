-- CREATE
INSERT INTO CLIENTE (nome, email, telefone, cpf, saldo_credito, data_cadastro)
VALUES ('Mariana Silva', 'mariana@email.com', '(21) 99999-1234', '123.456.789-00', 50.00, CURRENT_DATE);

INSERT INTO SERVICO (nome, descricao, duracao_minutos, preco, status, especialidade_requerida)
VALUES ('Corte e Hidratação', 'Corte feminino com hidratação profunda', 60, 140.00, 'ATIVO', 'Cabelereiro');

INSERT INTO FILA_ESPERA (id_cliente, id_servico, data_hora_entrada, status)
VALUES (1, 1, NOW(), 'AGUARDANDO');

INSERT INTO RESERVA (id_cliente, id_funcionario, id_pacote, data_hora_inicio, data_hora_fim, status, valor_total, tipo, data_criacao)
VALUES (1, 1, NULL, '2026-12-01 14:00:00', '2026-12-01 15:00:00', 'CONFIRMADA', 140.00, 'INDIVIDUAL', NOW());

INSERT INTO RESERVA_SERVICO (id_reserva, id_servico, duracao)
VALUES (1, 1, 60);


INSERT INTO PAGAMENTO (id_reserva, valor, forma_pagamento, status, data_pagamento)
VALUES (1, 140.00, 'PIX', 'PAGO', NOW());

-- READ
SELECT 
    r.id_reserva,
    c.nome AS cliente,
    f.nome AS profissional,
    s.nome AS servico,
    r.data_hora_inicio,
    r.data_hora_fim,
    r.valor_total,
    r.status
FROM RESERVA r
INNER JOIN CLIENTE c ON r.id_cliente = c.id_cliente
INNER JOIN FUNCIONARIO f ON r.id_funcionario = f.id_funcionario
INNER JOIN RESERVA_SERVICO rs ON r.id_reserva = rs.id_reserva
INNER JOIN SERVICO s ON rs.id_servico = s.id_servico
WHERE r.status = 'CONFIRMADA'
ORDER BY r.data_hora_inicio ASC;

SELECT 
    fe.id_fila,
    c.nome AS cliente,
    s.nome AS servico_desejado,
    fe.data_hora_entrada,
    fe.status
FROM FILA_ESPERA fe
INNER JOIN CLIENTE c ON fe.id_cliente = c.id_cliente
INNER JOIN SERVICO s ON fe.id_servico = s.id_servico
WHERE fe.status = 'AGUARDANDO'
ORDER BY fe.data_hora_entrada ASC;

-- UPDATE
UPDATE RESERVA
SET status = 'CONCLUIDA'
WHERE id_reserva = 1;

UPDATE CLIENTE
SET saldo_credito = saldo_credito + 20.00
WHERE id_cliente = 1;

UPDATE FILA_ESPERA
SET status = 'ATENDIDO'
WHERE id_fila = 1;

-- DELETE
DELETE FROM PACOTE_SERVICO
WHERE id_pacote = 1 AND id_servico = 2;

DELETE FROM FILA_ESPERA
WHERE id_fila = 1 AND status = 'CANCELADO';
