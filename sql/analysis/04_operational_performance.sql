-- ============================================
-- 4. PERFORMANCE OPERACIONAL
-- ============================================

-- ==============================================
-- ANÁLISE 01: TEMPO MÉDIO DE ENTREGA DOS PEDIDOS
-- ==============================================

-- Objetivo:
-- Investigar o tempo médio de entrega dos pedidos.

-- Regras de negócio:
-- Considerar apenas pedidos entregues.
-- Calcular o intervalo entre a realização da compra
-- e o recebimento do pedido pelo cliente.
-- Desconsiderar registros sem as datas necessárias.

-- Consulta SQL desenvolvida abaixo.

select 
	date_trunc('second',
	avg(order_delivered_customer_date::timestamp - order_purchase_timestamp::timestamp)
	) as tempo_medio_entrega
from olist.orders
where order_status = 'delivered' and
order_delivered_customer_date is not null and
order_purchase_timestamp is not null;

-- ===================================================
-- ANÁLISE 02: PEDIDOS ENTREGUES APÓS A DATA ESTIMADA
-- ===================================================

-- Objetivo:
-- Identificar a quantidade e a proporção de pedidos
-- entregues após a previsão de entrega.

-- Regras de negócio:
-- Considerar apenas pedidos entregues.
-- Considerar atrasados os pedidos entregues após
-- o dia previsto para entrega.
-- Desconsiderar registros sem as datas necessárias.

-- Consulta SQL desenvolvida abaixo.

with 
	tempo_de_entrega_pedido as (

		select 
			order_id,
			(
			order_delivered_customer_date::date - order_estimated_delivery_date::date
			) as demora_da_entrega
		from olist.orders
		where order_status = 'delivered' and
		order_delivered_customer_date is not null and
		order_estimated_delivery_date is not null

	),

	prazo_classificado as (
	
		select
			order_id,
			demora_da_entrega,
			case
				when demora_da_entrega <= 0 then 'prazo cumprido'
				else 'prazo não cumprido' end as classificacao_prazos
		from tempo_de_entrega_pedido
		
		)

select
	round(
		count(*) filter (where classificacao_prazos = 'prazo cumprido')
		* 100.0 / count(*), 2
	) as prazo_cumprido,
		round(
		count(*) filter (where classificacao_prazos = 'prazo não cumprido')
		* 100.0 / count(*), 2
	) as prazo_nao_cumprido

from prazo_classificado;
	
-- ========================================================
-- ANÁLISE 03: RELAÇÃO ENTRE ATRASOS E AVALIAÇÕES NEGATIVAS
-- ========================================================

-- Objetivo:
-- Investigar se existe relação entre atrasos de pedidos e 
-- Avaliações negativas do produto.

-- Regras de negócio:
-- considerar reviews com score menor o iguais a 3. 
-- Considerar atrasadas entregas realizadas  
-- após o dia previsto.

-- Consulta SQL desenvolvida abaixo.

with 
	classificacao_entregas as (
	
		select
			order_id,
			case
				when order_delivered_customer_date::date >
					 order_estimated_delivery_date::date
				then 'entrega atrasada'
				else 'entrega no prazo' end as prazo_entrega
		from olist.orders
  		where order_status = 'delivered' and
		order_delivered_customer_date is not null and
		order_estimated_delivery_date is not null
		
		  
		),

	classificacao_review as (
	
		select
			cla.prazo_entrega,
			case
				when rev.review_score <= 3 then 'negativa'
				else 'positiva' end as classificacao_score
		from olist.order_reviews as rev
		inner join classificacao_entregas as cla
			on rev.order_id = cla.order_id

			)

select 
	prazo_entrega,
	count(*) as total_avaliacoes,
	count(*) filter (
		where classificacao_score = 'negativa'
	) as avaliacoes_negativas,

	round(
		count(*) filter (
			where classificacao_score = 'negativa'
		) * 100.0 /nullif(count(*), 0),
		2
	) as percentual_avaliacoes_negativas
	from classificacao_review
	group by prazo_entrega
	order by percentual_avaliacoes_negativas desc;

-- ====================================================
-- ANÁLISE 04: ESTADOS COM MAIOR TEMPO MÉDIO DE ENTREGA
-- ====================================================

-- Objetivo:
-- Identificar os estados que apresentam maior tempo
-- médio de entrega dos pedidos.

-- Regras de negócio:
-- Considerar apenas pedidos entregues.
-- Calcular o intervalo entre a realização da compra
-- e o recebimento do pedido pelo cliente.
-- Agrupar pelo estado de destino do pedido.
-- Desconsiderar registros sem as datas necessárias.

-- Consulta SQL desenvolvida abaixo.

with 
	tempo_de_entrega as (
		
		select
			order_id,
			customer_id,
			(order_delivered_customer_date - order_purchase_timestamp) as demora_entrega
		from olist.orders
		where order_status = 'delivered' and
		order_delivered_customer_date is not null and
		order_purchase_timestamp is not null
		
		)

select
	date_trunc('second',avg(demora_entrega)) as tempo_de_entrega_medio,
	cus.customer_state
from tempo_de_entrega as tem
inner join olist.customers as cus
	on tem.customer_id = cus.customer_id
group by cus.customer_state
order by tempo_de_entrega_medio desc;