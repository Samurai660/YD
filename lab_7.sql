-- Вина с виноградника по названию региона 
-- use kontora;

-- drop procedure if exists show_wines_by_region;

-- delimiter //
-- create procedure show_wines_by_region (v_region VARCHAR(100))
-- begin 
-- 	select w.name as wine, w.grape, w.producer_price, w.aging_month, v.name as vineyard, v.region
--     from wine_type w
--     join vineyard v on w.vineyard_vineyard_id = v.vineyard_id
--     where v.region = v_region;
-- end //
-- delimiter ;   

-- call show_wines_by_region ('Краснодарский край');

-- Распродажа самого непродаваемого вина 
drop procedure if exists clearance_wine;

delimiter //
create procedure clearance_wine (percent INT)
begin
	declare v_wine_id INT;
    
    if percent > 0 and percent < 100 then 
		select wine_type_wine_type_id into v_wine_id
        from sale 
        group by wine_type_wine_type_id
        having sum(qty) <= all (select sum(qty) from sale group by wine_type_wine_type_id);
        
        update wine_type
        set producer_price = producer_price * (100 - percent) / 100
        where wine_type_id = v_wine_id;
	end if;
end //
delimiter ; 

call clearance_wine(10);

select wine_type_id, name, producer_price from wine_type
