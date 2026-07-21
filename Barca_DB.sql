create table Player_info(
  Id int primary key,
  Name varchar(50),
  Age int,
  Country varchar,
  Market_Value int,
  Position varchar,
  Common_Position varchar(50)
);

create table laliga_stats(
  Id int primary key,
  name varchar(50),
  Age int,
  Goals int,
  Assists int,
  Position varchar(50),
  Common_Position varchar(50),
  Rating float,
  Matches_Played int
);

create table UCL_stats(
  Id int primary key,
  name varchar(50),
  Age int,
  Goals int,
  Assists int,
  Position varchar(50),
  Common_Position varchar(50),
  Rating float,
  Matches_Played int
);

alter table Player_info
drop column Market_Value;

alter table Player_info
add column Market_Value varchar(50);

insert into Player_info
values(1,'Ferran Torres',26,'Spain','€50M','CF','Forward'),
(2,'Lamine Yamal',18,'Spain','€200M','RW','Forward');

select * from Player_info;

insert into Player_info
values(3,'Robert Lewandowski',37,'Poland','€9M','CF','Forward'),
(4,'Raphinha',29,'Brazil','€80M','RW','Forward'),
(5,'Marcus Rashford',28,'England','€40M','LW','Forward'),
(6,'Dani Olmo',28,'Spain','€60M','AM','Midfielder'),
(7,'Fermin Lopez',23,'Spain','€100M','AM','Midfielder'),
(8,'Ronald Araujo',27,'Uruguay','€20M','CB','Defender'),
(9,'Pedri',23,'Spain','€150M','CM','Midfielder'),
(10,'Marc Bernal',19,'Spain','€30M','DM','Midfielder'),
(11,'Joao Cancelo',32,'Portugal','€9M','RB','Defender'),
(12,'Eric Garcia',25,'Spain','€40M','CB','Defender'),
(13,'Pau Cubarsi',19,'Spain','€80M','CB','Defender'),
(14,'Jules Kounde',27,'France','€65M','RB','Defender'),
(15,'Frenkie de Jong',29,'Netherlands','€45M','CM','Midfielder');

update Player_info
set Position = 'Midfielder'
where id = 20;

alter table player_info 
rename Poosition to Position;

insert into Player_info
values(16,'Roony Bardghji',20,'Sweden','€15M','RW','Forward'),
(17,'Gerard Martin',24,'Spain','€35M','CB','Defender'),
(18,'Joan Garcia',25,'Spain','€45M','GK','Goalkeeper'),
(19,'Alejandro Blade',22,'Spain','€55','LB','Defender'),
(20,'Marc Casado',22,'Spain','€18M','DM','Defender'),
(21,'Andreas Christensen',30,'Denmark','€8M','CB','Defender'),
(22,'Gavi',21,'Spain','€30','CM','Midfielder'),
(23,'Wojciech Szczesny',36,'Poland','€800k','GK','Goalkeeper'),
(24,'Xavi Espart',19,'Spain','€5M','RB','Defender');

insert into Player_info
values(25,'Diego Kochen',20,'USA','€1M','GK','Goalkeeper'),
(26,'Eder Aller',19,'Spain','€50k','GK','Goalkeeper'),
(27,'Jofre Torrens',19,'Spain','€1M','LB','Defender');

insert into Player_info
values(28,'Tomas Marques',19,'Spain','€3M','DM','Midfielder'),
(29,'Toni Fernandez',17,'Spain','3€M','AM','Midfielder');

select * from laliga_stats;

drop table GK_laliga;

insert into laliga_stats
values(1,'Ferran Torres',26,16,2,'CF','Forward',7.11,33),
(2,'Lamine Yamal',18,16,11,'RW','Forward',7.88,28);

