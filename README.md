Análise de Dados --- AgroTech Solutions

Documentação do projeto (README.md) --- repositório
analise_de_dados_agrotech

  -----------------------------------------------------------------------
  Item                                Informação
  ----------------------------------- -----------------------------------
  Disciplina                          Linguagem de Banco de Dados

  Curso                               Superior de Tecnologia em Análise e
                                      Desenvolvimento de Sistemas

  Instituição                         Faculdade de Tecnologia Senac São
                                      José dos Pinhais

  Professor                           Lucas Misael

  Integrantes                         Sirlei Branco Lima

  SGBD                                MySQL 8.0+

  Banco de dados                      agropecuaria_db

  Data de entrega                     24/11/2025
  -----------------------------------------------------------------------

Este documento corresponde ao conteúdo do arquivo README.md publicado na
raiz do repositório. As tabelas de código (blocos monoespaçados) devem
ser copiadas para o arquivo .md no GitHub.

# Sumário

1.  Visão geral

2.  Como executar

3.  Dicionário de dados

4.  Resultados do tratamento e do relatório gerencial

5.  Catálogo e resultados dos 10 KPIs

6.  Conclusão gerencial

7.  Estrutura do repositório

8.  Observações metodológicas

# 1. Visão geral

A AgroTech Solutions comercializa produtos agrícolas e estava
consolidando os dados de suas filiais em uma única base. Durante a
integração foram identificados registros duplicados, erros de digitação,
valores unitários incorretos, quantidades negativas, datas incompatíveis
e dados de teste --- problemas que comprometiam a confiabilidade dos
relatórios usados pela diretoria.

Este repositório reúne o script SQL que cria a base, carrega os dados,
executa o tratamento e produz as consultas gerenciais, além deste README
e da apresentação dos indicadores.

## O que foi feito em cada parte

  -----------------------------------------------------------------------
  Parte                               Conteúdo
  ----------------------------------- -----------------------------------
  Preparação da base                  Criação do banco agropecuaria_db,
                                      da tabela tb_vendas_agro e carga
                                      dos 75 registros.

  Parte 1 --- Limpeza e tratamento    10 questões: remoção de 3
                                      duplicidades; padronização de 5
                                      nomes de produtos, 3 fornecedores,
                                      2 estados e 2 categorias; correção
                                      de 4 valores unitários e 2
                                      quantidades; exclusão de 4
                                      registros com datas inválidas;
                                      verificação de registros de teste;
                                      bloqueio de 6 defensivos de alto
                                      valor.

  Parte 2 --- Relatório gerencial     10 consultas de análise:
                                      disponibilidade, participação de
                                      fornecedores, maiores valores
                                      unitários, médias por categoria,
                                      distribuição por estado e valor
                                      potencial do estoque.

  Parte 3 --- KPIs                    10 indicadores com objetivo, regra
                                      de cálculo, consulta SQL, resultado
                                      e interpretação gerencial,
                                      concluindo com a seleção dos 3 mais
                                      relevantes.
  -----------------------------------------------------------------------

# 2. Como executar

## Requisitos

MySQL 8.0 ou superior (MySQL Workbench, DBeaver, phpMyAdmin ou
terminal).

Um usuário com permissão de CREATE, INSERT, UPDATE e DELETE.

Não é necessário ter o banco da atividade criado: o script cria tudo.

## Passos

Abra o cliente MySQL e conecte-se ao servidor local.

Abra o arquivo AgroTech_Integrantes.sql deste repositório.

Execute o script completo de cima para baixo, sem interrupções.

Ao final, confira se os resultados retornados são iguais aos publicados
nas seções 4 e 5 deste README.

Pelo terminal:

mysql -u root -p \< AgroTech_Integrantes.sql

## Ordem interna do script

  -----------------------------------------------------------------------
  Seção                               Conteúdo obrigatório
  ----------------------------------- -----------------------------------
  Preparação da base                  CREATE DATABASE agropecuaria_db,
                                      USE, CREATE TABLE tb_vendas_agro,
                                      INSERT dos 75 registros

  Parte 1                             Questões 01 a 10, cada
                                      UPDATE/DELETE precedido do SELECT
                                      de conferência

  Parte 2                             Questões 01 a 10 do relatório
                                      gerencial

  Parte 3                             KPI 01 a KPI 10, comentados com
                                      nome, objetivo e regra de cálculo
  -----------------------------------------------------------------------

