START TRANSACTION;
SELECT quantidade_estoque FROM pet_shop.produto WHERE id_produto = 1 FOR UPDATE;
INSERT INTO pet_shop.compra
    (id_cliente, id_funcionario, nota_fiscal, data_compra, status_pagamento, valor)
    VALUES (1, 1, 'NF-RA3-2026-031', NOW(), 'Pago', 32.90);
SET @id_compra_ra3 = LAST_INSERT_ID();
INSERT INTO pet_shop.compra_produto
    (id_compra, id_produto, id_pet, id_fornecedor, quantidade, preco_unitario)
    VALUES (@id_compra_ra3, 1, 1, 1, 1, 32.90);
UPDATE pet_shop.produto
    SET quantidade_estoque = quantidade_estoque - 1
    WHERE id_produto = 1 AND quantidade_estoque >= 1;
SELECT ROW_COUNT() AS linhas_atualizadas;
COMMIT;
