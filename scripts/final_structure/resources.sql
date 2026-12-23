--ресурсы
--табличка для компаний
do $$
begin
begin
create sequence seq_dim_companies;
create table dim_companies(
    id bigint primary key default nextval('public.seq_dim_companies'),
    external_id bigint,
    company_name text,
    date_add timestamp default now()
);
--привязали счетчик к колонке айди с таблички
alter sequence seq_dim_companies owned by dim_companies.id;

comment on table dim_companies is 'ресурс организации (источник: bm_Companies)';
comment on column dim_companies.id is 'уникальный код организации';
comment on column dim_companies.external_id is 'квнешний код';
comment on column dim_companies.company_name is 'название организации';
comment on column dim_companies.date_add is 'дата вставки';

--заполняем
insert into dim_companies (external_id, company_name) values (6, 'ИП Лукьянова Анастасия Игоревна');
end;
--табличка должностей
begin
create sequence seq_dim_jobs;
create table dim_jobs(
    id bigint primary key default nextval('public.seq_dim_jobs'),
    external_id bigint,
    job_name text,
    date_add timestamp default now()
);
--привязали счетчик к колонке айди с таблички
alter sequence seq_dim_jobs owned by dim_jobs.id;

comment on table dim_jobs is 'должности (источник webclients)';
comment on column dim_jobs.id is 'уникальный код должности';
comment on column dim_jobs.external_id is 'внешний код должности)';
comment on column dim_jobs.job_name is 'название должности';

comment on column dim_jobs.date_add is 'дата вставки';

insert into dim_jobs (external_id, job_name) values (7191957, 'Повар');
insert into dim_jobs (external_id, job_name) values (780008, 'Оператор, бармен');
insert into dim_jobs (external_id, job_name) values (8166862, 'Администратор');
insert into dim_jobs (external_id, job_name) values (9143804, 'Технический работник');
end;
end;
$$