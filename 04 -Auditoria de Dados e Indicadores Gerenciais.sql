/* =============================================================
   AgroTech Solutions | Auditoria de Dados e Indicadores
   Arquivo: AgroTech_Integrantes.sql
   SGBD: MySQL 8.x
   Ordem: Preparação, Parte 1, Parte 2, Parte 3
   ============================================================= */


/* -------------------------------------------------------------
   PREPARAÇÃO DA BASE
   ------------------------------------------------------------- */

-- Cria o banco do zero, para permitir execução em ambiente limpo
DROP DATABASE IF EXISTS agropecuaria_db;
CREATE DATABASE agropecuaria_db;
USE agropecuaria_db;

-- Cria a tabela que vai receber os dados das filiais
CREATE TABLE tb_vendas_agro (
    id INT PRIMARY KEY,              -- identificador único do registro
    produto VARCHAR(100),            -- nome do produto
    categoria VARCHAR(50),           -- segmento do produto
    fornecedor VARCHAR(100),         -- empresa fornecedora
    estado VARCHAR(50),              -- unidade federativa da operação
    quantidade INT,                  -- unidades em estoque
    valor_unitario DECIMAL(10,2),    -- preço por unidade em reais
    data_venda DATE,                 -- data da operação
    estoque BOOLEAN                  -- true = disponível, false = bloqueado
);

