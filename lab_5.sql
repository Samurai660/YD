-- 1.Склады вина где остаток более 300 бутылок
select w.name as "склад", sum(s.qty) as "всего бутылок"
from warehouse w
join stock s on s.warehouse_warehouse_id = w.warehouse_id
group by w.warehouse_id, w.name
having sum(s.qty) > 300;

-- 2.Вино с минимальной ценой от производителя
select name, producer_price
from wine_type
where producer_price = (select min(producer_price) from wine_type);

-- 3.Вина, которые ни разу не продавались 
select name, grape
from wine_type
where wine_type_id not in (select wine_type_wine_type_id from sale);

-- 4.Выручка виноградников 
select v.name as "виноградник", sum(s.qty * s.price) as "выручка"
from sale s 
join wine_type w on s.wine_type_wine_type_id = w.wine_type_id
join vineyard v on w.vineyard_vineyard_id = v.vineyard_id
group by v.vineyard_id, v.name
order by "выручка" desc;

-- 5.Кол-во видов вина у каждого виноградника
select v.name as "виноградник", count(w.wine_type_id) as "кол-во видов"
from vineyard v
join wine_type w on w.vineyard_vineyard_id = v.vineyard_id
group by v.vineyard_id, v.name
order by "кол-во видов" desc;

-- 6.Общая и средняя сумма продажи
select sum(qty * price) as "общая выручка",
		round(avg(qty * price), 2) as "средняя сумма продажи"
from sale;

-- 7.кол-во бутылок каждого вина на складах 
select w.name as "склад", t.name as "вино", s.qty as "кол-во"
from stock s
join warehouse w on s.warehouse_warehouse_id = w.warehouse_id
join wine_type t on s.wine_type_wine_type_id = t.wine_type_id
order by w.name, s.qty desc;

-- 8.Выдержка вин более 12 мес.
select name, grape, aging_month
from wine_type
where aging_month > 12
order by aging_month desc;

-- 9.Выручка у каждого магазина
select sh.name as "магазин", sum(s.qty * s.price) as "выручка"
from shop sh
join sale s on s.shop_shop_id = sh.shop_id
group by sh.shop_id, sh.name
order by "выручка" desc;

-- 10.Кол-во сотрудников в каждом магазине
select v.name as "виноградники", count(s.staff_id) as "сотрудники"
from vineyard v
left join staff s on s.vineyard_vineyard_id = v.vineyard_id
group by v.vineyard_id, v.name
order by "сотрудники" desc;
 
