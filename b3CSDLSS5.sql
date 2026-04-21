create database ss5_bt3;
use ss5_bt3;

/* dau vao:
min_trust_score (tu config he thong)
bang drivers gom:
status
trust_score
distance_km */

create table drivers (
    driver_id int auto_increment primary key,
    driver_name varchar(100),
    status varchar(20),
    trust_score int,
    distance_km float
);

insert into drivers (driver_name, status, trust_score, distance_km)
values
('tai xe a', 'available', 85, 2.0),
('tai xe b', 'available', 90, 1.5),
('tai xe c', 'busy', 95, 1.0),
('tai xe d', 'available', 70, 1.2),
('tai xe e', 'available', 88, 1.5),
('tai xe f', 'locked', 92, 0.8);

-- xu ly backend (chan bay du lieu)
/* if (min_trust_score < 0 or min_trust_score is null) then
    set min_trust_score = 80
end if*/

-- lenh sql hoan chinh:
select driver_id, driver_name, status, trust_score, distance_km
from drivers
where status = 'available'
  and trust_score >= 80
order by distance_km asc, trust_score desc;