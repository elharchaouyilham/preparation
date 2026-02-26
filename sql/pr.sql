create database preparation ;
use preparation ;
create table members(
    id int primary key auto_increment,
    nom varchar(30),
    email varchar(40),
    date_inscription date
);
create table activites(
    id int primary key auto_increment,
    nom_activite varchar(30),
    coach varchar(40),
    prix int 
);

create table abonnements(
    id int primary key auto_increment,
    date_debut date,
    date_fin date,
    statut enum ('actif','inactif'),
    member_id int,
    active_id int ,
    foreign key (member_id) references members (id) on delete cascade,
    foreign key (active_id) references actives (id)on delete cascade
);

alter table members 
add column telephone varchar(12);
alter table members 
modify column  varchar(150);
alter table activites 
add column capacite_max int;

drop table abonnements;
truncate table activites;


insert into members (id,nom,email,date_inscription,telephone)
values
('member1','membre@gmail.com','2026-02-17','067235198'),
('member2','membre2@gmail.com','2026-02-17','067235198'),
('member3','membre3@gmail.com','2026-02-17','067235198'),
('member4','membre4@gmail.com','2026-02-17','067235198'),
('member5','membre4@gmail.com','2026-02-17','067235198');

insert into activites(nom_activite,coach,prix)
values ('activite1','ilham',40),
('activite2','manal',40),
('activite3','ilham',50),
('activite4','ilham',70);

insert into abonnements(date_debut,date_fin,statut,member_id,active_id)
values('2023-02-17','2026-02-17','actif',3,20),
('2023-02-17','2025-02-17','inactif',5,40),
('2025-02-17','2026-02-17','actif',9,60),
('2024-02-17','2026-02-17','inactif',3,20),
('2023-02-17','2026-02-17','actif',1,22),
('2022-02-17','2026-02-17','actif',2,11),

update table activites set prix=prix*1.10;
update table abonnements set statut='inactif' where date_fin < CURDATE();

delete from abonnements where statut='inactif';
delete from activites where prix<20;

select nom,email from members;
select * from activites order by prix asc ;
select * from activites where prix > 50 ;
select * from members where date_debut >'2025-01-01';
select count(id)from abonnements;

select members.nom ,activites.nom_activite  from abonnements
inner join activites on activites.id=abonnements.activite_id 
inner join members on members.id=abonnements.member_id  ;
select avg (prix)from activites;
select members.nom ,count(abonnements.id)from members
left join abonnements on  members.id=abonnements.member_id group by members.nom;
 select * from activites where nom_activite like '%Fitness%';
select members.nom from members
left join abonnements on  members.id=abonnements.member_id;


select activites.nom_activite  from activites 
where activites.prix >(select avg(prix)from ctivites);

select members.nom , count(abonnement.id)as nbr from members
join abonnements on  members.id=abonnements.member_id order by nbr desc limit 1;

select activites.nom_activite, count(abonnement.id)as nbrr from activites 
join abonnements on  activites.id=abonnements.activite_id 
GROUP BY activites.id, activites.nom_activite
having nbrr>3;

select 
select prix ,
case
when prix > 100 then 'premium'
else 'standard'
end
from activites ;

select activites.nom_activite from activites 
order by prix desc
limit 3 offset 3;
