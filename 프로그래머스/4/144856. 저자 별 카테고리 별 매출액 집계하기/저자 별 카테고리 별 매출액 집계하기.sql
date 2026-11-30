-- 코드를 입력하세요
SELECT b.author_id as AUTHOR_ID, a.author_name as AUTHOR_NAME, b.category as CATEGORY, sum(bs.sales * b.price) as TOTAL_SALES
from book b, author a, book_sales bs
where b.author_id = a.author_id
and b.book_id = bs.book_id
and bs.sales_date like '2022-01-%'

group by b.author_id, b.category

order by b.author_id asc, b.category desc