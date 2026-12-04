
-- ============================================================
-- PROJETO: ANALISE DOS ACIDENTES DE TRANSITO - PRF 2025
-- ETAPA: EXPLORACAO DOS DADOS E DEFINICAO DO MODELO RELACIONAL
-- BANCO DE DADOS: PostgreSQL
-- ============================================================


-- Quantidade de pessoas e veiculos distintos
-- nos registros com pessoa identificada.

SELECT
    COUNT(DISTINCT pesid) AS pessoas,
    COUNT(DISTINCT id_veiculo) AS veiculos
FROM bruto.acidentes_2025
WHERE pesid <> '0';


-- Quantidade total de veiculos distintos.

SELECT COUNT(DISTINCT id_veiculo) AS veiculos
FROM bruto.acidentes_2025;


-- Quantidade de veiculos nos registros sem pessoa identificada.

SELECT COUNT(DISTINCT id_veiculo) AS veiculos
FROM bruto.acidentes_2025
WHERE pesid = '0';


-- Verifica se um mesmo identificador de veiculo
-- aparece associado a mais de um acidente.

SELECT
    id_veiculo,
    COUNT(DISTINCT id) AS acidentes
FROM bruto.acidentes_2025
GROUP BY id_veiculo
HAVING COUNT(DISTINCT id) > 1
LIMIT 10;


-- Repete a verificacao desconsiderando o identificador zero.

SELECT
    id_veiculo,
    COUNT(DISTINCT id) AS acidentes
FROM bruto.acidentes_2025
WHERE id_veiculo <> '0'
GROUP BY id_veiculo
HAVING COUNT(DISTINCT id) > 1
LIMIT 10;


-- Verifica se uma mesma pessoa aparece associada
-- a mais de um acidente.

SELECT
    pesid,
    COUNT(DISTINCT id) AS acidentes
FROM bruto.acidentes_2025
WHERE pesid <> '0'
GROUP BY pesid
HAVING COUNT(DISTINCT id) > 1
LIMIT 10;


-- Verifica se um mesmo identificador de pessoa
-- apresenta diferentes valores de sexo ou idade.

SELECT
    pesid,
    COUNT(DISTINCT sexo) AS sexos,
    COUNT(DISTINCT idade) AS idades
FROM bruto.acidentes_2025
WHERE pesid <> '0'
GROUP BY pesid
HAVING COUNT(DISTINCT sexo) > 1
    OR COUNT(DISTINCT idade) > 1
LIMIT 10;


-- Verifica se um mesmo veiculo apresenta divergencias
-- em tipo, marca ou ano de fabricacao.

SELECT
    id_veiculo,
    COUNT(DISTINCT tipo_veiculo) AS tipos,
    COUNT(DISTINCT marca) AS marcas,
    COUNT(DISTINCT ano_fabricacao_veiculo) AS anos
FROM bruto.acidentes_2025
WHERE id_veiculo <> '0'
GROUP BY id_veiculo
HAVING COUNT(DISTINCT tipo_veiculo) > 1
    OR COUNT(DISTINCT marca) > 1
    OR COUNT(DISTINCT ano_fabricacao_veiculo) > 1
LIMIT 10;


-- Verifica se um mesmo acidente apresenta divergencias
-- em data, UF, municipio, causa ou tipo.

SELECT
    id,
    COUNT(DISTINCT data_inversa) AS datas,
    COUNT(DISTINCT uf) AS estados,
    COUNT(DISTINCT municipio) AS municipios,
    COUNT(DISTINCT causa_acidente) AS causas,
    COUNT(DISTINCT tipo_acidente) AS tipos
FROM bruto.acidentes_2025
GROUP BY id
HAVING COUNT(DISTINCT data_inversa) > 1
    OR COUNT(DISTINCT uf) > 1
    OR COUNT(DISTINCT municipio) > 1
    OR COUNT(DISTINCT causa_acidente) > 1
    OR COUNT(DISTINCT tipo_acidente) > 1
LIMIT 10;


-- Verifica divergencias de horario e classificacao
-- para um mesmo acidente.

SELECT id
FROM bruto.acidentes_2025
GROUP BY id
HAVING COUNT(DISTINCT horario) > 1
    OR COUNT(DISTINCT classificacao_acidente) > 1
LIMIT 10;


-- Verifica se existem registros sem pessoa e sem veiculo
-- identificados simultaneamente.

SELECT COUNT(*) AS registros_sem_identificacao
FROM bruto.acidentes_2025
WHERE pesid = '0'
    AND id_veiculo = '0';


-- Quantidade de registros sem identificacao de pessoa
-- e de veiculo.

SELECT
    SUM(CASE WHEN pesid = '0' THEN 1 ELSE 0 END) AS sem_pessoa,
    SUM(CASE WHEN id_veiculo = '0' THEN 1 ELSE 0 END) AS sem_veiculo
FROM bruto.acidentes_2025;


-- Conta as combinacoes distintas de acidente, pessoa e veiculo.

SELECT COUNT(*) AS combinacoes_distintas
FROM (
    SELECT DISTINCT id, pesid, id_veiculo
    FROM bruto.acidentes_2025
) AS combinacoes;


-- Verifica se uma mesma combinacao de acidente, pessoa
-- e veiculo apresenta divergencias no tipo de envolvido
-- ou no estado fisico.

SELECT
    id,
    pesid,
    id_veiculo
FROM bruto.acidentes_2025
GROUP BY id, pesid, id_veiculo
HAVING COUNT(DISTINCT tipo_envolvido) > 1
    OR COUNT(DISTINCT estado_fisico) > 1
LIMIT 10;


-- Exibe exemplos de registros com alguma quantidade
-- de pessoas ilesas, feridas ou mortas diferente de zero.

SELECT
    id,
    pesid,
    id_veiculo,
    ilesos,
    feridos_leves,
    feridos_graves,
    mortos
FROM bruto.acidentes_2025
WHERE ilesos <> '0'
    OR feridos_leves <> '0'
    OR feridos_graves <> '0'
    OR mortos <> '0'
LIMIT 10;

