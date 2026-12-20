create database healthcare_analytics;
use healthcare_analytics;
select * from fact_admissions limit 10;
select * from dim_patients limit 10;
select * from dim_doctors limit 10;

select count(*) as total_admissions from fact_admissions;
select count(*) as total_patients from dim_patients;
select count(*) as total_doctors from dim_doctors;

select * from fact_admissions where encounter_id is null or patient_id is null or doctor_id is null;

select encounter_id, count(*) as duplicate_count from fact_admissions group by encounter_id having count(*) > 1;

select count(*) as total_admissions from fact_admissions;
select count(*) as total_patients from dim_patients;
select count(*) as total_doctors from dim_doctors;
select gender, count(*) as total_patients from dim_patients group by gender;
select doctor_id,count(*) as total_admissions from fact_admissions group by doctor_id order by total_admissions desc;
select * from dim_patients where age > 60;
select doctor_id,count(*) as total_admissions from fact_admissions group by doctor_id order by total_admissions desc limit 10;

select
    a.encounter_id,
    a.patient_id,
    p.age,
    p.gender
from fact_admissions a
inner join dim_patients p
    on a.patient_id = p.patient_id;

select
    a.encounter_id,
    a.patient_id,
    p.age,
    p.gender
from fact_admissions a
left join dim_patients p
    on a.patient_id = p.patient_id; 

select
    a.encounter_id,
    p.patient_id,
    p.age,
    p.gender,
    d.doctor_id
from fact_admissions a
inner join dim_patients p
    on a.patient_id = p.patient_id
inner join dim_doctors d
    on a.doctor_id = d.doctor_id;
    
select
    p.patient_id,
    count(a.encounter_id) as total_admissions
from dim_patients p
left join fact_admissions a
    on p.patient_id = a.patient_id
group by p.patient_id
order by total_admissions desc;

    
    
    