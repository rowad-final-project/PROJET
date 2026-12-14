CREATE DATABASE data_generated
use data_generated
select * from processed_data
select max(temperature)
from processed_data

select max(humidity)
from processed_data

select avg(temperature) as avg_temp
from processed_data

select avg(humidity) as avg_humiditty
from processed_data

select Day(timestamp) as day
from processed_data
where temperature > 40 and humidity > 70

select distinct Day(timestamp) as day,DATEPART(HOUR, timestamp) AS Hour
from processed_data
where Humidity_Alert = 'abnormal'

select Day(timestamp) as day , DATEPART(HOUR, timestamp) AS Hour
from processed_data
where temperature_status = 'Very cold'

select distinct temperature
from processed_data
where tempreture_alert = 'abnormal'


