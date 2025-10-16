create database appliances;

use appliances;

create table appliances_info(
id int,
appliances_name varchar(25),
company_name varchar(25),
launch_date date,
ceo_name varchar(25)
);

desc appliances_info;

use ACTORS;
create table ACTORS_info(
id binary,
actors_name varchar(25),
actors_role varchar(25)
);
desc actors_info;

CREATE DATABASE Healthcare_System;

USE Healthcare_System;

CREATE TABLE Hospitals(
hospital_name VARCHAR(25),
hospital_id INT,
no_ofDoctors BIGINT,
hospital_code CHAR(5),
hospital_value DOUBLE,
hospital_budget LONG,
hospital_rating FLOAT,
established_year YEAR,
reg_time TIME,
reg_date DATE,
has_emergency_unit BOOLEAN
);

CREATE TABLE doctors(
doctor_id INT,
doctor_code CHAR(4),
doctor_name VARCHAR(50),
birth_year YEAR,
joining_date DATE,
joining_time TIME,
doctor_weight FLOAT,
doctor_height DOUBLE,
salary LONG,
patients_treated BIGINT,
is_consultant BOOLEAN
);

CREATE TABLE facilities(
facility_id INT,
facility_code CHAR(6),
facility_name VARCHAR(100),
maintenance_cost LONG,
capacity BIGINT,
built_year YEAR,
opening_time TIME,
opening_date DATETIME,
temperature FLOAT,
is_operational BOOLEAN
);

CREATE TABLE appointments(
appointment_id INT,
appointment_code CHAR(8),
room VARCHAR(70),
appointment_year YEAR,
appointment_time TIME,
appointment_date DATETIME,
patients_attended BIGINT,
billing_amount DOUBLE,
avg_doctor_rating FLOAT,
was_virtual BOOLEAN
);

CREATE TABLE sponsors(
sponsor_id INT,
sponsor_code CHAR(3),
sponsor_name VARCHAR(25),
contract_year YEAR,
signing_time TIME,
signing_date DATE,
investment DOUBLE,
influence_score FLOAT,
is_active BOOLEAN,
contract_value LONG
);

show databases;

use appliances;
create table fan(name varchar(25),
color varchar(20),
speed int,
material varchar(10),
type_of_fan varchar(10));
desc fandetails;
drop table fan;
rename table fan to fandetails;
alter table fandetails add fan_id int;
desc fandetails;
alter table fandetails add speed boolean;
alter table fandetails drop fan_id;
alter table fandetails modify column speed bigint;
alter table fandetails modify column fan_id int;
desc fandetails;

create table televison(name varchar(25),color varchar(25),display varchar(20),type varchar(20));
alter table televison add isSmartTv boolean;
alter table televison add price double;
alter table televison drop type;
alter table televison modify column display int;
alter table televison modify column color bigint;
alter table televison modify column name int;
desc televison;

create table laptop(brand varchar(20),model_name varchar(25),color varchar(20),price double);
alter table laptop add isScreenTouch boolean;
alter table laptop add RAM varchar(10);
alter table laptop add resolution bigint;
alter table laptop drop color;
alter table laptop modify column price float;
alter table laptop modify column ram int;
alter table laptop modify column resolution int;

desc laptop;

create table charger(brand varchar(20),capacity int(25),color varchar(20),price double);
alter table charger add isFastCharge boolean;
alter table charger add lenth double;
alter table charger drop color;
alter table charger modify column price float;
alter table charger modify column capacity double;
alter table charger modify column color int;
desc charger;
alter table charger rename column price to cost;

insert into charger values("U&I",65,"black",510.00,true);
insert into charger values("lenovo",90,"gray",680.00,true);
insert into charger values("apple",25,"gold",1000.00,false);
insert into charger values("HP",95,"black",620.00,false);
insert into charger values("dell",50,"black",200.00,false);
insert into charger values("ASUS",50,"black",200.00,1);
insert into charger values("ACER",70,"gold",150.00,1,12/05/2022);

select * from charger;

alter table charger add manufacture_date date;

