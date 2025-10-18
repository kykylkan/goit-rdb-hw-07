
-- 1 Витягнути рік, місяць, день
SELECT
  o.id,
  o.`date` AS original_date,
  YEAR(o.`date`)  AS year_part,
  MONTH(o.`date`) AS month_part,
  DAY(o.`date`)   AS day_part
FROM orders AS o;

-- 2 Додати один день
SELECT
  o.id,
  o.`date` AS original_date,
  DATE_ADD(o.`date`, INTERVAL 1 DAY) AS date_plus_1_day
FROM orders AS o;

-- 3 Unix timestamp
SELECT
  o.id,
  o.`date` AS original_date,
  UNIX_TIMESTAMP(o.`date`) AS unix_timestamp
FROM orders AS o;

-- 4 Кількість рядків у діапазоні дат
SELECT
  COUNT(*) AS rows_in_range
FROM orders AS o
WHERE o.`date` BETWEEN '1996-07-10 00:00:00' AND '1996-10-08 00:00:00';

-- 5 JSON об’єкт {"id": <id>, "date": <date>}
SELECT
  o.id,
  o.`date`,
  JSON_OBJECT('id', o.id, 'date', o.`date`) AS json_data
FROM orders AS o;