-- Carga dos 75 registros originais, incluindo as falhas propositais
INSERT INTO tb_vendas_agro
(id, produto, categoria, fornecedor, estado, quantidade, valor_unitario, data_venda, estoque)
VALUES
(1, 'Milho Safrinha', 'Grãos', 'AgroSul', 'PR', 120, 89.90, '2025-01-10', true),
(2, 'Soja Premium', 'Grãos', 'Campo Verde', 'MT', 200, 145.50, '2025-01-15', true),
(3, 'Ração Bovina 25kg', 'Rações', 'NutriCampo', 'SC', 80, 110.00, '2025-01-18', true),
(4, 'Fertilizante NPK', 'Fertilizantes', 'AgroMax', 'GO', 50, 320.75, '2025-01-22', false),
(5, 'Herbicida ForteMax', 'Defensivos', 'BioPlant', 'MS', 30, 450.00, '2025-01-25', true),
(6, 'Calcário Agrícola', 'Minerais', 'Solo Forte', 'PR', 300, 45.90, '2025-01-27', true),
(7, 'Semente de Trigo', 'Sementes', 'AgroSul', 'RS', 90, 99.99, '2025-02-01', false),
(8, 'Inseticida Power', 'Defensivos', 'Campo Verde', 'MT', 25, 599.00, '2025-02-03', true),
(9, 'Farelo de Soja', 'Rações', 'NutriCampo', 'SC', 110, 76.50, '2025-02-05', true),
(10, 'Adubo Orgânico', 'Fertilizantes', 'BioPlant', 'SP', 60, 180.00, '2025-02-08', true),
(11, 'Milheto', 'Sementes', 'AgroSul', 'GO', 70, 88.80, '2025-02-10', false),
(12, 'Sal Mineral Bovino', 'Minerais', 'NutriCampo', 'MG', 95, 67.40, '2025-02-12', true),
(13, 'Soja Convencional', 'Grãos', 'Campo Verde', 'MT', 180, 139.00, '2025-02-15', true),
(14, 'Ração Suína 20kg', 'Rações', 'NutriCampo', 'SC', 55, 98.00, '2025-02-17', false),
(15, 'Fungicida Max', 'Defensivos', 'AgroMax', 'PR', 22, 799.90, '2025-02-20', true),
(16, 'Semente de Aveia', 'Sementes', 'AgroSul', 'RS', 65, 72.30, '2025-02-22', true),
(17, 'Ureia Agrícola', 'Fertilizantes', 'Solo Forte', 'GO', 140, 210.00, '2025-02-25', true),
(18, 'Milho Híbrido', 'Grãos', 'Campo Verde', 'MS', 210, 155.90, '2025-03-01', false),
(19, 'Ração Equina', 'Rações', 'NutriCampo', 'SP', 40, 132.75, '2025-03-04', true),
(20, 'Herbicida Select', 'Defensivos', 'BioPlant', 'MT', 28, 499.90, '2025-03-06', true),
(21, 'Calcário Premium', 'Minerais', 'Solo Forte', 'PR', 310, 55.50, '2025-03-08', true),
(22, 'Semente de Pastagem', 'Sementes', 'AgroSul', 'GO', 85, 120.00, '2025-03-10', false),
(23, 'Soja Exportação', 'Grãos', 'Campo Verde', 'MT', 260, 160.00, '2025-03-12', true),
(24, 'Fertilizante Potássico', 'Fertilizantes', 'AgroMax', 'MS', 48, 420.00, '2025-03-14', true),
(25, 'Inseticida Ultra', 'Defensivos', 'BioPlant', 'SP', 18, 890.00, '2025-03-16', false),
(26, 'Ração Avícola', 'Rações', 'NutriCampo', 'SC', 130, 89.50, '2025-03-18', true),
(27, 'Milho Orgânico', 'Grãos', 'AgroSul', 'PR', 95, 110.00, '2025-03-20', true),
(28, 'Adubo Nitrogenado', 'Fertilizantes', 'Solo Forte', 'GO', 75, 275.00, '2025-03-22', true),
(29, 'Semente de Arroz', 'Sementes', 'Campo Verde', 'RS', 60, 140.00, '2025-03-24', false),
(30, 'Fungicida Premium', 'Defensivos', 'AgroMax', 'MT', 15, 950.00, '2025-03-26', true),
(31, 'Farelo Bovino', 'Rações', 'NutriCampo', 'MG', 120, 82.30, '2025-03-28', true),
(32, 'Soja Safra 2025', 'Grãos', 'Campo Verde', 'MS', 230, 150.00, '2025-03-30', false),
(33, 'Calcário Fino', 'Minerais', 'Solo Forte', 'PR', 340, 42.00, '2025-04-01', true),
(34, 'Herbicida AgroPlus', 'Defensivos', 'BioPlant', 'GO', 26, 620.00, '2025-04-03', true),
(35, 'Ração Premium Bovina', 'Rações', 'NutriCampo', 'SC', 88, 145.00, '2025-04-05', false),
(36, 'Semente de Feijão', 'Sementes', 'AgroSul', 'PR', 77, 115.90, '2025-04-07', true),
(37, 'Milho Tradicional', 'Grãos', 'Campo Verde', 'MT', 170, 100.00, '2025-04-10', true),
(38, 'Fertilizante Especial', 'Fertilizantes', 'AgroMax', 'SP', 54, 380.00, '2025-04-12', true),
(39, 'Inseticida Verde', 'Defensivos', 'BioPlant', 'MS', 19, 720.00, '2025-04-15', false),
(40, 'Sal Mineral Premium', 'Minerais', 'Solo Forte', 'MG', 105, 92.00, '2025-04-18', true),
(41, 'Ração Ovina', 'Rações', 'NutriCampo', 'RS', 66, 118.00, '2025-04-20', true),
(42, 'Soja Natural', 'Grãos', 'Campo Verde', 'GO', 190, 148.00, '2025-04-22', false),
(43, 'Semente Especial', 'Sementes', 'AgroSul', 'PR', 59, 132.50, '2025-04-24', true),
(44, 'Fungicida Rural', 'Defensivos', 'AgroMax', 'MT', 24, 845.00, '2025-04-26', true),
(45, 'Adubo Premium', 'Fertilizantes', 'Solo Forte', 'SC', 81, 299.90, '2025-04-28', false),
(46, 'Milho Exportação', 'Grãos', 'Campo Verde', 'MS', 250, 170.00, '2025-05-01', true),
(47, 'Ração Campo Forte', 'Rações', 'NutriCampo', 'GO', 74, 136.40, '2025-05-03', true),
(48, 'Calcário Rural', 'Minerais', 'Solo Forte', 'PR', 330, 48.90, '2025-05-05', false),
(49, 'Herbicida Platinum', 'Defensivos', 'BioPlant', 'SP', 17, 980.00, '2025-05-07', true),
(50, 'Semente Premium', 'Sementes', 'AgroSul', 'RS', 68, 155.00, '2025-05-10', true),
(51, 'Milho Safrinha', 'Grãos', 'AgroSul', 'PR', 120, 89.90, '2025-05-12', true),
(52, 'Soja Premium', 'Grãos', 'Campo Verde', 'MT', 200, 145.50, '2025-05-12', true),
(53, 'Ração Bovina 25kg', 'Rações', 'NutriCampo', 'SC', 80, 110.00, '2025-05-12', true),
(54, 'Milhho Safrinha', 'Grãos', 'AgroSul', 'PR', 95, 88.00, '2025-05-13', true),
(55, 'Sojjja Premium', 'Grãos', 'Campo Verde', 'MT', 180, 140.00, '2025-05-13', true),
(56, 'Racão Bovina 25kg', 'Rações', 'NutriCampo', 'SC', 70, 105.00, '2025-05-13', true),
(57, 'Fertilizanti NPK', 'Fertilizantes', 'AgroMax', 'GO', 45, 310.00, '2025-05-13', false),
(58, 'Insetcida Power', 'Defensivos', 'Campo Verde', 'MT', 20, 580.00, '2025-05-13', true),
(59, 'Milho Híbrido', 'Grãos', 'Campo Vrede', 'MS', 190, 150.00, '2025-05-14', true),
(60, 'Ração Equina', 'Rações', 'NutriCamp', 'SP', 38, 130.00, '2025-05-14', true),
(61, 'Herbicida Select', 'Defensivos', 'Bio Planti', 'MT', 27, 495.00, '2025-05-14', true),
(62, 'Soja Exportação', 'Grãos', 'Campo Verde', 'MT', 250, 1.99, '2025-05-15', true),
(63, 'Fungicida Premium', 'Defensivos', 'AgroMax', 'MT', 12, 99999.99, '2025-05-15', true),
(64, 'Calcário Premium', 'Minerais', 'Solo Forte', 'PR', 300, -45.00, '2025-05-15', true),
(65, 'Adubo Nitrogenado', 'Fertilizantes', 'Solo Forte', 'GO', 70, 0.00, '2025-05-15', true),
(66, 'Milho Tradicional', 'Grãos', 'Campo Verde', 'MT', -10, 100.00, '2025-05-16', true),
(67, 'Ração Ovina', 'Rações', 'NutriCampo', 'RS', 0, 118.00, '2025-05-16', true),
(68, 'Semente Especial', 'Sementes', 'AgroSul', 'PARANA', 59, 132.50, '2025-05-16', true),
(69, 'Herbicida Platinum', 'Defensivos', 'BioPlant', 'SÃO PAULO', 17, 980.00, '2025-05-16', true),
(70, 'Milho Exportação', 'Graos', 'Campo Verde', 'MS', 250, 170.00, '2025-05-17', true),
(71, 'Ração Campo Forte', 'Racao', 'NutriCampo', 'GO', 74, 136.40, '2025-05-17', true),
(72, 'Calcário Rural', 'Minerais', 'Solo Forte', 'PR', 330, 48.90, '2035-01-01', false),
(73, 'Semente Premium', 'Sementes', 'AgroSul', 'RS', 68, 155.00, '2028-12-30', true),
(74, 'XXXXX', 'ERRO', 'DESCONHECIDO', 'XX', -999, -500.00, '2040-01-01', false),
(75, 'TESTE PRODUTO', 'TESTE', 'TESTE', 'TT', 99999, 999999.99, '2099-01-01', true);

