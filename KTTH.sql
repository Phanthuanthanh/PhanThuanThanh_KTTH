create database KTTH;
use KTTH;

create table student (
    student_id int primary key,
    full_name varchar(100) not null,
    email varchar(100) unique,
    phone varchar(15)
);

create table course ( 
    course_id int primary key,
    course_name varchar(100) not null,
    credits int check (credits > 0)
);

create table enrollment (
    student_id int,
    course_id int,
    grade decimal(4,2) default 0,
    primary key (student_id, course_id),

    foreign key (student_id) references student(student_id),
    foreign key (course_id) references course(course_id)
);

insert into student 
values
(1, 'Phan Thuan Thanh', 'thanh@gmail.com', '0901111111'),
(2, 'Nguyen Dinh Son', 'son@gmail.com', '0901111112'),
(3, 'Nguyen Duc Anh', 'anh@gmail.com', '0901111113'),
(4, 'Dinh Quang Huy', 'huy@gmail.com', '0901111114'),
(5, 'Nguyen Viet Trung', 'trung@gmail.com', '090111115');

insert into course 
values
(101, 'Cơ sở dữ liệu', 3),
(102, 'Lập trình c', 4),
(103, 'Lập trình web', 3),
(104, 'Cấu trúc dữ liệu', 4),
(105, 'Mạng máy tính', 3);

insert into enrollment 
values
(1, 101, 8.5),
(2, 103, 7.0),
(3, 102, 6.5),
(4, 104, 9.0),
(5, 105, 8.0);

update enrollment
set grade = 9.0
where student_id = 2 and course_id = 103;

select full_name'Họ và tên', email'Email', phone'Số điện thoại'
from student;

delete from course
where course_id = 101;
-- không thể xóa được đang được tham chiếu trong bảng enrollment do ràng buộc khóa ngoại (foreign key)
