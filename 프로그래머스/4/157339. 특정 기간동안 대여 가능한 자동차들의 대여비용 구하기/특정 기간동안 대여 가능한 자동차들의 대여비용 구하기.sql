-- 코드를 입력하세요
# 자동차 종류가 IN ('세단', 'SUV') -> clear
# 2022-11-01 부터 2022-11-30 까지 대여 가능해야함 
# 30일간 대여 그램익이 50-200만원 사이. 
#  CAR_RENTAL_COMPANY_DISCOUNT_PLAN rent


select car.car_id as CAR_ID, car.car_type as CAR_TYPE, 30 * daily_fee * (100 - rent.discount_rate) / 100 as FEE
from CAR_RENTAL_COMPANY_DISCOUNT_PLAN rent, (
    SELECT c.car_id, c.car_type, c.daily_fee, c.options
    FROM CAR_RENTAL_COMPANY_CAR c
    LEFT JOIN CAR_RENTAL_COMPANY_RENTAL_HISTORY c_his
    ON c.car_id = c_his.car_id
    AND c_his.start_date <= '2022-11-30'
    AND c_his.end_date >= '2022-11-01'
    WHERE c.car_type IN ('세단', 'SUV')
    AND c_his.car_id IS NULL # 아예 예약이 없어서 null일 수 있음.
    group by c.car_id
) as car
where car.car_type = rent.car_type
and rent.duration_type = '30일 이상'
and (30 * car.daily_fee * (100 - rent.discount_rate) / 100 >= 500000 and 30 * car.daily_fee * (100 - rent.discount_rate) / 100 < 2000000)
order by FEE desc, CAR_TYPE asc, CAR_ID desc