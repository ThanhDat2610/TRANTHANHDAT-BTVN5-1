-- Tạo bảng teachers
create table teachers (
    id int primary key,
    full_name nvarchar(100),
    salary float
);

-- Tạo bảng courses
create table courses (
    id int primary key,
    course_name nvarchar(100),
    teacher_id int null,
    credits int,
    tuition_fee float,
    foreign key (teacher_id) references teachers(id)
);

-- Tạo bảng students
create table students (
    id int primary key,
    full_name nvarchar(100),
    date_of_birth date,
    gender nvarchar(10)
);

-- Tạo bảng enrollments
create table enrollments (
    id int primary key,
    student_id int,
    course_id int,
    date date,
    score float null,
    foreign key (student_id) references students(id),
    foreign key (course_id) references courses(id)
);

-- Insert teachers
insert into teachers values
(1, N'Nguyễn Văn A IT', 10000000),
(2, N'Trần Thị B Marketing', 9000000),
(3, N'Lê Văn C IT', 11000000);

-- Insert courses
insert into courses values
(1, N'Lập trình C', 1, 3, 2000000),
(2, N'Cơ sở dữ liệu', 1, 3, 2500000),
(3, N'Marketing căn bản', 2, 2, 1800000),
(4, N'Thiết kế web', 3, 3, 2200000),
(5, N'Phân tích dữ liệu', 3, 3, 2600000),
(6, N'Kỹ năng mềm', null, 2, 1500000);

-- Insert students
insert into students values
(1, N'Nguyễn Văn D', '2003-01-01', N'Nam'),
(2, N'Trần Thị E', '2002-02-02', N'Nữ'),
(3, N'Lê Văn F', '2003-03-03', N'Nam'),
(4, N'Phạm Thị G', '2002-04-04', N'Nữ'),
(5, N'Hoàng Văn H', '2003-05-05', N'Nam'),
(6, N'Đặng Thị I', '2002-06-06', N'Nữ'),
(7, N'Bùi Văn K', '2003-07-07', N'Nam'),
(8, N'Vũ Thị L', '2002-08-08', N'Nữ'),
(9, N'Ngô Văn M', '2003-09-09', N'Nam'),
(10, N'Lý Thị N', '2002-10-10', N'Nữ');

-- Insert enrollments
insert into enrollments values
(1,1,1,'2024-01-01',8),
(2,2,1,'2024-01-01',7),
(3,3,2,'2024-01-02',9),
(4,4,2,'2024-01-02',6),
(5,5,3,'2024-01-03',7),
(6,6,3,'2024-01-03',8),
(7,7,4,'2024-01-04',9),
(8,8,4,'2024-01-04',null),
(9,9,5,'2024-01-05',6),
(10,10,5,'2024-01-05',7),
(11,1,3,'2024-01-06',8),
(12,2,4,'2024-01-06',9),
(13,3,5,'2024-01-07',null),
(14,4,1,'2024-01-07',7),
(15,5,2,'2024-01-08',8);

-- Update salary cho giáo viên IT
update teachers
set salary = salary * 1.1
where full_name like N'%IT%';