-- Conferência: deve mostrar 75 registros carregados
SELECT COUNT(*) AS total_carregado FROM tb_vendas_agro;


/* =============================================================
   PARTE 1 | LIMPEZA E TRATAMENTO
   ============================================================= */

/* 01. Remover os registros duplicados de Milho Safrinha,
       Soja Premium e Ração Bovina 25kg.
       O filtro id > 50 preserva o registro original de cada produto,
       que possui o menor id. Os registros com nome errado não entram
       neste filtro porque a grafia deles é diferente. */

-- Conferência: mostra os registros desses três produtos
SELECT id, produto, valor_unitario FROM tb_vendas_agro
WHERE produto IN ('Milho Safrinha', 'Soja Premium', 'Ração Bovina 25kg')
ORDER BY produto, id;

-- Exclusão dos duplicados
DELETE FROM tb_vendas_agro
WHERE id > 50
  AND produto IN ('Milho Safrinha', 'Soja Premium', 'Ração Bovina 25kg');

-- Conferência: deve mostrar 72 registros
SELECT COUNT(*) AS total_apos_q01 FROM tb_vendas_agro;


/* 02. Corrigir os nomes de produto com erro de digitação */

-- Conferência: mostra os 5 registros com nome errado
SELECT id, produto FROM tb_vendas_agro
WHERE produto IN ('Milhho Safrinha', 'Sojjja Premium', 'Racão Bovina 25kg',
                  'Fertilizanti NPK', 'Insetcida Power');

