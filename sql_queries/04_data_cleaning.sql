UPDATE fact_order_lines_raw
SET order_placement_date = REPLACE(order_placement_date, '-', '/');

UPDATE fact_order_lines_raw
SET order_placement_date = STR_TO_DATE(order_placement_date, '%d/%m/%Y');