## Avisos de execução

As questões da Parte 1 são sequenciais: cada uma considera as alterações
das anteriores.

Não recarregue nem esvazie a base no meio da execução.

Antes de cada UPDATE ou DELETE, execute o SELECT com o mesmo filtro.

O script deve rodar em ambiente em que o banco agropecuaria_db ainda não
exista.

# 3. Dicionário de dados

Tabela: tb_vendas_agro

Finalidade: armazenar os registros de produtos comercializados pela
AgroTech Solutions, consolidando as filiais em uma única base após o
tratamento dos dados.

O que cada linha representa: um registro de produto vinculado a uma
filial, com seu fornecedor, categoria, quantidade armazenada, valor
unitário, estado e data de venda. A tabela não representa uma venda
individual: não há identificador de pedido, cliente nem custo do
produto. Um mesmo produto pode aparecer em mais de uma linha.

  ----------------------------------------------------------------------------------
  Coluna           Tipo            Descrição         Restrições e     Exemplo
                                                     regras           
  ---------------- --------------- ----------------- ---------------- --------------
  id               INT             Identificador     Chave primária;  23
                                   único do registro informado        
                                                     explicitamente   
                                                     na carga, sem    
                                                     AUTO_INCREMENT   

  produto          VARCHAR(100)    Nome comercial do Grafia e         Soja
                                   produto           acentuação       Exportação
                                                     padronizadas na  
                                                     Parte 1 (questão 
                                                     02); não pode    
                                                     conter XXXXX ou  
                                                     TESTE PRODUTO    

  categoria        VARCHAR(50)     Segmento ao qual  Valores          Grãos
                                   o produto         oficiais: Grãos, 
                                   pertence          Rações,          
                                                     Fertilizantes,   
                                                     Defensivos,      
                                                     Minerais,        
                                                     Sementes; Graos  
                                                     e Racao          
                                                     corrigidos na    
                                                     questão 07       

  fornecedor       VARCHAR(100)    Empresa           Campo Verde,     Campo Verde
                                   fornecedora do    NutriCampo e     
                                   produto           BioPlant         
                                                     padronizados na  
                                                     questão 03; não  
                                                     pode conter      
                                                     DESCONHECIDO ou  
                                                     TESTE            

  estado           VARCHAR(50)     Unidade           Declarada como   MT
                                   federativa da     VARCHAR(50), mas 
                                   filial            o padrão é a     
                                                     sigla de duas    
                                                     letras; PARANA → 
                                                     PR e SÃO PAULO → 
                                                     SP na questão 06 

  quantidade       INT             Unidades          Não pode ser     260
                                   armazenadas do    negativa nem     
                                   produto           zero para        
                                                     produtos que     
                                                     deveriam ter     
                                                     estoque;         
                                                     corrigida na     
                                                     questão 05       

  valor_unitario   DECIMAL(10,2)   Preço por         Não pode ser     160.00
                                   unidade, em reais negativo nem     
                                                     zero; valores    
                                                     fora do padrão   
                                                     comercial        
                                                     corrigidos na    
                                                     questão 04       

  data_venda       DATE            Data associada à  Período          2025-03-12
                                   operação do       operacional      
                                   registro          válido até       
                                                     31/12/2025;      
                                                     registros        
                                                     posteriores      
                                                     excluídos na     
                                                     questão 08       

  estoque          BOOLEAN         Indica se o       Valor padrão     TRUE
                                   produto está      TRUE; FALSE      
                                   disponível para   mantém o produto 
                                   comercialização   cadastrado, mas  
                                                     indisponível     
  ----------------------------------------------------------------------------------

## Como interpretar quantidade, estoque e data_venda

quantidade é o número de unidades armazenadas, não a quantidade de
registros. Um registro com quantidade = 260 representa 260 unidades
daquele produto naquela filial. Para contar produtos cadastrados, conte
registros (sem DISTINCT, salvo indicação contrária).

estoque é um indicador lógico de disponibilidade, não um saldo numérico.
FALSE não remove o produto do catálogo --- apenas o marca como
indisponível para venda, por decisão comercial (caso do bloqueio dos
defensivos de alto valor na questão 10).

data_venda indica a data associada à operação do registro e serve para
recortes de período (ex.: março a maio de 2025). Não representa a data
de entrada do produto no estoque.

