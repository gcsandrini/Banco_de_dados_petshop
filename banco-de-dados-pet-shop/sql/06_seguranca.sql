CREATE ROLE 'gerente_loja'@'localhost';
CREATE USER 'usuario_gerente'@'localhost' IDENTIFIED BY 'Trocar#Senha_G1';
GRANT SELECT ON pet_shop.vw_valorizacao_estoque TO 'gerente_loja'@'localhost';
GRANT SELECT ON pet_shop.vw_resumo_compras TO 'gerente_loja'@'localhost';
GRANT SELECT ON pet_shop.vw_desempenho_funcionarios TO 'gerente_loja'@'localhost';
GRANT SELECT ON pet_shop.vw_recorrencia_clientes TO 'gerente_loja'@'localhost';
GRANT SELECT ON pet_shop.vw_comparacao_precos TO 'gerente_loja'@'localhost';
GRANT 'gerente_loja'@'localhost' TO 'usuario_gerente'@'localhost';
SET DEFAULT ROLE 'gerente_loja'@'localhost' TO 'usuario_gerente'@'localhost';
CREATE ROLE 'caixa'@'localhost';
CREATE USER 'usuario_caixa'@'localhost' IDENTIFIED BY 'Trocar#Senha_C1';
GRANT SELECT (id_pessoa, nome, cpf_cnpj, telefone, email)
    ON pet_shop.pessoa TO 'caixa'@'localhost';
GRANT SELECT ON pet_shop.cliente TO 'caixa'@'localhost';
GRANT SELECT ON pet_shop.cliente_pet TO 'caixa'@'localhost';
GRANT SELECT ON pet_shop.pet TO 'caixa'@'localhost';
GRANT SELECT ON pet_shop.funcionario TO 'caixa'@'localhost';
GRANT SELECT ON pet_shop.produto TO 'caixa'@'localhost';
GRANT SELECT ON pet_shop.fornecedor TO 'caixa'@'localhost';
GRANT SELECT ON pet_shop.fornecedor_produto TO 'caixa'@'localhost';
GRANT SELECT ON pet_shop.servico TO 'caixa'@'localhost';
GRANT SELECT ON pet_shop.compra TO 'caixa'@'localhost';
GRANT SELECT ON pet_shop.compra_produto TO 'caixa'@'localhost';
GRANT SELECT ON pet_shop.compra_servico TO 'caixa'@'localhost';
GRANT INSERT (id_cliente, id_funcionario, nota_fiscal, data_compra, valor)
    ON pet_shop.compra TO 'caixa'@'localhost';
GRANT INSERT (id_compra, id_produto, id_pet, id_fornecedor, quantidade, preco_unitario)
    ON pet_shop.compra_produto TO 'caixa'@'localhost';
GRANT INSERT (id_compra, id_servico, id_pet, quantidade, preco_unitario)
    ON pet_shop.compra_servico TO 'caixa'@'localhost';
GRANT UPDATE (status_pagamento) ON pet_shop.compra TO 'caixa'@'localhost';
GRANT UPDATE (quantidade_estoque) ON pet_shop.produto TO 'caixa'@'localhost';
GRANT 'caixa'@'localhost' TO 'usuario_caixa'@'localhost';
SET DEFAULT ROLE 'caixa'@'localhost' TO 'usuario_caixa'@'localhost';
CREATE ROLE 'estoquista'@'localhost';
CREATE USER 'usuario_estoquista'@'localhost' IDENTIFIED BY 'Trocar#Senha_E1';
GRANT SELECT (id_pessoa, nome, telefone) ON pet_shop.pessoa TO 'estoquista'@'localhost';
GRANT SELECT ON pet_shop.fornecedor TO 'estoquista'@'localhost';
GRANT SELECT ON pet_shop.fornecedor_produto TO 'estoquista'@'localhost';
GRANT SELECT (id_produto, codigo_barras, nome, quantidade_estoque, estoque_minimo)
    ON pet_shop.produto TO 'estoquista'@'localhost';
GRANT UPDATE (quantidade_estoque, estoque_minimo)
    ON pet_shop.produto TO 'estoquista'@'localhost';
GRANT 'estoquista'@'localhost' TO 'usuario_estoquista'@'localhost';
SET DEFAULT ROLE 'estoquista'@'localhost' TO 'usuario_estoquista'@'localhost';