-- Um UPDATE por produto, com o nome antigo no filtro e o correto no SET
UPDATE tb_vendas_agro SET produto = 'Milho Safrinha'
WHERE produto = 'Milhho Safrinha';

UPDATE tb_vendas_agro SET produto = 'Soja Premium'
WHERE produto = 'Sojjja Premium';

UPDATE tb_vendas_agro SET produto = 'Ração Bovina 25kg'
WHERE produto = 'Racão Bovina 25kg';

UPDATE tb_vendas_agro SET produto = 'Fertilizante NPK'
WHERE produto = 'Fertilizanti NPK';

UPDATE tb_vendas_agro SET produto = 'Inseticida Power'
WHERE produto = 'Insetcida Power';


/* 03. Corrigir os nomes de fornecedor */

-- Conferência: mostra os registros com fornecedor errado
SELECT id, fornecedor FROM tb_vendas_agro
WHERE fornecedor IN ('Campo Vrede', 'NutriCamp', 'Bio Planti');

-- Cada UPDATE troca apenas a grafia errada pela oficial
UPDATE tb_vendas_agro SET fornecedor = 'Campo Verde'
WHERE fornecedor = 'Campo Vrede';

UPDATE tb_vendas_agro SET fornecedor = 'NutriCampo'
WHERE fornecedor = 'NutriCamp';

UPDATE tb_vendas_agro SET fornecedor = 'BioPlant'
WHERE fornecedor = 'Bio Planti';


/* 04. Corrigir os valores unitários inconsistentes.
       O filtro de cada UPDATE usa a faixa de valor errada, assim o
       comando atinge somente o registro problemático. */

-- Conferência: mostra valores zerados, negativos ou fora do padrão
SELECT id, produto, valor_unitario FROM tb_vendas_agro
WHERE valor_unitario <= 0
   OR valor_unitario < 10
   OR valor_unitario > 5000;

-- Soja Exportação estava com valor muito baixo
UPDATE tb_vendas_agro SET valor_unitario = 160.00
WHERE produto = 'Soja Exportação' AND valor_unitario < 10;

-- Fungicida Premium estava com valor extremamente alto
UPDATE tb_vendas_agro SET valor_unitario = 950.00
WHERE produto = 'Fungicida Premium' AND valor_unitario > 5000;

-- Calcário Premium estava com valor negativo
UPDATE tb_vendas_agro SET valor_unitario = 55.50
WHERE produto = 'Calcário Premium' AND valor_unitario < 0;

