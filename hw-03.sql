-- 1. Напишіть SQL команду, за допомогою якої можна:
-- вибрати всі стовпчики (За допомогою wildcard “*”) з таблиці products;
select *
from topic3.products;

-- вибрати тільки стовпчики name, phone з таблиці shippers,
select name, phone
from topic3.shippers;

-- 2. Напишіть SQL команду, за допомогою якої можна знайти 
-- середнє, максимальне та мінімальне значення стовпчика price таблички products,
select avg(price) as average_price, max(price) as maximum_price, min(price) as minimum_price
from topic3.products;

-- 3. Напишіть SQL команду, за допомогою якої можна обрати 
-- унікальні значення колонок category_id та price таблиці products.
-- Оберіть порядок виведення на екран за спаданням значення price та виберіть тільки 10 рядків.
select distinct category_id, price
from topic3.products
order by price desc
limit 10;

-- 4. Напишіть SQL команду, за допомогою якої можна знайти 
-- кількість продуктів (рядків), які знаходиться в цінових межах від 20 до 100
select count(*) as number_of_products
from topic3.products
where 20 < price < 100;

-- 5. Напишіть SQL команду, за допомогою якої можна знайти 
-- кількість продуктів (рядків) та середню ціну (price) у кожного постачальника (supplier_id)
select supplier_id, count(id), avg(price)
from topic3.products
group by supplier_id;