# 4. Resultados do tratamento e do relatório gerencial

## 4.1 Principais correções da Parte 1

  --------------------------------------------------------------------------
  Questão           Problema          Correção aplicada    Registros
                    identificado                           afetados
  ----------------- ----------------- -------------------- -----------------
  01                Produtos          Exclusão dos IDs 51, 3 removidos
                    estratégicos      52 e 53 (Milho       
                    duplicados na     Safrinha, Soja       
                    sincronização     Premium, Ração       
                    entre filiais     Bovina 25kg),        
                                      preservando os       
                                      originais de menores 
                                      IDs (1, 2 e 3)       

  02                Nomes de produtos Milhho Safrinha →    5 atualizados
                    com erros         Milho Safrinha;      
                    ortográficos      Sojjja Premium →     
                                      Soja Premium; Racão  
                                      Bovina 25kg → Ração  
                                      Bovina 25kg;         
                                      Fertilizanti NPK →   
                                      Fertilizante NPK;    
                                      Insetcida Power →    
                                      Inseticida Power     

  03                Fornecedores com  Campo Vrede → Campo  3 atualizados
                    grafia incorreta  Verde; NutriCamp →   
                                      NutriCampo; Bio      
                                      Planti → BioPlant    

  04                Valores unitários Soja Exportação (ID  4 atualizados
                    negativos,        62) 1,99 → 160,00;   
                    zerados ou fora   Fungicida Premium    
                    do padrão         (63) 99999,99 →      
                                      950,00; Calcário     
                                      Premium (64) -45,00  
                                      → 55,50; Adubo       
                                      Nitrogenado (65)     
                                      0,00 → 275,00        

  05                Quantidades       Milho Tradicional    2 atualizados
                    negativas e       (66) -10 → 170;      
                    zeradas           Ração Ovina (67) 0 → 
                                      66                   

  06                Estados por       PARANA → PR; SÃO     2 atualizados
                    extenso           PAULO → SP           

  07                Categorias sem    Graos → Grãos; Racao 2 atualizados
                    acentuação        → Rações             

  08                Datas posteriores Exclusão dos IDs 72  4 removidos
                    ao período        (2035-01-01), 73     
                    operacional       (2028-12-30), 74     
                                      (2040-01-01) e 75    
                                      (2099-01-01)         

  09                Dados de teste    Comando executado    0 removidos
                    inseridos pela    sobre produto        
                    equipe de         XXXXX/TESTE PRODUTO, 
                    desenvolvimento   categoria ERRO/TESTE 
                                      e fornecedor         
                                      DESCONHECIDO/TESTE   
                                      --- nenhum registro  
                                      encontrado, pois os  
                                      IDs 74 e 75 já       
                                      haviam sido          
                                      excluídos na questão 
                                      08                   

  10                Defensivos de     estoque → FALSE para 6 atualizados
                    alto valor sob    categoria =          
                    reavaliação       'Defensivos' e       
                    estratégica       valor_unitario \>    
                                      800 (IDs 25, 30, 44, 
                                      49, 63 e 69)         
  --------------------------------------------------------------------------

## 4.2 Comparativo antes e depois da limpeza

  Momento                                              Registros
  ---------------------------------------------------- -----------
  Base original (após a carga)                         75
  Base tratada (após a Parte 1)                        68
  Registros removidos no total                         7
  Redução percentual da base                           9,33 %
  Duplicidades removidas (questão 01)                  3
  Registros com data inválida removidos (questão 08)   4
  Registros de teste remanescentes (questão 09)        0

O volume caiu de 75 para 68 registros (−9,33 %), sem perda de registros
válidos. As 18 linhas restantes afetadas por padronização e correção de
valores não reduziram a contagem --- apenas corrigiram o conteúdo de
registros que já eram válidos.

