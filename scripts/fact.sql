do $$
begin
begin
--создаем табличку фактов
create sequence seq_fact_procurement;

create table fact_procurement(
    id bigint default nextval('public.seq_fact_procurement'),
    product_id bigint not null,              
    unit_id bigint not null,                        
    category_id bigint not null,                    
    vendor_id bigint not null,                       
    quantity numeric(18,2),                                                  
    amount numeric(18,2),                                                   
    date_add timestamp default now(),                               
    time_id bigint not null                    
);
--привязали счетчик к колонке айди с таблички
alter sequence seq_fact_procurement owned by fact_procurement.id;

comment on table fact_procurement is 'факты для учета закупки';
comment on column fact_procurement.id is 'уникальный код факта закупки';
comment on column fact_procurement.product_id is 'уникальный код номенклатуры';
comment on column fact_procurement.unit_id is 'уникальный код единицы измерения';
comment on column fact_procurement.category_id is 'уникальный код категории';
comment on column fact_procurement.vendor_id is 'уникальный код поставщика';
comment on column fact_procurement.quantity  is 'количество закупленног товара';
comment on column fact_procurement.amount is 'сумма закупки';
comment on column fact_procurement.date_add is 'дата вставки';
comment on column fact_procurement.time_id  is 'код временного отрезка';
end;

--создаем связи
begin
 alter table public.fact_procurement
        --сделала уникальный код факта закупки первичным ключом
        add constraint pk_fact_procurement primary key (id),
        --связб с ресурсом номенклатуры
        add constraint fk_fact_procurement_product foreign key (product_id) references dim_products(id),
        --связь с ресурсом ед измерения
        add constraint fk_fact_procurement_unit foreign key (unit_id) references dim_ranges(id),
        --связь с категориями номенклатуры
        add constraint fk_fact_procurement_category foreign key (category_id) references dim_categories(id),
        --связь с ресурсом поставщики
        add constraint fk_fact_procurement_vendor foreign key (vendor_id) references dim_vendors(id),
        --связь с ресурсом время
        add constraint fk_fact_procurement_time foreign key (time_id) references dim_time(id);
end;
end;
$$