-- Adubo Nitrogenado estava com valor zerado
UPDATE tb_vendas_agro SET valor_unitario = 275.00
WHERE produto = 'Adubo Nitrogenado' AND valor_unitario = 0;


/* 05. Corrigir as quantidades negativa e zerada */

-- Conferência: mostra as quantidades inválidas
SELECT id, produto, quantidade FROM tb_vendas_agro
WHERE quantidade <= 0;

-- Milho Tradicional estava com quantidade negativa
UPDATE tb_vendas_agro SET quantidade = 170
WHERE produto = 'Milho Tradicional' AND quantidade < 0;

-- Ração Ovina estava com quantidade zerada
UPDATE tb_vendas_agro SET quantidade = 66
WHERE produto = 'Ração Ovina' AND quantidade = 0;


/* 06. Padronizar os estados escritos por extenso */

-- Conferência: mostra os registros fora do padrão de sigla
SELECT id, produto, estado FROM tb_vendas_agro
WHERE estado IN ('PARANA', 'SÃO PAULO');

UPDATE tb_vendas_agro SET estado = 'PR' WHERE estado = 'PARANA';
UPDATE tb_vendas_agro SET estado = 'SP' WHERE estado = 'SÃO PAULO';


/* 07. Padronizar as categorias sem acentuação */

-- Conferência: mostra as categorias fora do padrão oficial
SELECT id, produto, categoria FROM tb_vendas_agro
WHERE categoria IN ('Graos', 'Racao');

UPDATE tb_vendas_agro SET categoria = 'Grãos'  WHERE categoria = 'Graos';
UPDATE tb_vendas_agro SET categoria = 'Rações' WHERE categoria = 'Racao';


/* 08. Excluir registros com data posterior a 31/12/2025,
       que é a data limite do período operacional. */

-- Conferência: mostra os registros fora do período válido
SELECT id, produto, data_venda FROM tb_vendas_agro
WHERE data_venda > '2025-12-31';

-- Exclusão definitiva
DELETE FROM tb_vendas_agro
WHERE data_venda > '2025-12-31';

-- Conferência: deve mostrar 68 registros
SELECT COUNT(*) AS total_apos_q08 FROM tb_vendas_agro;


/* 09. Excluir os registros de teste.
       Neste ponto é esperado 0 registros afetados, porque os dois
       registros de teste tinham data inválida e saíram na questão 08.
       O comando é apresentado mesmo assim, como pede o enunciado. */

-- Conferência: mostra eventuais registros de teste restantes
SELECT id, produto, categoria, fornecedor FROM tb_vendas_agro
WHERE produto IN ('XXXXX', 'TESTE PRODUTO')
   OR categoria IN ('ERRO', 'TESTE')
   OR fornecedor IN ('DESCONHECIDO', 'TESTE');

-- Exclusão dos registros de teste
DELETE FROM tb_vendas_agro
WHERE produto IN ('XXXXX', 'TESTE PRODUTO')
   OR categoria IN ('ERRO', 'TESTE')
   OR fornecedor IN ('DESCONHECIDO', 'TESTE');


/* 10. Bloquear os defensivos com valor unitário acima de R$ 800,00.
       Os registros continuam cadastrados, apenas mudam de disponibilidade. */

-- Conferência: mostra os defensivos que serão bloqueados
SELECT id, produto, valor_unitario, estoque FROM tb_vendas_agro
WHERE categoria = 'Defensivos' AND valor_unitario > 800.00;

-- Atualização da coluna estoque para false
UPDATE tb_vendas_agro
SET estoque = false
WHERE categoria = 'Defensivos' AND valor_unitario > 800.00;

-- Conferência final da base tratada: 68 no total, 48 disponíveis e 20 bloqueados
SELECT COUNT(*) AS total, 
       SUM(CASE WHEN estoque = true THEN 1 ELSE 0 END) AS disponiveis,
       SUM(CASE WHEN estoque = false THEN 1 ELSE 0 END) AS indisponiveis
FROM tb_vendas_agro;


