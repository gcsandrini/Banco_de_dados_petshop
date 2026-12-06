USE pet_shop;

CREATE VIEW vw_valorizacao_estoque AS
SELECT nome, quantidade_estoque, preco, SUM(preco * quantidade_estoque) AS valor_total
FROM produto
GROUP BY nome, id_produto, quantidade_estoque, preco;

SELECT * FROM vw_valorizacao_estoque;

CREATE VIEW vw_resumo_compras AS
SELECT
    c.nota_fiscal,
    c.data_compra,
    pc.nome AS nome_cliente,
    pf.nome AS nome_funcionario,
    c.status_pagamento,
    c.valor
FROM compra c
JOIN cliente cl ON cl.id_cliente = c.id_cliente
JOIN pessoa pc ON pc.id_pessoa = cl.id_pessoa
JOIN funcionario f ON f.id_funcionario = c.id_funcionario
JOIN pessoa pf ON pf.id_pessoa = f.id_pessoa;

SELECT * FROM vw_resumo_compras;

CREATE VIEW vw_desempenho_funcionarios AS
SELECT
    p.nome AS nome_funcionario,
    COUNT(a.id_servico) AS servicos_realizados,
    ROUND(AVG(a.avaliacao), 2) AS media_avaliacoes,
    COALESCE(SUM(a.preco_praticado), 0) AS valor_total
FROM funcionario f
JOIN pessoa p ON p.id_pessoa = f.id_pessoa
LEFT JOIN agendamento_servico a
    ON a.id_funcionario = f.id_funcionario
    AND a.status_servico = 'Realizado'
GROUP BY f.id_funcionario, p.nome;

SELECT * FROM vw_desempenho_funcionarios;

CREATE VIEW vw_recorrencia_clientes AS
SELECT
    p.nome AS cliente,
    p.telefone,
    COUNT(DISTINCT cp.id_pet) AS quantidade_pets,
    COUNT(DISTINCT a.id_agendamento) AS quantidade_agendamentos,
    MAX(a.data_agendamento) AS agendamento_mais_recente
FROM cliente c
INNER JOIN pessoa p ON c.id_pessoa = p.id_pessoa
LEFT JOIN cliente_pet cp ON c.id_cliente = cp.id_cliente
LEFT JOIN agendamento a ON cp.id_pet = a.id_pet
GROUP BY c.id_cliente, p.nome, p.telefone;

SELECT * FROM vw_recorrencia_clientes;

CREATE VIEW vw_comparacao_precos AS
SELECT
    s.descricao AS nome_servico,
    s.preco AS preco_atual,
    COUNT(a.id_agendamento) AS vezes_realizado,
    ROUND(AVG(a.preco_praticado), 2) AS preco_medio_praticado,
    ROUND(s.preco - AVG(a.preco_praticado), 2) AS diferenca_preco
FROM servico s
LEFT JOIN agendamento_servico a
    ON a.id_servico = s.id_servico
    AND a.status_servico = 'Realizado'
GROUP BY s.id_servico, s.descricao, s.preco;

SELECT * FROM vw_comparacao_precos;
