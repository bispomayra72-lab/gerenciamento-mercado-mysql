-- Consultas de análise do banco do mercado
-- Executar depois dos arquivos 01 a 08 (tabelas e dados já inseridos)

use mercado;


-- Consulta 1: resumo das vendas (maior, menor, total, ticket médio e quantidade)
select max(preco_total) as maior_venda, min(preco_total) as menor_venda, 
sum(preco_total) as faturamento_total, round(avg(preco_total),2) as ticket_medio, count(preco_total) as qtd_vendas from vendas;


-- Consulta 2: total vendido por dia
select data_venda, sum(preco_total) as total_dia from vendas
group by data_venda order by data_venda;

-- Consulta 3: produtos com o nome da categoria e do fornecedor (JOIN de 3 tabelas)
select produtos.nome as produto, produtos.preco, categorias.nome as categoria, fornecedores.nome as fornecedor from produtos
join categorias on produtos.id_categorias = categorias.id_categorias
join fornecedores on produtos.id_fornecedores = fornecedores.id_fornecedores
order by categorias.nome, produtos.nome;


-- Consulta 4: 5 produtos mais vendidos em quantidade
-- Obs.: a quantidade mistura unidades e quilos
select produtos.nome, sum(quantidade) as total_vendido from produtos
join itens_vendas on itens_vendas.id_produtos = produtos.id_produtos
group by produtos.id_produtos order by total_vendido desc limit 5; 


-- Consulta 5: faturamento por categoria
select categorias.nome as categoria, sum(quantidade * preco_unitario) as faturamento from itens_vendas
join produtos on itens_vendas.id_produtos = produtos.id_produtos
join categorias on produtos.id_categorias = categorias.id_categorias
group by categorias.id_categorias order by faturamento desc;


-- Consulta 6: conferência das vendas (total registrado x soma dos itens)
-- Esperado: resultado vazio, ou seja, nenhuma venda com diferença
select vendas.id_vendas, preco_total, round(sum(quantidade * preco_unitario),2) as soma_itens from vendas
join itens_vendas on vendas.id_vendas = itens_vendas.id_vendas
group by vendas.id_vendas, preco_total having(sum(quantidade * preco_unitario) <> preco_total);