## 4.3 Principais resultados do relatório gerencial (Parte 2)

  -----------------------------------------------------------------------
  Consulta                O que apurou            Resultado
  ----------------------- ----------------------- -----------------------
  01\. Produtos           Registros com estoque = 48 registros (70,59 %
  disponíveis             TRUE                    da base)

  02\. Participação dos   Ranking por número de   Campo Verde 16,
  fornecedores            registros               NutriCampo 14, AgroSul
                                                  11, Solo Forte 10,
                                                  BioPlant 9, AgroMax 8

  03\. Maiores valores    Top 10 por              Todos os 10 são da
  unitários               valor_unitario          categoria Defensivos;
                                                  líder Herbicida
                                                  Platinum com R\$ 980,00

  04\. Valor médio por    Média de valor_unitario Defensivos R\$ 739,91;
  categoria                                       Fertilizantes R\$
                                                  296,74; Grãos R\$
                                                  136,02; Sementes R\$
                                                  117,44; Rações R\$
                                                  113,68; Minerais R\$
                                                  58,17

  05\. Distribuição por   Registros por UF        MT 14, PR 12, GO 11, MS
  estado                                          8, SC 7, SP 7, RS 6, MG
                                                  3

  06\. Sementes e grãos   Categorias Sementes e   18 registros (13 de
  disponíveis             Grãos com estoque       Grãos e 5 de Sementes)

  07\. Grande quantidade  quantidade \> 200       11 registros, liderados
  armazenada                                      por Calcário Fino (340)
                                                  e Calcário Rural (330)

  08\. Valor potencial do SUM(quantidade ×        R\$ 769.784,00
  estoque                 valor_unitario) com     
                          estoque = TRUE          

  09\. Indisponíveis por  Categorias com ao menos 6 categorias ---
  categoria               um FALSE                Defensivos 7, Sementes
                                                  4, Grãos 3,
                                                  Fertilizantes 3, Rações
                                                  2, Minerais 1

  10\. Vendas entre março BETWEEN '2025-03-01'    51 registros
  e maio/2025             AND '2025-05-31'        
  -----------------------------------------------------------------------

Leitura dos números

A base tratada tem 68 registros, dos quais 48 estão disponíveis (70,59
%). O valor potencial disponível é de R\$ 769.784,00, concentrado em
Grãos (43,91 %) e nas regiões de Mato Grosso e Mato Grosso do Sul. A
categoria Defensivos, embora represente apenas 20,59 % dos registros,
tem o maior valor unitário médio (R\$ 739,91) e a maior taxa de bloqueio
(50,00 %) --- é também a única categoria presente no top 10 de preços.

# 5. Catálogo e resultados dos 10 KPIs

Base de cálculo: tb_vendas_agro após a conclusão da Parte 1 --- 68
registros.

Regras gerais aplicadas a todos os indicadores:

Percentuais e valores monetários com duas casas decimais.

Divisões por zero tratadas com NULLIF(denominador, 0), evitando erro de
execução.

Percentuais sempre com numerador e denominador explícitos na regra de
cálculo.

Cada KPI informa se considera todos os registros ou apenas os
disponíveis (estoque = TRUE).

A expressão quantidade × valor_unitario é chamada de valor potencial do
estoque.

Os códigos KPI 01 a KPI 10 são os mesmos usados nos comentários do .sql
e nos slides.

## 5.1 Quadro-resumo

  --------------------------------------------------------------------------------------------
  Código      KPI                 Tema              Unidade     Escopo          Resultado
  ----------- ------------------- ----------------- ----------- --------------- --------------
  KPI 01      Índice de           Disponibilidade   \%          Todos os        70,59 %
              disponibilidade do                                registros       
              catálogo                                                          

  KPI 02      Taxa de             Disponibilidade   \%          Todos, por      Defensivos
              indisponibilidade                                 categoria       50,00 %
              por categoria                                                     (maior)

  KPI 03      Valor potencial do  Valor financeiro  R\$         Apenas          R\$ 769.784,00
              estoque disponível                                disponíveis     

  KPI 04      Valor potencial     Valor financeiro  R\$         Apenas          R\$ 16.037,17
              médio por registro                                disponíveis     
              disponível                                                        

  KPI 05      Volume total de     Estoque e         unidades    Todos os        7.387 (5.681
              unidades            logística                     registros       disponíveis)
              armazenadas                                                       

  KPI 06      Índice de           Fornecedores      \%          Todos os        23,53 % (Campo
              concentração do                                   registros       Verde)
              maior fornecedor                                                  

  KPI 07      Participação das    Categorias        \%          Apenas          Grãos 43,91 %
              categorias no valor                               disponíveis     (maior)
              potencial                                                         

  KPI 08      Valor potencial por Categorias e      R\$ e %     Apenas          MT R\$
              estado e            estados                       disponíveis     248.857,20
              participação                                                      (32,33 %)
              regional                                                          

  KPI 09      Valor unitário      Categorias        R\$         Todos os        Defensivos R\$
              médio por categoria                               registros       739,91 (maior)

  KPI 10      Capital imobilizado Valor financeiro  R\$         Apenas          R\$ 108.950,00
              em defensivos                                     indisponíveis   
              bloqueados                                                        
  --------------------------------------------------------------------------------------------

