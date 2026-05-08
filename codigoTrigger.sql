DELIMITER //

create trigger trg_baixa_estoque
after insert on tb_item_venda 
for each row
begin
	update tb_estoque
    set qt_disponivel = qt_disponivel - new.qt_item,
		dt_ultima_atualizacao = now()
	where cd_produto = new.cd_produto;
    
    insert into tb_movimentacao_estoque (cd_produto, tp_movimentacao, qt_movimentada, ds_motivo)
    values (new.cd_produto, 'Saída', new.qt_item, concat('Venda ID: ', new.cd_venda));
END //

create trigger trg_historico_preco
after update on tb_produto
for each row
begin
	if old.vl_preco_venda <> new.vl_preco_venda then
		insert into historico_preco (cd_produto, vl_preco_antigo, vl_preco_novo)
		values (new.cd_produto, old.vl_preco_venda, new.vl_preco_venda);
	end if;
END //

create trigger trg_bloqueia_exclusao_venda
before delete on tb_venda
for each row
begin
	if old.st_venda = 'Finalizada' then
		signal sqlstate '45000'
        set message_text = 'Erro: Não é permitido excluir uma venda já finalizada e processada!';
	end if;
END //

create procedure sp_abrir_venda (
	in p_cd_cliente int,
    in p_cd_funcionario int,
    out p_cd_venda_gerada int
)
begin
	insert into tb_venda (cd_cliente, cd_funcionario, dt_venda, hr_venda, st_venda)
    values (p_cd_cliente, p_cd_funcionario, curdate(), curtime(), 'Em Andamento');
    
    set p_cd_venda_gerada = last_insert_id();
END //

create procedure sp_inserir_item_venda(
	in p_cd_venda int,
    in p_cd_produto int,
    in p_qt_item int
)
begin
	declare v_preco decimal(10,2);
    
    select vl_preco_venda into v_preco from tb_produto where cd_produto = p_cd_produto;
    
    insert into tb_item_venda (cd_venda, cd_produto, qt_item, vl_unitario)
    values (p_cd_venda, p_cd_produto, p_qt_item, v_preco);
    
    update tb_venda
    set vl_total_venda = vl_total_venda + (p_qt_item * v_preco)
    where cd_venda = p_cd_venda;
END //

create procedure sp_reajustar_precos_categoria(
	in p_cd_categoria int, 
    in p_percentual decimal (5,2)
)