insert into laliga_stats
values(3,'Robert Lewandowski',37,14,2,'CF','Forward',7.07,31),
(4,'Raphinha',29,13,3,'RW','Forward',7.54,22),
(5,'Marcus Rashford',28,8,7,'LW','Forward',7.17,32),
(6,'Dani Olmo',28,7,8,'AM','Midfielder',7.05,33),
(7,'Fermin Lopez',23,6,9,'AM','Midfielder',7.03,30),
(8,'Ronald Araujo',27,3,0,'CB','Defender',6.76,24),
(9,'Pedri',23,2,9,'CM','Midfielder',8.15,29),
(10,'Marc Bernal',19,2,1,'DM','Midfielder',6.94,22),
(11,'Joao Cancelo',32,2,2,'RB','Defender',7.10,16),
(12,'Eric Garcia',25,1,1,'CB','Defender',7.01,34),
(13,'Pau Cubarsi',19,1,0,'CB','Defender',6.86,31),
(14,'Jules Kounde',27,1,3,'RB','Defender',7.04,30),
(15,'Frenkie de Jong',29,1,5,'CM','Midfielder',7.78,25),
(16,'Roony Bardghji',20,1,1,'RW','Forward',6.78,21),
(17,'Gerard Martin',24,0,0,'CB','Defender',6.82,32),
(18,'Joan Garcia',25,0,0,'GK','Goalkeeper',7.13,30),
(19,'Alejandro Blade',22,0,2,'LB','Defender',6.91,28),
(20,'Marc Casado',22,0,1,'DM','Midfielder',6.89,24),
(21,'Andreas Christensen',30,0,0,'CB','Defender',6.83,13),
(22,'Gavi',21,0,1,'CM','Midfielder',7.02,11),
(23,'Wojciech Szczesny',36,0,0,'GK','Goalkeeper',6.48,8),
(24,'Xavi Espart',19,0,0,'RB','Defender',6.30,4);

insert into laliga_stats
values(27,'Jofre Torrens',19,0,0,'LB','Defender',6.08,3),
(28,'Tomas Marques',19,0,0,'DM','Midfielder',5.98,1);

insert into laliga_stats
values(29,'Toni Fernandez',17,0,0,'AM','Midfielder',6.35,1);

create table GK_laliga(
 id int primary key,
 name varchar(50),
 Saves_per_match float,
 Rating float
);

insert into GK_laliga
values(18,'Joan Garcia',2.43,7.13),
(23,'Wojciech Szczesny',2.88,6.48);

insert into UCL_stats
values(1,'Ferran Torres',26,3,1,'CF','Forward',6.99,10),
(2,'Lamine Yamal',18,6,4,'RW','Forward',7.98,10),
(3,'Robert Lewandowski',37,4,0,'CF','Forward',7.01,11),
(4,'Raphinha',29,3,2,'RW','Forward',7.07,7),
(5,'Marcus Rashford',28,5,3,'LW','Forward',7.31,11),
(6,'Dani Olmo',28,1,1,'AM','Midfielder',7.07,10),
(7,'Fermin Lopez',23,6,4,'AM','Midfielder',7.10,11),
(8,'Ronald Araujo',27,0,0,'CB','Defender',6.44,10),
(9,'Pedri',23,0,2,'CM','Midfielder',7.54,9),
(10,'Marc Bernal',19,1,0,'DM','Midfielder',6.81,6),
(11,'Joao Cancelo',32,0,0,'RB','Defender',6.64,4),
(12,'Eric Garcia',25,0,0,'CB','Defender',6.81,11),
(13,'Pau Cubarsi',19,0,0,'CB','Defender',6.64,10),
(14,'Jules Kounde',27,2,1,'RB','Defender',6.95,10),
(15,'Frenkie de Jong',29,0,1,'CM','Midfielder',7.50,8),
(16,'Roony Bardghji',20,0,1,'RW','Forward',6.92,5),
(17,'Gerard Martin',24,0,1,'CB','Defender',6.72,12),
(18,'Joan Garcia',25,0,0,'GK','Goalkeeper',6.46,9),
(19,'Alejandro Blade',22,0,1,'LB','Defender',6.82,8),
(20,'Marc Casado',22,0,0,'DM','Midfielder',6.84,6),
(21,'Andreas Christensen',30,0,0,'CB','Defender',6.71,4),
(22,'Gavi',21,0,0,'CM','Midfielder',6.78,2),
(23,'Wojciech Szczesny',36,0,0,'GK','Goalkeeper',6.49,4),
(24,'Xavi Espart',19,0,0,'RB','Defender',6.73,2);

create table GK_UCL(
 id int primary key,
 name varchar(50),
 Saves_per_match float,
 Rating float
);

insert into GK_UCL
values(18,'Joan Garcia',2.33,6.46),
(23,'Wojciech Szczesny',4.75,6.49);

create table 