create database movie;
use movie;
create table movie_info(movie_id int,
name varchar(30),
release_date date,
ticket_price float,
duration time,
language varchar(20),
rating float,
actor_name varchar(20),
producer_name varchar(20),
director_name varchar(20),
budget double,
collection double,
ott_release datetime,
no_of_screen int
);
desc movie_info;
insert into movie_info values(1,"Fast and Furious",'2020-8-20',200.00,'02:00:00',"english",4.6,"brain'o conor","universal picture","vin deisel",2000000000,400000000,'2020-02-20 01:30:00',500);
insert into movie_info values(2,"Fast and Furious 2",'2022-4-12',200.00,'02:50:00',"english",4.8,"brain'o conor","universal picture","vin deisel",2500000000,500000000,'2021-05-20 08:47:00',600);
insert into movie_info(movie_id,name,release_date,ticket_price,duration,language)values(3,"jayyammana maga","2015-06-02",70.00,"02:15:16",'kannada');
insert into movie_info(movie_id,name,release_date,ticket_price,duration,language,ott_release,director_name)values(4,"Chhavva","2015-06-02",70.00,"02:15:16",'hindi',90);

create table kannada_movie_info (
    movie_id int,
    name varchar(30),
    release_date date,
    ticket_price float,
    duration time,
    language varchar(20),
    rating float,
    actor_name varchar(20),
    producer_name varchar(20),
    director_name varchar(20),
    budget double,
    collection double,
    ott_release datetime,
    no_of_screen int
);

insert into kannada_movie_info values (1, "kgf chapter 1", '2018-12-21', 150.00, '02:35:00', "kannada", 4.9, "yash", "hombale films", "prashanth neel", 800000000, 2500000000, '2019-01-10 12:00:00', 600);
insert into kannada_movie_info values (2, "raajakumara", '2017-03-24', 120.00, '02:30:00', "kannada", 4.4, "puneeth rajkumar", "hombale films", "santhosh ananddram", 600000000, 1200000000, '2017-06-01 18:00:00', 400);
insert into kannada_movie_info values (3, "james", '2022-03-17', 130.00, '02:28:00', "kannada", 4.5, "puneeth rajkumar", "kishore productions", "chetan kumar", 500000000, 950000000, '2022-06-01 10:00:00', 350);
insert into kannada_movie_info values (4, "ugramm", '2014-02-21', 60.00, '02:10:00', "kannada", 4.3, "sri murali", "inkfinite pictures", "prashanth neel", 300000000, 700000000, '2014-07-15 12:00:00', 200);
insert into kannada_movie_info values (5, "lucia", '2013-09-06', 50.00, '02:14:00', "kannada", 4.1, "sathish neenasam", "pk productions", "pawan kumar", 10000000, 15000000, '2014-01-01 14:00:00', 150);
insert into kannada_movie_info values (6, "kirik party", '2016-12-30', 90.00, '02:45:00', "kannada", 4.6, "rakshit shetty", "paramvah studios", "rishab shetty", 20000000, 50000000, '2017-03-01 09:30:00', 250);
insert into kannada_movie_info values (7, "rama rama re", '2016-10-21', 40.00, '02:00:00', "kannada", 4.2, "nandish", "pr music box", "d satya prakash", 5000000, 15000000, '2017-01-10 11:00:00', 100);
insert into kannada_movie_info(movie_id, name, release_date, ticket_price, duration, language, ott_release, director_name)values (8, 'bangarada manushya', '1972-05-11', 10.00, '02:47:00', 'kannada', '1973-01-01 10:00:00', 'siddalingaiah');
insert into kannada_movie_info(movie_id, name, release_date, ticket_price, duration, language, ott_release, director_name)values (9, 'eradu kanasu', '1974-08-22', 12.00, '02:25:00', 'kannada', '1975-03-10 09:30:00', 'dore bhagavan');
insert into kannada_movie_info(movie_id, name, release_date, ticket_price, duration, language, ott_release, director_name)values (10, 'naagarahaavu', '1972-12-29', 10.00, '02:37:00', 'kannada', '1973-07-15 11:00:00', 'puttanna kanagal');
insert into kannada_movie_info(movie_id, name, release_date, ticket_price, duration, language, ott_release, director_name)values (11, 'shankar guru', '1978-01-12', 15.00, '02:43:00', 'kannada', '1978-10-05 10:45:00', 'v somashekhar');
insert into kannada_movie_info(movie_id, name, release_date, ticket_price, duration, language, ott_release, director_name)values (12, 'bhakta kuchela', '1961-02-24', 5.00, '02:20:00', 'kannada', '1962-01-01 09:00:00', 'h l n simha');
insert into kannada_movie_info(movie_id, name, release_date, ticket_price, duration, language, ott_release, director_name)values (13, 'gejje pooje', '1969-11-14', 8.00, '02:10:00', 'kannada', '1970-02-20 12:00:00', 'puttanna kanagal');
insert into kannada_movie_info(movie_id, name, release_date, ticket_price, duration, language, ott_release, director_name)values (14, 'kasthuri nivasa', '1971-11-15', 9.00, '02:35:00', 'kannada', '1972-03-25 15:30:00', 'dore bhagavan');
insert into kannada_movie_info(movie_id, name, release_date, ticket_price, duration, language, ott_release, director_name)values (15, 'bhootayyana maga ayyuu', '1974-10-25', 10.00, '02:30:00', 'kannada', '1975-04-18 14:00:00', 'siddalingaiah');