/* =============================================================
   PARTE 2 | RELATÓRIO GERENCIAL
   ============================================================= */

-- 01. Quantidade de produtos disponíveis para comercialização
SELECT COUNT(*) AS produtos_disponiveis
FROM tb_vendas_agro
WHERE estoque = true;

-- 02. Quantidade de produtos por fornecedor, do maior para o menor
SELECT fornecedor, COUNT(*) AS qtd_registros
FROM tb_vendas_agro
GROUP BY fornecedor
ORDER BY qtd_registros DESC;

-- 03. Os 10 produtos com maior valor unitário
SELECT produto, categoria, valor_unitario, estado
FROM tb_vendas_agro
ORDER BY valor_unitario DESC
LIMIT 10;

-- 04. Valor unitário médio por categoria, com duas casas decimais
SELECT categoria,
       ROUND(AVG(valor_unitario), 2) AS valor_unitario_medio
FROM tb_vendas_agro
GROUP BY categoria
ORDER BY valor_unitario_medio DESC;

-- 05. Quantidade de produtos por estado, do maior para o menor
SELECT estado, COUNT(*) AS qtd_registros
FROM tb_vendas_agro
GROUP BY estado
ORDER BY qtd_registros DESC;

-- 06. Sementes e Grãos que estão disponíveis em estoque
SELECT produto, categoria, quantidade, valor_unitario, estado
FROM tb_vendas_agro
WHERE categoria IN ('Sementes', 'Grãos')
  AND estoque = true
ORDER BY categoria, produto;

-- 07. Produtos com quantidade armazenada acima de 200 unidades
SELECT produto, quantidade, estado
FROM tb_vendas_agro
WHERE quantidade > 200
ORDER BY quantidade DESC;

-- 08. Valor potencial do estoque disponível: quantidade x valor unitário
SELECT ROUND(SUM(quantidade * valor_unitario), 2) AS valor_potencial_disponivel
FROM tb_vendas_agro
WHERE estoque = true;

-- 09. Categorias que possuem pelo menos um produto indisponível
SELECT categoria, COUNT(*) AS qtd_indisponiveis
FROM tb_vendas_agro
WHERE estoque = false
GROUP BY categoria
ORDER BY qtd_indisponiveis DESC;

-- 10. Vendas entre março e maio de 2025, em ordem de data
SELECT produto, categoria, data_venda, valor_unitario, estado
FROM tb_vendas_agro
WHERE data_venda BETWEEN '2025-03-01' AND '2025-05-31'
ORDER BY data_venda;


/* =============================================================
   PARTE 3 | KPIs
   Observação: o NULLIF evita erro de divisão por zero, devolvendo
   NULL quando o denominador for igual a zero.
   ============================================================= */

/* KPI 01 | Percentual de produtos disponíveis
   Objetivo: medir a fatia da base liberada para venda.
   Regra: disponíveis dividido pelo total de registros, vezes 100. */
SELECT ROUND(100.0 * SUM(CASE WHEN estoque = true THEN 1 ELSE 0 END)
             / NULLIF(COUNT(*), 0), 2) AS pct_disponiveis
FROM tb_vendas_agro;

/* KPI 02 | Valor potencial do estoque disponível
   Objetivo: dimensionar o valor financeiro pronto para venda.
   Regra: soma de quantidade x valor unitário, apenas com estoque true. */
SELECT ROUND(SUM(quantidade * valor_unitario), 2) AS valor_potencial
FROM tb_vendas_agro
WHERE estoque = true;

/* KPI 03 | Concentração do valor nos 5 produtos mais valiosos
   Objetivo: medir a dependência do valor em poucos itens.
   Regra: valor dos 5 maiores dividido pelo valor total disponível, vezes 100.
   Usa subquery porque precisa isolar os 5 maiores antes de somar. */
