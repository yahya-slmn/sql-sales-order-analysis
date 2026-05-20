LOAD DATA LOCAL INFILE 'C:/Users/Surface/Desktop/fact_order_lines_csv.csv'
INTO TABLE fact_order_lines_raw
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;


SHOW VARIABLES LIKE 'local_infile';
SET GLOBAL local_infile = 1;


select * from fact_order_lines_raw;