create table english_movie_info (
    movie_id int,
    name varchar(30),
    release_date date,
    ticket_price float,
    duration time,
    language varchar(20),
    rating float,
    actor_name varchar(20),
    producer_name varchar(20),
    director_name varchar(20),
    budget double,
    collection double,
    ott_release datetime,
    no_of_screen int
);

insert into english_movie_info values (1, "fast and furious", '2020-08-20', 200.00, '02:00:00', "english", 4.6, "brian'o conor", "universal picture", "vin deisel", 2000000000, 4000000000, '2020-02-20 01:30:00', 500);
insert into english_movie_info values (2, "inception", '2010-07-16', 220.00, '02:28:00', "english", 4.7, "leonardo dicaprio", "warner bros", "christopher nolan", 1600000000, 3900000000, '2010-11-01 07:30:00', 700);
insert into english_movie_info values (3, "interstellar", '2014-11-07', 210.00, '02:49:00', "english", 4.8, "matthew mcconaughey", "legendary pictures", "christopher nolan", 1650000000, 6800000000, '2015-01-01 10:00:00', 750);
insert into english_movie_info values (4, "avatar", '2009-12-18', 250.00, '02:42:00', "english", 4.9, "sam worthington", "20th century fox", "james cameron", 2370000000, 2923706028, '2010-04-15 12:00:00', 900);
insert into english_movie_info values (5, "the dark knight", '2008-07-18', 200.00, '02:32:00', "english", 4.9, "christian bale", "warner bros", "christopher nolan", 1850000000, 1005000000, '2008-12-01 13:00:00', 850);
insert into english_movie_info values (6, "mission impossible", '2023-07-10', 250.00, '02:10:00', "english", 4.5, "tom cruise", "paramount", "christopher", 1800000000, 3500000000, '2023-10-01 08:00:00', 800);
insert into english_movie_info values (7, "avengers endgame", '2019-04-26', 300.00, '03:02:00', "english", 4.9, "robert downey jr", "marvel studios", "russo brothers", 3560000000, 2797800564, '2019-08-01 15:00:00', 1200);
insert into english_movie_info(movie_id, name, release_date, ticket_price, duration, language, ott_release, director_name)values (8, 'gone with the wind', '1939-12-15', 5.00, '03:58:00', 'english', '1940-06-01 14:00:00', 'victor fleming');
insert into english_movie_info(movie_id, name, release_date, ticket_price, duration, language, ott_release, director_name)values (9, 'casablanca', '1942-11-26', 4.50, '01:42:00', 'english', '1943-02-01 18:00:00', 'michael curtiz');
insert into english_movie_info(movie_id, name, release_date, ticket_price, duration, language, ott_release, director_name)values (10, 'citizen kane', '1941-05-01', 5.00, '01:59:00', 'english', '1941-08-15 16:00:00', 'orson welles');
insert into english_movie_info(movie_id, name, release_date, ticket_price, duration, language, ott_release, director_name)values (11, 'the sound of music', '1965-03-02', 6.00, '02:54:00', 'english', '1965-07-01 12:00:00', 'robert wise');
insert into english_movie_info(movie_id, name, release_date, ticket_price, duration, language, ott_release, director_name)values (12, 'to kill a mockingbird', '1962-12-25', 5.00, '02:09:00', 'english', '1963-03-15 11:00:00', 'robert mulligan');
insert into english_movie_info(movie_id, name, release_date, ticket_price, duration, language, ott_release, director_name)values (13, 'rear window', '1954-08-01', 4.00, '01:52:00', 'english', '1955-01-01 09:30:00', 'alfred hitchcock');
insert into english_movie_info(movie_id, name, release_date, ticket_price, duration, language, ott_release, director_name)values (14, 'lawrence of arabia', '1962-12-10', 6.50, '03:36:00', 'english', '1963-06-01 10:30:00', 'david lean');
insert into english_movie_info(movie_id, name, release_date, ticket_price, duration, language, ott_release, director_name)values (15, 'twelve angry men', '1957-04-10', 4.00, '01:36:00', 'english', '1957-09-01 13:00:00', 'sidney lumet');