## 5.2 Detalhamento dos indicadores

### KPI 01 --- Índice de disponibilidade do catálogo

Objetivo: medir a parcela do catálogo efetivamente apta à
comercialização.

Tabela e colunas: tb_vendas_agro --- id, estoque.

Regra de cálculo: COUNT(estoque = TRUE) × 100 / NULLIF(COUNT(\*), 0).

Numerador e denominador: 48 registros disponíveis sobre 68 registros
totais.

Filtros: nenhum --- considera todos os registros.

Unidade: percentual (%). Resultado: 70,59 %.

Interpretação gerencial: quase 30 % do catálogo está fora de venda. Com
20 registros indisponíveis e 29,41 % de bloqueio, a diretoria perde
variedade ofertada justamente em segmentos de maior valor unitário, o
que limita o mix disponível ao cliente.

### KPI 02 --- Taxa de indisponibilidade por categoria

Objetivo: identificar em quais segmentos o bloqueio de produtos se
concentra.

Tabela e colunas: categoria, estoque.

Regra de cálculo: por categoria, COUNT(estoque = FALSE) × 100 /
NULLIF(COUNT(\*), 0).

Numerador e denominador: registros com estoque = FALSE na categoria
sobre o total de registros da categoria.

Filtros: todos os registros, GROUP BY categoria, ORDER BY taxa
decrescente.

Unidade: percentual (%).

Resultado: a seguir.

  Categoria       Indisponíveis   Total   Taxa
  --------------- --------------- ------- ---------
  Defensivos      7               14      50,00 %
  Sementes        4               9       44,44 %
  Fertilizantes   3               9       33,33 %
  Grãos           3               16      18,75 %
  Rações          2               13      15,38 %
  Minerais        1               7       14,29 %

Interpretação gerencial: o bloqueio não é pontual, está concentrado em
Defensivos (metade da categoria) e Sementes (quase metade). Minerais e
Rações estão praticamente liberados. A decisão indicada é revisar o
bloqueio dos defensivos antes de ampliar compras desses dois segmentos.

### KPI 03 --- Valor potencial do estoque disponível

Objetivo: dimensionar o valor financeiro disponível para venda.

Tabela e colunas: quantidade, valor_unitario, estoque.

Regra de cálculo: SUM(quantidade × valor_unitario).

Filtros: apenas estoque = TRUE.

Unidade: reais (R$). Resultado: R$ 769.784,00.

Interpretação gerencial: é o capital efetivamente exposto à venda. Como
Grãos respondem por 43,91 % desse total, qualquer oscilação de preço ou
de escoamento do grão afeta quase metade do valor disponível da empresa
--- o que exige acompanhamento comercial prioritário desse segmento.

### KPI 04 --- Valor potencial médio por registro disponível

Objetivo: diferenciar um catálogo de alto valor unitário de um catálogo
pulverizado.

Tabela e colunas: quantidade, valor_unitario, estoque.

Regra de cálculo: AVG(quantidade × valor_unitario).

Filtros: apenas estoque = TRUE.

Unidade: reais (R$). Resultado: R$ 16.037,17, equivalente a R\$
769.784,00 dividido por 48 registros.

Interpretação gerencial: cada item disponível carrega, em média, mais de
R\$ 16 mil em valor potencial. Isso indica um portfólio de ticket alto e
poucos itens: a perda de um único registro disponível tem impacto
financeiro relevante, o que reforça a importância do controle de
estoque.

### KPI 05 --- Volume total de unidades armazenadas

Objetivo: medir o volume físico estocado e sua divisão entre disponível
e bloqueado.

Tabela e colunas: quantidade, estoque.

Regra de cálculo: SUM(quantidade), com agregação condicional por
estoque.

Filtros: todos os registros.

Unidade: unidades. Resultado: 7.387 unidades --- 5.681 disponíveis e
1.706 bloqueadas (23,09 %).

