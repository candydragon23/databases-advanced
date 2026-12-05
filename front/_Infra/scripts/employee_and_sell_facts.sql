do $$
begin
	-- Таблица фактов по продажам
	begin
		drop table if exists sell_facts cascade;

		drop sequence if exists seq_sell_facts cascade;

		create sequence seq_sell_facts;

		create table sell_facts(
			id int primary key default nextval('seq_sell_facts'),
			operation text,
			ticket_number int,
			product_id int,
			bludo_id int,
			size_id int,
			category_id int,
			amount float,
			cost float,
			total_cost float
		);
		comment on table sell_facts is 'Таблица фактов по продажам';
		comment on column sell_facts.id is 'Уникальный код';
		comment on column sell_facts.operation is 'Тип операции';
		comment on column sell_facts.ticket_number is 'Номер чека';
		comment on column sell_facts.product_id is 'Код продукта';
		comment on column sell_facts.bludo_id is 'Код блюда';
		comment on column sell_facts.size_id is 'Код единицы измерения';
		comment on column sell_facts.category_id is 'Код категории';
		comment on column sell_facts.amount is 'Количество';
		comment on column sell_facts.cost is 'Цена за 1 штуку';
		comment on column sell_facts.total_cost is 'Общая стоимость';
	end;

	-- Таблица фактов по персоналу
	begin
		drop table if exists employee_facts cascade;

		drop sequence if exists seq_employee_facts cascade;

		create sequence seq_employee_facts;

		create table employee_facts(
			id int primary key default nextval('seq_employee_facts'),
			employee_id int,
			job_id int,
			start_period timestamp,
			stop_period timestamp,
			diff_period timestamp,
			fact_diff_period timestamp,
			card_number int
		);
		comment on table employee_facts is 'Таблица фактов по персоналу';
		comment on column employee_facts.id is 'Уникальный код';
		comment on column employee_facts.employee_id is 'Код сотрудника';
		comment on column employee_facts.job_id is 'Код типа работы';
		comment on column employee_facts.start_period is 'Дата начала';
		comment on column employee_facts.stop_period is 'Дата конца';
		comment on column employee_facts.diff_period is 'Расчетная длительность';
		comment on column employee_facts.fact_diff_period is 'Ручная корректировка';
		comment on column employee_facts.card_number is 'Номер карты сотрудника';
	end;
commit;
end $$;