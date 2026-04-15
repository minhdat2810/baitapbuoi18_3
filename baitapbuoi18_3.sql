CREATE DATABASE btbuoi18_1;
USE btbuoi18_1;

#1
CREATE TABLE sinhvien(
	masv char(10),
	hoten varchar(50),
	ngaysinh date,
	gioitinh bit
);

#2
CREATE TABLE lop(
	malop char(10),
	tenlop varchar(50),
	siso int,
	
	primary key(malop)
);

#3
CREATE TABLE monhoc(
	mamh char(10),
	tenmh varchar(100),
	sotinchi int
);
	
#4
DROP TABLE sinhvien;
CREATE TABLE sinhvien(
	masv char(10),
	hoten varchar(50),
	ngaysinh date,
	gioitinh bit,
	
	primary key(masv)
);

#5
CREATE TABLE khoa(
	makhoa char(10),
	tenkhoa varchar(50) not null,
	
	primary key(makhoa)
);

#6
CREATE TABLE nhanvien(
	id int auto_increment,
	hoten nvarchar(50),
	chucvu nvarchar(30),
	
	primary key(id)
);

#7
DROP TABLE sinhvien;
CREATE TABLE sinhvien(
	masv char(10),
	hoten varchar(50),
	malop char(10),
	
	primary key(masv)
);
ALTER TABLE sinhvien ADD CONSTRAINT FK_malop_sinhvien FOREIGN KEY(malop) REFERENCES lop(malop);

#8
DROP TABLE monhoc;
CREATE TABLE monhoc(
	mamh char(10),
	tenmh varchar(100),
	makhoa char(10),
	
	primary key(mamh)
);
ALTER TABLE monhoc ADD CONSTRAINT FK_makhoa_monhoc FOREIGN KEY(makhoa) REFERENCES khoa(makhoa);

#9
CREATE TABLE diem(
	masv char(10),
	mamh char(10),
	diemso float
	
);
ALTER TABLE diem ADD CONSTRAINT FK_masv_diem FOREIGN KEY(masv) REFERENCES sinhvien(masv);
ALTER TABLE diem ADD CONSTRAINT FK_mamh_diem FOREIGN KEY(mamh) REFERENCES monhoc(mamh);
S
#10
ALTER TABLE sinhvien ADD COLUMN gioitinh char(1) CHECK(gioitinh in ('M','F'));

#11
ALTER TABLE monhoc ADD COLUMN sotinchi int CHECK(sotinchi>0);

#12
CREATE TABLE users(
	userid int,
	username varchar(30) unique,
	email varchar(50) unique,
	
	primary key(userid)
);

#13
CREATE TABLE taikhoan(
	id int,
	ngaytao  date default (current_date),
	
	primary key(id)
);

#14
ALTER TABLE nhanvien ADD COLUMN luong decimal(10,2) check(luong>=0);

#15
CREATE TABLE dangky(
	masv char(10),
	mamh char(10),
	ngaydangky date,
	
	primary key(masv,mamh)
);
ALTER TABLE dangky ADD CONSTRAINT FK_masv_dangky FOREIGN KEY(masv) REFERENCES sinhvien(masv);
ALTER TABLE dangky ADD CONSTRAINT FK_mamh_dangky FOREIGN KEY(mamh) REFERENCES monhoc(mamh);

#16
CREATE TABLE chitiethoadon(
	mahd char(10),
	masp char(10),
	soluong int,
	
	primary key(mahd, masp)
);

#17
CREATE TABLE phancong(
	manhanvien char(10),
	maduan char(10),
	ngaythamgia date,
	
	primary key(manhanvien, maduan)
);

#18
ALTER TABLE sinhvien ADD COLUMN ngaysinh date CHECK(ngaysinh < '2026-03-27');

#19
ALTER TABLE taikhoan ADD COLUMN password varchar(50) CHECK (LENGTH(password) >= 6);

#20
CREATE TABLE sanpham(
	gia int check(gia >=1000),
	soluong int check(soluong >= 0)
	
);