Interpretação gerencial: a operação tem volume físico concentrado em
Calcário (340, 330, 310 e 300 unidades) e em Soja/Milho de exportação.
Quase um quarto das unidades está retido, o que pressiona o giro do
estoque e o custo de armazenagem sem gerar receita.

### KPI 06 --- Índice de concentração do maior fornecedor

Objetivo: medir a dependência da base em relação a um único fornecedor.

Tabela e colunas: fornecedor, id.

Regra de cálculo: (registros do fornecedor com maior volume × 100) /
NULLIF(total de registros, 0), com subquery para obter o maior volume.

Numerador e denominador: 16 registros sobre 68 registros.

Filtros: todos os registros.

Unidade: percentual (%). Resultado: 23,53 % --- Campo Verde.

Interpretação gerencial: o maior fornecedor responde por quase um quarto
do catálogo, seguido de perto por NutriCampo (20,59 %). A concentração
não é crítica, mas os dois primeiros somam 44,12 % dos registros:
interrupção em um deles afetaria quase metade da base, o que justifica
plano de homologação de fornecedores alternativos.

### KPI 07 --- Participação das categorias no valor potencial

Objetivo: identificar quais segmentos sustentam o valor disponível para
venda.

Tabela e colunas: categoria, quantidade, valor_unitario, estoque.

Regra de cálculo: (valor potencial da categoria × 100) / NULLIF(valor
potencial total, 0), com subquery para o total.

Filtros: apenas estoque = TRUE, GROUP BY categoria.

Unidade: percentual (%).

Resultado: a seguir.

  Categoria       Valor potencial   Participação
  --------------- ----------------- --------------
  Grãos           R\$ 338.018,00    43,91 %
  Fertilizantes   R\$ 120.755,00    15,69 %
  Defensivos      R\$ 101.155,00    13,14 %
  Rações          R\$ 92.089,20     11,96 %
  Minerais        R\$ 77.968,00     10,13 %
  Sementes        R\$ 39.798,80     5,17 %
  Total           R\$ 769.784,00    100,00 %

Interpretação gerencial: Grãos sozinho vale mais que a soma de
Fertilizantes, Defensivos e Rações juntos em participação relativa. A
decisão que isso apoia é concentrar esforço comercial e negociação de
frete no grão, mantendo Fertilizantes e Defensivos como segundo bloco de
atenção.

### KPI 08 --- Valor potencial por estado e participação regional

Objetivo: comparar as regiões por valor disponível, orientando logística
e alocação.

Tabela e colunas: estado, quantidade, valor_unitario, estoque.

Regra de cálculo: SUM(quantidade × valor_unitario) por estado e (valor
do estado × 100) / NULLIF(valor total, 0).

Filtros: apenas estoque = TRUE, GROUP BY estado, ORDER BY valor
decrescente.

Unidade: reais (R\$) e percentual (%).

Resultado: a seguir.

  Estado   Valor potencial   Participação
  -------- ----------------- --------------
  MT       R\$ 248.857,20    32,33 %
  MS       R\$ 147.160,00    19,12 %
  PR       R\$ 133.660,10    17,36 %
  GO       R\$ 105.582,20    13,72 %
  SP       R\$ 41.570,00     5,40 %
  SC       R\$ 36.200,00     4,70 %
  RS       R\$ 30.815,50     4,00 %
  MG       R\$ 25.939,00     3,37 %

Interpretação gerencial: MT, MS e PR concentram 68,81 % do valor
disponível. A decisão apoiada é priorizar capacidade logística e
atendimento no Centro-Oeste e no Paraná, mantendo SP, SC, RS e MG como
mercado secundário de manutenção.

### KPI 09 --- Valor unitário médio por categoria

Objetivo: comparar o posicionamento de preço entre os segmentos do
catálogo.

Tabela e colunas: categoria, valor_unitario.

Regra de cálculo: AVG(valor_unitario), GROUP BY categoria.

Filtros: todos os registros, ORDER BY média decrescente.

Unidade: reais (R$). Resultado: Defensivos R$ 739,91; Fertilizantes R\$
296,74; Grãos R\$ 136,02; Sementes R\$ 117,44; Rações R\$ 113,68;
Minerais R\$ 58,17.

Interpretação gerencial: Defensivos têm preço médio 5,4 vezes maior que
Rações e Minerais. Isso confirma que o bloqueio de defensivos atinge
justamente o segmento de maior valor agregado, e orienta negociação de
compra com foco em margem nesses itens.

