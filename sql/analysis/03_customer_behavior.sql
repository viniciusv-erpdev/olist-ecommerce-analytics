-- ============================================
-- 3. COMPORTAMENTO DO CLIENTE
-- ============================================

-- =============================================
-- ANÁLISE 01: TICKET MÉDIO DOS PEDIDOS
-- =============================================

-- Objetivo:
-- Identificar o valor médio gasto por pedido.

-- Regras de negócio:
-- Considerar apenas pedidos com status = 'delivered'.
-- Considerar o valor total pago em cada pedido,
-- incluindo o frete.

-- Consulta SQL desenvolvida abaixo.

with
	soma_pedidos as (
		
		select
			order_id,
			sum(payment_value) as soma_pedido
		from olist.order_payments
		group by order_id
	)

select
	round(avg(som.soma_pedido),2) as ticket_medio
from soma_pedidos as som
inner join olist.orders as ord
	on som.order_id = ord.order_id
where ord.order_status = 'delivered';

-- =================================================================
-- ANÁLISE 02: PERCENTUAL DE CLIENTES QUE FIZERAM MAIS DE UMA COMPRA
-- =================================================================

-- Objetivo:
--Identificar qual o percentual de clientes que realizou mais de uma compra.

-- Regras de negócio:
-- Considerar apenas pedidos com status = 'delivered'.

-- Consulta SQL desenvolvida abaixo.

with 
	pedidos_por_cliente as (

		select
			cus.customer_unique_id as id_cliente,
			count(ord.order_id) as qntd_pedidos
		from olist.orders as ord
		left join olist.customers as cus
			on ord.customer_id = cus.customer_id
		where ord.order_status = 'delivered'
		group by id_cliente

		),

	clientes_mais_de_um_pedido as (

		select
			*,
			case
				when qntd_pedidos > 1 then '+1'
				else '1' 
				end as mais_igual_a_um 
		from pedidos_por_cliente

		),

	divisao_das_consultas as (
		
		select
			(select 
	 			count(*) 
	 		from clientes_mais_de_um_pedido 
	 		where mais_igual_a_um = '+1') as qntd_mais_de_um_pedido,
			(select 
	 			count(*) 
	 		from clientes_mais_de_um_pedido 
	 		where mais_igual_a_um = '1') as qntd_um_pedido
			
			)

select 
	*,
	round((qntd_mais_de_um_pedido*100.0/(qntd_mais_de_um_pedido+qntd_um_pedido)),2) as percentual_mais_de_um_pedido,
	round((qntd_um_pedido*100.0/(qntd_mais_de_um_pedido+qntd_um_pedido)),2) as percentual_um_pedido
from divisao_das_consultas
			 
-- ===========================================
-- ANÁLISE 03: Estados com maior ticket médio
-- ===========================================

-- Objetivo:
-- Investigar quais são os estados que possuem o 
-- maior ticket médio.

-- Regras de negócio:
-- Considerar apenas pedidos com status = 'delivered'.

-- Consulta SQL desenvolvida abaixo.

with
	soma_pedidos as (
		
		select
			order_id,
			sum(payment_value) as soma_pedido
		from olist.order_payments
		group by order_id
	)

select
	cus.customer_state as estado,
	round(avg(som.soma_pedido),2) as ticket_medio,
	count(som.order_id) as qntd_pedidos
from soma_pedidos as som
inner join olist.orders as ord
	on som.order_id = ord.order_id
inner join olist.customers as cus
	on ord.customer_id = cus.customer_id
where ord.order_status = 'delivered'
group by estado
order by ticket_medio desc;

-- ===========================================
-- ANÁLISE 04: Gasto de cliente por categoria
-- ===========================================

-- Objetivo:
-- Investigar o valor gasto por cada cliente pela categoria do pedido.

-- Regras de negócio:
-- Considerar apenas pedidos com status = 'delivered'.

-- Consulta SQL desenvolvida abaixo.

select
	cus.customer_unique_id as cliente,
	product_category_name as produto,
	sum(ite.price) as gasto
from olist.products as prod
inner join olist.order_items as ite
	on prod.product_id = ite.product_id
inner join olist.orders as ord
	on ite.order_id = ord.order_id
inner join olist.customers as cus
	on ord.customer_id = cus.customer_id
where ord.order_status = 'delivered'
group by produto, cliente
order by gasto desc;