SELECT ROUND(100.0 * (
           SELECT SUM(quantidade * valor_unitario)
           FROM (
               SELECT quantidade, valor_unitario
               FROM tb_vendas_agro
               WHERE estoque = true
               ORDER BY quantidade * valor_unitario DESC
               LIMIT 5
           ) AS top5
       ) / NULLIF((SELECT SUM(quantidade * valor_unitario)
                   FROM tb_vendas_agro WHERE estoque = true), 0), 2) AS pct_top5
FROM tb_vendas_agro
LIMIT 1;

/* KPI 04 | Total de unidades armazenadas disponíveis
   Objetivo: medir o volume físico disponível.
   Regra: soma da coluna quantidade, apenas com estoque true. */
SELECT SUM(quantidade) AS total_unidades_disponiveis
FROM tb_vendas_agro
WHERE estoque = true;

/* KPI 05 | Concentração de fornecedores
   Objetivo: avaliar a dependência da carteira por fornecedor.
   Regra: registros do fornecedor dividido pelo total, vezes 100. */
SELECT fornecedor,
       COUNT(*) AS qtd_registros,
       ROUND(100.0 * COUNT(*) / NULLIF((SELECT COUNT(*) FROM tb_vendas_agro), 0), 2) AS pct_participacao
FROM tb_vendas_agro
GROUP BY fornecedor
ORDER BY qtd_registros DESC;

/* KPI 06 | Taxa de indisponibilidade por categoria
   Objetivo: identificar as categorias com maior bloqueio de venda.
   Regra: indisponíveis da categoria dividido pelo total da categoria, vezes 100. */
SELECT categoria,
       COUNT(*) AS total_categoria,
       SUM(CASE WHEN estoque = false THEN 1 ELSE 0 END) AS indisponiveis,
       ROUND(100.0 * SUM(CASE WHEN estoque = false THEN 1 ELSE 0 END)
             / NULLIF(COUNT(*), 0), 2) AS pct_indisponivel
FROM tb_vendas_agro
GROUP BY categoria
ORDER BY pct_indisponivel DESC;

/* KPI 07 | Valor médio por unidade disponível
   Objetivo: medir o valor médio carregado por unidade em estoque.
   Regra: valor potencial disponível dividido pelo total de unidades disponíveis. */
SELECT ROUND(SUM(quantidade * valor_unitario) / NULLIF(SUM(quantidade), 0), 2) AS valor_medio_unidade
FROM tb_vendas_agro
WHERE estoque = true;

/* KPI 08 | Percentual do valor de Defensivos bloqueado
   Objetivo: medir o impacto financeiro do bloqueio comercial.
   Regra: valor dos defensivos indisponíveis dividido pelo valor total da categoria. */
SELECT ROUND(100.0 * SUM(CASE WHEN estoque = false THEN quantidade * valor_unitario ELSE 0 END)
             / NULLIF(SUM(quantidade * valor_unitario), 0), 2) AS pct_defensivos_bloqueado
FROM tb_vendas_agro
WHERE categoria = 'Defensivos';

/* KPI 09 | Valor potencial disponível por estado
   Objetivo: comparar a distribuição regional do valor em estoque.
   Regra: soma de quantidade x valor unitário, agrupada por estado. */
SELECT estado,
       ROUND(SUM(quantidade * valor_unitario), 2) AS valor_potencial
FROM tb_vendas_agro
WHERE estoque = true
GROUP BY estado
ORDER BY valor_potencial DESC;

/* KPI 10 | Percentual de produtos com valor unitário acima da média
   Objetivo: medir o peso dos itens de alto valor na base.
   Regra: registros acima da média dividido pelo total, vezes 100.
   Usa subquery para calcular a média da base. */
SELECT ROUND(100.0 * SUM(CASE WHEN valor_unitario > (SELECT AVG(valor_unitario) FROM tb_vendas_agro)
                             THEN 1 ELSE 0 END)
             / NULLIF(COUNT(*), 0), 2) AS pct_acima_da_media
FROM tb_vendas_agro;

/* Fim do script. Executar de cima para baixo, em ambiente sem o banco. */