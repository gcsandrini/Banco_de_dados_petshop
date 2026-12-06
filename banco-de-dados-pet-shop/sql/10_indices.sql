EXPLAIN
SELECT pe.nome AS nome_fornecedor,
    pr.nome AS nome_produto,
    SUM(cp.quantidade) AS quantidade_vendida,
    SUM(cp.quantidade * cp.preco_unitario) AS receita
FROM pet_shop.compra c
JOIN pet_shop.compra_produto cp ON cp.id_compra = c.id_compra
JOIN pet_shop.produto pr ON pr.id_produto = cp.id_produto
JOIN pet_shop.fornecedor_produto fp
    ON fp.id_fornecedor = cp.id_fornecedor
    AND fp.id_produto = cp.id_produto
JOIN pet_shop.fornecedor f ON f.id_fornecedor = fp.id_fornecedor
JOIN pet_shop.pessoa pe ON pe.id_pessoa = f.id_pessoa
WHERE c.status_pagamento = 'Pago'
    AND c.data_compra >= '2026-09-10'
    AND c.data_compra < '2026-09-17'
GROUP BY f.id_fornecedor, pe.nome, pr.id_produto, pr.nome;

CREATE INDEX idx_compra_status_data ON pet_shop.compra (status_pagamento, data_compra);
