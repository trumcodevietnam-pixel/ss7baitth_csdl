create database company_management ;
use company_management ;

create table departments (
	dept_id int auto_increment primary key,
    dept_name varchar(100) not null,
    location varchar(100)
);

create table employees (
	emp_id int auto_increment primary key,
    first_name varchar(50) not null,
    last_name varchar(50) not null,
    salary decimal(10,2) not null,
    dept_id int,
    hire_date date,
    foreign key (dept_id) references departments(dept_id)
);

insert into departments
values (1, 'IT', 'Hanoi'),
		(2, 'Sales', 'Ho Chi Minh'),
        (3, 'HR', 'Da Nang'),
        (4, 'Marketing', 'Hanoi'),
        (5, 'Finance', 'Ho Chi Minh');

insert into employees
values ( 1, 'Anh', 'Nguyen', 1500, 1, '2023-01-10'),
		( 2, 'Bình', 'Le', 2500, 1, '2022-05-15'),
        ( 3, 'Chi', 'Tran', 1200, 2, '2024-02-20'),
        ( 4, 'Dung', 'Pham', 3000, 2, '2021-11-05'),
        ( 5, 'Giang', 'Vu', 1800, 3, '2023-08-12'),
        ( 6, 'Hoang', 'Do', 2200,NULL,'2024-01-01'),
        ( 7, 'Huong', 'Ly', 2100, 4, '2023-03-15'),
        ( 8, 'Khanh', 'Ngo', 1700, 4, '2022-12-01'),
        ( 9, 'Lan', 'Mai', 2800, 1, '2021-06-20'),
        ( 10, 'Minh', 'Phan', 1400, 5, '2024-04-10');
        
-- Câu số 6: Viết câu lệnh lấy ra first_name, last_name và salary của tất cả nhân viên, sắp xếp theo thứ tự lương giảm dần.
select first_name, last_name, salary
from employees
order by salary desc;

-- Câu số 7: Sử dụng INNER JOIN để hiển thị danh sách gồm tên nhân viên và tên phòng ban mà họ đang làm việc.

select concat( e.first_name,' ', e.last_name) as full_name, d.dept_name
from employees e
inner join departments d
on e.dept_id = d.dept_id;

-- Câu số 8: Sử dụng LEFT JOIN để hiển thị tất cả nhân viên (kể cả những người chưa có phòng ban) và tên phòng ban tương ứng của họ.
select concat( e.first_name,' ', e.last_name) as full_name, d.dept_name
from employees e
left join departments d
on e.dept_id = d.dept_id;

-- Câu số 9: Sử dụng truy vấn lồng (Subquery) với toán tử IN để tìm danh sách nhân viên làm việc tại địa điểm 'Hanoi'.
select *
from employees
where dept_id in(
	select dept_id
    from departments
    where location = 'Hanoi'
);

-- Câu số 10: Sử dụng truy vấn lồng để tìm những nhân viên có mức lương cao hơn mức lương trung bình của toàn bộ công ty.
select *
from employees
where salary > (
	select avg(salary) as avg_salary
	from employees
);

-- Câu số 11: Sử dụng truy vấn lồng để tìm những nhân viên có mức lương cao hơn mức lương trung bình của chính phòng ban mà nhân viên đó đang làm việc.
-- Câu số 11: Tìm những nhân viên có mức lương cao hơn mức lương trung bình của chính phòng ban đó.
SELECT *
FROM employees e1
WHERE salary > (
    SELECT AVG(salary)
    FROM employees e2
    WHERE e2.dept_id = e1.dept_id
);
        


