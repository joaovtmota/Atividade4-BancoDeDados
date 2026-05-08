insert into tb_cargo (nm_cargo, ds_cargo) values
('Vendedor', 'Atendimento ao cliente e vendas diretas'),
('Gerente', 'Gestão da loja e equipe');

insert into tb_forma_pagamento (nm_forma_pagamento) values
('Cartão de Crédito'), ('PIX'), ('Dinheiro');

insert into tb_categoria (nm_categoria, ds_categoria) values
('Eletrônicos', 'Dispositivos de tecnologia e informática'),
('Acessórios', 'Cabos, capas e periféricos');

insert into tb_fornecedor (nm_razao_social, nm_fantasia) values
('Tech Corp S.A. ', 'TechCorp'),
('GigaByte Distribuidora Ltda', 'GigaDistribuidora');

insert into tb_endereco (nm_logradouro, nm_bairro, nm_cidade, nm_estado) values
('Av Ana Costa, 100', 'Gonzaga', 'Santos', 'SP'),
('Rua Carvalho de Mendonça, 200', 'Vila Belmiro', 'Santos', 'SP');

insert into tb_cliente (nm_cliente, dt_nascimento) values
('João Silva', '1990-05-15'), ('Maria Oliveira', '1985-10-22'),
('Carlos Mendes', '1995-02-10');

insert into tb_cliente_endereco (cd_cliente, cd_endereco, tp_endereco) values
(1, 1, 'Residencial'), (2, 2, 'Cormercial');

insert into tb_funcionario (cd_cargo, nm_funcionario, dt_admissao, vl_salario) values
(1, 'Pedro Alves', '2022-01-10', 2500.00), (2, 'Ana Costa', '2020-03-15', 5000.00);

insert into tb_produto (cd_categoria, cd_fornecedor, nm_produto, vl_preco_venda) values
(1,1, 'Smartphone X', 2500.00), (1,2, 'Notebook Pro', 4500.00),
(2,1, 'Cabo USB-C', 50.00);

insert into tb_estoque (cd_produto, qt_disponivel) values (1,50),(2,20),(3,100);

insert into tb_venda (cd_cliente, cd_funcionario, dt_venda, hr_venda, vl_total_venda, st_venda) values
(1,1, '2023-10-01', '14:30:00', 2550.00, 'Finalizada'),
(2,1, '2023-10-02', '10:00:00', 4500.00, 'Finalizada');

insert into tb_item_venda (cd_venda, cd_produto, qt_item, vl_unitario) values
(1,1,1, 2500.00), (1,3,1, 50.00), (2,2,1,4500.00);

insert into tb_pagamento (cd_venda, cd_forma_pagamento, vl_pago) values
(1,1,2550.00), (2,2,4500.00);