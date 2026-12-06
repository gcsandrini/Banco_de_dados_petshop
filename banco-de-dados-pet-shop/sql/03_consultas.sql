USE pet_shop;

SELECT h.nome AS nome_cliente, h.telefone AS telefone_cliente, p.nome AS nome_pet
FROM pet p
JOIN cliente_pet a ON p.id_pet = a.id_pet
JOIN cliente c ON c.id_cliente = a.id_cliente
JOIN pessoa h ON h.id_pessoa = c.id_pessoa
WHERE p.id_pet IN (
    SELECT id_pet
    FROM cliente_pet
    GROUP BY id_pet
    HAVING COUNT(id_cliente) > 2
);

SELECT
    p.nome AS nome_fornecedor,
    pp.nome AS nome_produto,
    SUM(cp.quantidade) AS quantidade_vendida,
    SUM(cp.preco_unitario * cp.quantidade) AS receita
FROM pessoa p
JOIN fornecedor f ON f.id_pessoa = p.id_pessoa
JOIN fornecedor_produto fp ON fp.id_fornecedor = f.id_fornecedor
JOIN produto pp ON pp.id_produto = fp.id_produto
JOIN compra_produto cp ON cp.id_produto = pp.id_produto
JOIN compra c ON c.id_compra = cp.id_compra
WHERE c.status_pagamento = 'Pago'
GROUP BY f.id_fornecedor, p.nome, pp.id_produto, pp.nome;

SELECT
    a.data_agendamento,
    a.horario,
    p.nome AS nome_cliente,
    pp.nome AS nome_pet,
    s.descricao AS nome_servico
FROM pessoa p
JOIN cliente c ON c.id_pessoa = p.id_pessoa
JOIN cliente_pet cp ON cp.id_cliente = c.id_cliente
JOIN pet pp ON pp.id_pet = cp.id_pet
JOIN agendamento a ON a.id_pet = pp.id_pet
JOIN agendamento_servico aa ON aa.id_agendamento = a.id_agendamento
JOIN servico s ON s.id_servico = aa.id_servico;

SELECT
    s.descricao AS nome_servico,
    SUM(cs.quantidade) AS quantidade,
    SUM(cs.quantidade * cs.preco_unitario) AS receita,
    RANK() OVER (
    ORDER BY SUM(cs.quantidade * cs.preco_unitario) DESC
    ) AS posicao
FROM servico s
JOIN compra_servico cs ON cs.id_servico = s.id_servico
JOIN compra c ON c.id_compra = cs.id_compra
WHERE c.status_pagamento = 'Pago'
GROUP BY s.id_servico, s.descricao
ORDER BY posicao;

SELECT
    p.nome AS nome_cliente,
    (SELECT (SUM(cs.quantidade * cs.preco_unitario))
    FROM compra cc
    JOIN compra_servico cs ON cs.id_compra = cc.id_compra
    WHERE cc.id_cliente = c.id_cliente) AS gasto_servico,
    (SELECT (SUM(cp.quantidade * cp.preco_unitario))
    FROM compra cc
    JOIN compra_produto cp ON cp.id_compra = cc.id_compra
    WHERE cc.id_cliente = c.id_cliente) AS gasto_produto
FROM pessoa p
JOIN cliente c ON c.id_pessoa = p.id_pessoa;

SELECT
    nome,
    quantidade_estoque,
    estoque_minimo
FROM produto
WHERE quantidade_estoque < estoque_minimo;

SELECT
    p.nome AS nome_funcionario,
    c.nome_cargo
FROM pessoa p
JOIN funcionario f ON p.id_pessoa = f.id_pessoa
JOIN funcionario_cargo fc ON fc.id_funcionario = f.id_funcionario
JOIN cargo c ON c.id_cargo = fc.id_cargo;

SELECT
    p.nome AS nome_pet,
    s.descricao AS nome_servico,
    aa.data_realizacao
FROM pet p
JOIN agendamento a ON a.id_pet = p.id_pet
JOIN agendamento_servico aa ON aa.id_agendamento = a.id_agendamento
JOIN servico s ON s.id_servico = aa.id_servico
WHERE aa.status_servico = 'Realizado'
ORDER BY p.nome ASC;

SELECT
    p.especie AS tipo_pet,
    'Produto' AS tipo_item,
    pr.nome AS nome_item,
    SUM(cp.quantidade) AS quantidade_vendida