### KPI 10 --- Capital imobilizado em defensivos bloqueados

Objetivo: medir o valor parado no bloqueio comercial dos defensivos de
alto valor.

Tabela e colunas: categoria, quantidade, valor_unitario, estoque.

Regra de cálculo: SUM(quantidade × valor_unitario).

Filtros: categoria = 'Defensivos' e estoque = FALSE.

Unidade: reais (R$). Resultado: R$ 108.950,00 em 7 registros.

Interpretação gerencial: o bloqueio retém R\$ 108.950,00, o equivalente
a 14,15 % de todo o valor potencial disponível (R\$ 769.784,00). A
decisão apoiada é fixar um prazo de reavaliação para os defensivos
bloqueados: manter o bloqueio sem data definida deixa esse capital
inativo dentro do estoque.

# 6. Conclusão gerencial

Os três KPIs mais relevantes para a diretoria, considerando os
resultados apurados:

1.  KPI 03 --- Valor potencial do estoque disponível (R\$ 769.784,00).

É o indicador que traduz a base em valor econômico. Mostra que a empresa
tem quase R\$ 770 mil disponíveis para venda, mas concentrados em Grãos
(43,91 %) e no Centro-Oeste.

Decisão apoiada: priorizar comercialização e negociação de escoamento de
grãos em MT e MS, segmento e região de maior peso financeiro.

2.  KPI 10 --- Capital imobilizado em defensivos bloqueados (R\$
    108.950,00).

Revela um problema concreto: 14,15 % do valor potencial disponível está
parado por decisão interna, na categoria de maior preço médio (R\$
739,91).

Decisão apoiada: definir prazo e critério de reavaliação do bloqueio dos
defensivos acima de R\$ 800,00, liberando ou descartando esse estoque
para não imobilizar capital.

3.  KPI 02 --- Taxa de indisponibilidade por categoria (Defensivos 50,00
    % e Sementes 44,44 %).

Complementa os dois primeiros ao mostrar onde o bloqueio se concentra.
Não é um problema difuso: metade de Defensivos e quase metade de
Sementes estão indisponíveis, enquanto Minerais (14,29 %) e Rações
(15,38 %) operam quase integralmente.

Decisão apoiada: direcionar a revisão comercial para esses dois
segmentos antes de ampliar compras.

## Recomendações à diretoria

Reavaliar o bloqueio dos defensivos com valor acima de R\$ 800,00, que
retém R\$ 108.950,00 --- equivalente a 14,15 % do valor disponível.

Manter o foco comercial em Grãos e nas regiões MT, MS e PR, que somam
68,81 % do valor potencial disponível.

Ampliar a homologação de fornecedores: Campo Verde e NutriCampo juntos
respondem por 44,12 % dos registros.

Verificar o estoque físico de Calcário, que aparece com 4 registros
acima de 300 unidades e valor unitário médio baixo (R\$ 58,17 na
categoria Minerais).

# 7. Estrutura do repositório

A estrutura de arquivos do repositório é a seguinte:

analise_de_dados_agrotech/ ├── README.md \# Documentação do projeto
(este arquivo) ├── AgroTech_Integrantes.sql \# Banco, carga, Parte 1,
Parte 2 e KPIs 01 a 10 └── AgroTech_KPIs_Integrantes.pptx \#
Apresentação dos 10 KPIs

# 8. Observações metodológicas

quantidade × valor_unitario representa o valor potencial do estoque. Não
deve ser apresentado como faturamento ou lucro, pois a base não informa
custos nem a quantidade efetivamente vendida em cada operação.

Não foram criados indicadores que dependam de dados inexistentes na
tabela, como margem de lucro, satisfação do cliente ou prazo de entrega.

Termos como "alto", "baixo" ou "crítico" são usados sempre com o
critério de comparação explícito --- ou seja, comparando categorias,
estados ou fornecedores entre si.

Metas ou faixas de referência propostas pelo grupo são sugestões, não
parâmetros fornecidos pela empresa.

Os resultados publicados neste README correspondem às consultas do
arquivo .sql e à apresentação em slides.

A questão 09 da Parte 1 não encontrou registros porque os IDs 74 e 75 já
haviam sido excluídos pela questão 08 (datas 2040 e 2099) ---
comportamento previsto no enunciado.
