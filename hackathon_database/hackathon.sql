create database hotel;
use hotel;

create table Guests(
	guest_id varchar(5) primary key not null,
    full_name varchar(100) not null,
    email varchar(100) unique not null,
    phone varchar(100) not null unique
);

create table RoomTypes(
	type_id varchar(5) primary key not null,
    type_name varchar(100) not null unique
);

create table Rooms(
	room_id varchar(5) primary key not null,
    room_name varchar(100) not null unique,
    type_id varchar(5),
    foreign key(type_id) references RoomTypes(type_id),
    price_per_night decimal(10,2) not null,
    capacity int not null
);

create table Reservations(
	reservations_id int primary key not null auto_increment,
    guest_id varchar(5) not null,
    foreign key (guest_id) references Guests(guest_id),
    room_id varchar(5) not null,
    foreign key (room_id) references Rooms(room_id),
    status varchar(20),
    check_in_date date not null
);

insert into Guests (guest_id , full_name , email , phone)
values
('G01', 'Lê Văn Tám' , 'tam.lv@gmail.com' , '0901111111'),
('G02', 'Bùi Thị Lan' , 'lan.bt@gmail.com' , '0902222222'),
('G03', 'Đỗ Hữu Trọng' , 'trong.dh@gmail.com' , '0903333333'),
('G04', 'Lý Thanh Hà' , 'ha.lt@gmail.com' , '0904444444'),
('G05' , 'Trương Vĩnh Ký' , 'ky.tv@gmail.com' , '0905555555');

insert into RoomTypes(type_id , type_name)
values
('T01' , 'Standard'),
('T02' , 'Superior'),
('T03' , 'Deluxe'),
('T04' , 'Suite');

insert into Rooms(room_id , room_name , type_id , price_per_night , capacity)
values
('R01' , 'Phòng 101' , 'T01' , '500000.00' , '2'),
('R02' , 'Phòng 102' , 'T01' , '500000.00' , '2'),
('R03' , 'Phòng 201' , 'T02' , '800000.00' , '2'),
('R04' , 'Phòng 301' , 'T03' , '1200000.00' , '3'),
('R05' , 'Phòng 401' , 'T04' , '2500000.00' , '4');

insert into Reservations(reservations_id , guest_id , room_id , status , check_in_date)
values
('1' , 'G01' , 'R01' , 'Booked' , '2025-10-01'), 
('2' , 'G02' , 'R03' , 'Checked_in' , '2025-10-02'), 
('3' , 'G03' , 'R02' , 'Checked_in' , '2025-10-03'), 
('4' , 'G04' , 'R05' , 'Cancelled' , '2025-10-04'), 
('5' , 'G05' , 'R01' , 'Booked' , '2025-10-05');

-- Phòng 401 vừa được nâng cấp, hãy tăng capacity thêm 2 người và tăng price_per_night lên 5%
update Rooms
set price_per_night = price_per_night*1.05,
capacity = capacity + 2
where room_name = 'Phòng 401';

-- Cập nhật số điện thoại của khách hàng có guest_id = G03 thành 099999999
update Guests
set phone = '099999999'
where guest_id = 'G03';

-- Xóa tất cả các bản ghi đặt phòng trong bảng Reservations có trạng thái là Cancelled và có ngày check-in trước ngày 2025-10-03
delete from Reservations
where status = 'Cancelled'
and check_in_date > '2025-10-03';

-- Liệt kê các phòng gồm room_id,room_name,price_per_night có giá mỗi đêm từ 800000 đến 2000000 và có sức chứa capacity>2
select room_id , room_name , price_per_night
from Rooms;

-- Lấy thông tin full_name , email của những khách hàng có họ là 'Lê'
select full_name, email
from Guests
where full_name Like 'Lê%';

-- Hiển thị danh sách các lượt đặt phòng gồm reservations_id , guest_id , check_in_date.Sắp xếp theo check_in_date giảm dần
select reservations_id , guest_id , check_in_date
from Reservations;






