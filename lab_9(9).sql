--  Уменьшение при продаже 
use kontora; 

drop trigger if exists trg_sale_after_insert;

delimiter //
create trigger trg_sale_after_insert
after insert on sale
for each row 
begin 
	declare v_warehouse_id int;
    -- ищем скалд
    select warehouse_warehouse_id into  v_warehouse_id
    from shop 
    where shop_id = new.shop_shop_id;
    
    -- уменьшение остатка на слкаде
    update stock
    set qty = qty - new.qty
    where warehouse_warehouse_id = v_warehouse_id and wine_type_wine_type_id = new.wine_type_wine_type_id;
    
end // 
delimiter ; 

select * from stock;

insert into sale (sale_date, qty, price, shop_shop_id, wine_type_wine_type_id)
values ('2025-11-20', 2, 700.00, 1, 2);

select * from stock;