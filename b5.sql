create database b5ss10;
use b5ss10;

create table Records_North (
	ID  int primary key auto_increment,
    Patient_Name varchar(100) not null,
    Diagnosis varchar(50), 
    Dates date 
);

create table Records_South  (
	ID  int primary key auto_increment,
    Patient_Name varchar(100) not null,
    Diagnosis varchar(50), 
    Dates date 
);

INSERT INTO Records_North (Patient_Name, Diagnosis, Dates)
VALUES
('Nguyen Van A', 'Flu', '2026-01-10'),
('Tran Thi B', 'Diabetes', '2026-02-15'),
('Le Van C', 'Hypertension', '2026-03-20'),
('Pham Thi D', 'Asthma', '2026-04-05'),
('Hoang Van E', 'Covid-19', '2026-05-01');

INSERT INTO Records_South (Patient_Name, Diagnosis, Dates)
VALUES
('Nguyen Van A', 'Flu', '2026-01-12'),
('Tran Thi G', 'Heart Disease', '2026-02-18'),
('Le Van H', 'Diabetes', '2026-03-22'),
('Pham Thi I', 'Migraine', '2026-04-10'),
('Hoang Van K', 'Covid-19', '2026-05-03');

create view National_Record_View  as

select 
ID, Patient_Name, Diagnosis, Dates, 'North'as Branch_Name  from Records_North 
UNION ALL
select 
ID, Patient_Name, Diagnosis, Dates ,'South'as Branch_Name
from Records_South;

select * from National_Record_View;
		
-- Khi bệnh nhân có cùng ID ở hai chi nhánh,
--  VIEW sử dụng UNION ALL sẽ hiển thị cả hai bản ghi, 
--  do đó không làm mất dữ liệu. Tuy nhiên, VIEW không xử lý xung đột dữ liệu nên có thể gây trùng lặp thông tin và sai lệch khi phân tích nếu không có cơ chế kiểm soát ở tầng dữ liệu gốc.
-- Nếu như chi sử dụng union thì nó sẽ bị xóa đi một bản , my sql không bt chọn bản này nên khiến bị không toàn vẹn dữ liệu , dễ gây sai lệch .