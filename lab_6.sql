-- create or replace view wine_vineyard as
-- select w.name as wine, w.grape, w.producer_price, v.name as vineyard
-- from wine_type w
-- join vineyard v on w.vineyard_vineyard_id = v.vineyard_id;

-- select * from wine_vineyard;

create or replace view shop_revenue as
select sh.name as shop, sum(s.qty * s.price) as revenue
from shop sh
join sale s on sh.shop_id = s.shop_shop_id
group by sh.shop_id, sh.name;

-- update shop_revenue
-- set revenue = 1000;
select * from shop_revenue;

-- create or replace view staff_vineyard as 
-- select s.staff_id, s.full_name, s.specialty, s.work_hours, v.name as vineyard
-- from staff s
-- join vineyard v on s.vineyard_vineyard_id = v.vineyard_id;

-- select * from staff_vineyard;

-- update staff_vineyard
-- set work_hours = 156 
-- where staff_id = 3;


