create database if not exists db_sistema_vendas;
use db_sistema_vendas;

create table tb_cargo(
	cd_cargo int auto_increment primary key,
    nm_cargo varchar(50),
    ds_cargo varchar(200)
);

create table tb_forma_pagamento (
	cd_forma_pagamento int auto_increment primary key,
    nm_forma_pagamento varchar(50),
    fl_ativo boolean default true
);

create table tb_categoria (
	cd_categoria int auto_increment primary key,
    nm_categoria varchar(100) not null,
    ds_categoria varchar(255)
);

create table tb_fornecedor (
	cd_fornecedor int auto_increment primary key,
    nm_razao_social varchar(150) not null,
    nm_fantasia varchar(100),
    st_fornecedor varchar(20) default 'Ativo'
);

create table tb_endereco (
	cd_endereco int auto_increment primary key,
    nm_logradouro varchar(150) not null,
    nm_bairro varchar(100),
    nm_cidade varchar(100) not null,
    nm_estado varchar(2) not null
);

create table tb_cliente (
	cd_cliente int auto_increment primary key,
    nm_cliente varchar(150) not null,
    dt_nascimento date, 
    st_cliente varchar(20) default 'Adimplente',
    fl_ativo boolean default true
);

create table tb_cliente_endereco (
	cd_cliente int, 
    cd_endereco int,
    tp_endereco varchar(50),
    primary key (cd_cliente, cd_endereco),
    foreign key (cd_cliente) references tb_cliente(cd_cliente),
    foreign key (cd_endereco) references tb_endereco(cd_endereco)
);

create table tb_funcionario (
	cd_funcionario int auto_increment primary key,
    cd_cargo int not null,
    nm_funcionario varchar(150) not null,
    dt_admissao date not null,
    vl_salario decimal (10, 2),
    foreign key (cd_cargo) references tb_cargo(cd_cargo)
);

create table tb_produto (
	cd_produto int auto_increment primary key,
    cd_categoria int not null,
    cd_fornecedor int not null,
    nm_produto varchar(150) not null,
    vl_preco_venda decimal(10,2) not null,
    st_produto varchar(30) default 'Disponivel',
    foreign key (cd_categoria) references tb_categoria(cd_categoria),
    foreign key (cd_fornecedor) references tb_fornecedor(cd_fornecedor)
);

create table tb_historico_preco (
	cd_historico int auto_increment primary key,
    cd_produto int not null,
    vl_preco_antigo decimal(10,2),
    vl_preco_novo decimal(10,2),
    dt_alteracao datetime default current_timestamp,
    foreign key (cd_produto) references tb_produto(cd_produto)
);

create table tb_estoque (
	cd_estoque int auto_increment primary key,
    cd_produto int not null unique,
    qt_disponivel int default 0,
    dt_ultima_atualizacao datetime default current_timestamp,
    foreign key (cd_produto) references tb_produto(cd_produto)
);

create table tb_movimentacao_estoque (
	cd_movimentacao int auto_increment primary key,
    cd_produto int not null, 
    tp_movimentacao varchar(20), 
    qt_movimentacao int not null,
    dt_movimentacao datetime default current_timestamp,
    ds_motivo varchar(255),
    foreign key (cd_produto) references tb_produto(cd_produto)
);

create table tb_venda (
	cd_venda int auto_increment primary key,
    cd_cliente int not null,
    cd_funcionario int not null,
    dt_venda date not null,
    hr_venda time not null,
    vl_total_venda decimal(10,2) default 0.00,
    st_venda varchar(30) default 'Em andamento',
    foreign key (cd_cliente) references tb_cliente(cd_cliente),
    foreign key (cd_funcionario) references tb_funcionario(cd_funcionario)
);

create table tb_item_venda (
	cd_item_venda int auto_increment primary key,
    cd_venda int not null, 
    cd_produto int not null,
    qt_item int not null,
    vl_unitario decimal(10,2) not null,
    vl_subtotal decimal(10,2) generated always as (qt_item * vl_unitario) stored,
    foreign key (cd_venda) references tb_venda(cd_venda),
    foreign key (cd_produto) references tb_produto(cd_produto)
);

create table tb_pagamento (
	cd_pagamento int auto_increment primary key,
    cd_venda int not null,
    cd_forma_pagamento int not null,
    dt_pagamento datetime default current_timestamp,
    vl_pago decimal(10,2) not null, 
    st_pagamento varchar(30) default 'Concluido',
    foreign key (cd_venda) references tb_venda(cd_venda),
    foreign key (cd_forma_pagamento) references tb_forma_pagamento(cd_forma_pagamento)
);