FROM compra_produto cp
JOIN compra c ON c.id_compra = cp.id_compra
JOIN pet p ON p.id_pet = cp.id_pet
JOIN produto pr ON pr.id_produto = cp.id_produto
WHERE c.status_pagamento = 'Pago'
GROUP BY p.especie, pr.id_produto, pr.nome
UNION ALL
SELECT
    p.especie AS tipo_pet,
    'Serviço' AS tipo_item,
    s.descricao AS nome_item,
    SUM(cs.quantidade) AS quantidade_vendida
FROM compra_servico cs
JOIN compra c ON c.id_compra = cs.id_compra
JOIN pet p ON p.id_pet = cs.id_pet
JOIN servico s ON s.id_servico = cs.id_servico
WHERE c.status_pagamento = 'Pago'
GROUP BY p.especie, s.id_servico, s.descricao
ORDER BY tipo_pet, tipo_item, quantidade_vendida DESC;

SELECT
    cc.nota_fiscal,
    p.nome AS funcionario,
    pr.nome AS produto,
    NULL AS servico,
    cc.status_pagamento
FROM compra cc
JOIN funcionario f ON f.id_funcionario = cc.id_funcionario
JOIN pessoa p ON p.id_pessoa = f.id_pessoa
JOIN compra_produto cp ON cp.id_compra = cc.id_compra
JOIN produto pr ON pr.id_produto = cp.id_produto
UNION ALL
SELECT
    cc.nota_fiscal,
    p.nome,
    NULL,
    s.descricao,
    cc.status_pagamento
FROM compra cc
JOIN funcionario f ON f.id_funcionario = cc.id_funcionario
JOIN pessoa p ON p.id_pessoa = f.id_pessoa
JOIN compra_servico cs ON cs.id_compra = cc.id_compra
JOIN servico s ON s.id_servico = cs.id_servico
ORDER BY nota_fiscal;

SELECT s.descricao, AVG(asv.avaliacao)
FROM servico s
JOIN agendamento_servico asv ON s.id_servico = asv.id_servico
GROUP BY s.descricao
HAVING AVG(asv.avaliacao) >= 4;

SELECT p.nome AS nome_cliente, SUM(cp.quantidade * cp.preco_unitario) AS total_gasto
FROM compra_produto cp
JOIN compra c ON c.id_compra = cp.id_compra
JOIN cliente cl ON cl.id_cliente = c.id_cliente
JOIN pessoa p ON p.id_pessoa = cl.id_pessoa
GROUP BY cl.id_cliente, p.nome
HAVING SUM(cp.quantidade * cp.preco_unitario) > 150.00
ORDER BY total_gasto DESC;

SELECT p.especie, COUNT(p.id_pet) AS total_pets
FROM pet p
GROUP BY p.especie
HAVING COUNT(*) > 5;

SELECT p.nome AS nome_fornecedor, SUM(pr.quantidade_estoque) AS estoque_total
FROM fornecedor f
JOIN pessoa p ON p.id_pessoa = f.id_pessoa
JOIN fornecedor_produto fp ON fp.id_fornecedor = f.id_fornecedor
JOIN produto pr ON pr.id_produto = fp.id_produto
GROUP BY f.id_fornecedor, p.nome
HAVING SUM(pr.quantidade_estoque) > 20
ORDER BY estoque_total DESC;

SELECT status_pagamento, COUNT(*) AS qtd_compras, SUM(valor) AS valor_faturado
FROM compra
GROUP BY status_pagamento
HAVING COUNT(*) > 3;

SELECT id_produto, nome, preco
FROM produto
WHERE preco > (SELECT AVG(preco) FROM produto)
ORDER BY preco DESC;

SELECT p.nome, p.especie, p.raca
FROM pet p
WHERE id_pet NOT IN (SELECT a.id_pet FROM agendamento a);

SELECT pe.nome, pe.cpf_cnpj
FROM cliente c
JOIN pessoa pe ON pe.id_pessoa = c.id_pessoa
WHERE c.id_cliente IN (
    SELECT id_cliente
    FROM compra
    WHERE valor > (SELECT AVG(valor) FROM compra) );

SELECT pr.codigo_barras, pr.nome
FROM produto pr
WHERE pr.quantidade_estoque <= pr.estoque_minimo AND EXISTS (
    SELECT 1 FROM compra_produto cp
    WHERE cp.id_produto = pr.id_produto )
ORDER BY pr.nome;

SELECT pe.nome
FROM funcionario f
JOIN pessoa pe ON pe.id_pessoa = f.id_pessoa
WHERE f.id_funcionario IN (
    SELECT id_funcionario
    FROM funcionario_cargo
    GROUP BY id_funcionario
    HAVING COUNT(id_cargo) > 1
);
