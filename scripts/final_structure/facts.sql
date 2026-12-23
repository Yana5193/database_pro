do $$
begin 
begin 
--создаем табличку факты по продажам
create sequence seq_fact_sales;

create table fact_sales(
    id bigint default nextval('public.seq_fact_sales'),
    company_id bigint not null,
    storage_id bigint not null,
    product_id bigint not null,
    product_group_id bigint not null,
    measurement_unit_id bigint not null,
    employee_id bigint not null,
    quantity numeric(18,2),
    amount numeric(18,2),
    time_id bigint not null
);
--привязали счетчик к колонке айди с таблички
alter sequence seq_fact_sales owned by fact_sales.id;

comment on table fact_sales is 'факты по продажам';
comment on column fact_sales.id is 'уникальный код факта по продажам';
comment on column fact_sales.company_id is 'уникальный код компании';
comment on column fact_sales.storage_id is ' уникальный код склада';
comment on column fact_sales.product_id is 'уникальный код товара';
comment on column fact_sales.product_group_id  is 'уникальный код категории проудкта';
comment on column fact_sales.measurement_unit_id is 'уникальный код базовой единицы измерения';
comment on column fact_sales.employee_id is 'уникальный код сотрудника';
comment on column fact_sales.quantity is 'количество проданного';
comment on column fact_sales.amount is 'выручка';
comment on column fact_sales.time_id is 'код временного отрезка';
end;

--создаем связи
begin
alter table public.fact_sales
    --сделала уник код факта по продажам первичным ключом
    add constraint pk_fact_sales primary key(id),
    --связь с компанией
    add constraint fk_fact_sales_company foreign key (company_id) references dim_companies(id),
    --связь со складом
    add constraint fk_fact_sales_storage foreign key (storage_id) references dim_storages(id),
    --связь с продуктами
	add constraint fk_fact_sales_product foreign key (product_id) references dim_products(id),
    --связь с категориями
	add constraint fk_fact_sales_product_group foreign key (product_group_id) references dim_categories(id),
    --связь с ед измерения
	add constraint fk_fact_sales_ranges foreign key (measurement_unit_id) references dim_ranges(id),
    --связь с сотруднками
	add constraint fk_fact_sales_personnel foreign key (employee_id) references dim_personals(id),
    --связь с ресурсом время
	add constraint fk_fact_sales_time foreign key (time_id) references dim_time(id);
end;



begin
--создаем табличку факты по персоналу
create sequence seq_fact_personnel;

create table fact_personnel(
    id bigint default nextval('public.seq_fact_personnel'),
    employee_id bigint not null,
    job_id bigint not null,
    hours_worked numeric(18,2) not null,
    salary numeric(18,2) not null,
    time_id bigint not null
);
--привязали счетчик к колонке айди с таблички
alter sequence seq_fact_personnel owned by fact_personnel.id;

comment on table fact_personnel is 'факты по персоналу';
comment on column fact_personnel.id is 'уникальный код факта по персоналу';
comment on column fact_personnel.employee_id is 'уникальный код сотрулника';
comment on column fact_personnel.job_id is 'уникальный код должности';
comment on column fact_personnel.hours_worked is 'сколько часов отработано';
comment on column fact_personnel.salary is 'сумма зарплаты';
comment on column fact_personnel.time_id is 'код временного отрезка';

end;

--создаем связи
begin
alter table public.fact_personnel
    --сделала уник код факта по персоналу первичным ключом
    add constraint pk_fact_personnel primary key (id),
    --связь с сотрудниками
    add constraint fk_fact_personnel_employee foreign key (employee_id) references dim_personals (id),
    --смвязь с должностями
    add constraint fk_fact_personnel_job foreign key (job_id) references dim_jobs(id),
    --связь с ресурсом время
	add constraint fk_fact_personnel_time foreign key (time_id) references dim_time (id);
end;
end;
$$