create table hindi_movie_info (
    movie_id int,
    name varchar(30),
    release_date date,
    ticket_price float,
    duration time,
    language varchar(20),
    rating float,
    actor_name varchar(20),
    producer_name varchar(20),
    director_name varchar(20),
    budget double,
    collection double,
    ott_release datetime,
    no_of_screen int
);

insert into hindi_movie_info values (1, "dangal", '2016-12-23', 180.00, '02:41:00', "hindi", 4.8, "aamir khan", "aamir khan", "nitesh tiwari", 700000000, 3000000000, '2017-02-01 10:00:00', 1000);
insert into hindi_movie_info values (2, "3 idiots", '2009-12-25', 90.00, '02:45:00', "hindi", 4.9, "aamir khan", "vidhu vinod chopra", "rajkumar hirani", 550000000, 3000000000, '2010-02-10 09:00:00', 900);
insert into hindi_movie_info values (3, "pk", '2014-12-19', 80.00, '02:33:00', "hindi", 4.7, "aamir khan", "vinod chopra films", "rajkumar hirani", 850000000, 8320000000, '2015-02-15 14:00:00', 950);
insert into hindi_movie_info values (4, "sultan", '2016-07-06', 95.00, '02:40:00', "hindi", 4.3, "salman khan", "yash raj films", "ali abbas zafar", 1450000000, 6230000000, '2016-10-01 17:00:00', 850);
insert into hindi_movie_info values (5, "war", '2019-10-02', 110.00, '02:36:00', "hindi", 4.1, "hrithik roshan", "yash raj films", "siddharth anand", 1700000000, 4740000000, '2020-01-05 11:00:00', 700);
insert into hindi_movie_info values (6, "pathaan", '2023-01-25', 120.00, '02:26:00', "hindi", 4.2, "shah rukh khan", "yash raj films", "siddharth anand", 2250000000, 10500000000, '2023-05-01 16:00:00', 1100);
insert into hindi_movie_info values (7, "gully boy", '2019-02-14', 85.00, '02:33:00', "hindi", 4.4, "ranveer singh", "excel entertainment", "zoya akhtar", 400000000, 2380000000, '2019-06-15 09:00:00', 600);
insert into hindi_movie_info(movie_id, name, release_date, ticket_price, duration, language, ott_release, director_name)values (8, 'chhavva', '2015-06-02', 70.00, '02:15:16', 'hindi', '2015-08-15 10:00:00', 'rajesh verma');
insert into hindi_movie_info(movie_id, name, release_date, ticket_price, duration, language, ott_release, director_name)values (9, 'swarg ka safar', '2018-11-20', 120.00, '02:30:00', 'hindi', '2019-02-10 18:30:00', 'neha joshi');
insert into hindi_movie_info(movie_id, name, release_date, ticket_price, duration, language, ott_release, director_name)values (10, 'dil ki baat', '2020-01-15', 150.00, '01:55:30', 'hindi', '2020-04-01 12:00:00', 'amit sharma');
insert into hindi_movie_info(movie_id, name, release_date, ticket_price, duration, language, ott_release, director_name)values (11, 'zindagi express', '2017-08-12', 100.00, '02:05:00', 'hindi', '2017-10-25 09:15:00', 'reema pandey');
insert into hindi_movie_info(movie_id, name, release_date, ticket_price, duration, language, ott_release, director_name)values (12, 'awaaz', '2019-10-05', 95.00, '02:10:00', 'hindi', '2020-01-01 14:45:00', 'karan mehta');
insert into hindi_movie_info(movie_id, name, release_date, ticket_price, duration, language, ott_release, director_name)values (13, 'ek raaz', '2016-12-25', 85.00, '01:50:45', 'hindi', '2017-03-03 20:00:00', 'sonal gupta');
insert into hindi_movie_info(movie_id, name, release_date, ticket_price, duration, language, ott_release, director_name)values (14, 'prem nagar', '2021-02-14', 110.00, '02:20:00', 'hindi', '2021-05-10 19:30:00', 'manish kumar');
insert into hindi_movie_info(movie_id, name, release_date, ticket_price, duration, language, ott_release, director_name)values (15, 'rang de bharat', '2023-08-15', 160.00, '02:45:30', 'hindi', '2023-11-26 17:00:00', 'priya desai');


