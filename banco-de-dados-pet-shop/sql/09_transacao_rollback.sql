START TRANSACTION;
INSERT INTO pet_shop.compra
    (id_cliente, id_funcionario, nota_fiscal, data_compra, status_pagamento, valor)
    VALUES (1, 1, 'NF-RA3-2026-032', NOW(), 'Pago', 32.90);
SET @id_compra_falha = LAST_INSERT_ID();
INSERT INTO pet_shop.compra_produto
    (id_compra, id_produto, id_pet, id_fornecedor, quantidade, preco_unitario)
    VALUES (@id_compra_falha, 9999, 1, 1, 1, 32.90);
ROLLBACK;
