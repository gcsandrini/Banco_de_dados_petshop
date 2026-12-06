USE pet_shop;

UPDATE compra
SET status_pagamento = 'Pago'
WHERE nota_fiscal = 'NF-2026-0004';

UPDATE produto
SET quantidade_estoque = quantidade_estoque + 10
WHERE id_produto = 2;

UPDATE servico
SET preco = 50.00
WHERE id_servico = 1;

DELETE FROM funcionario_cargo
WHERE id_funcionario = 1 AND id_cargo = 8;
