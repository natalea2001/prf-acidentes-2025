
-- =====================================================
-- 1. CORREÇÃO DOS DADOS
-- =====================================================

-- Corrigir acentuação das classificações
UPDATE tratado.acidente
SET classificacao_acidente =
    translate(classificacao_acidente, 'ćķ', 'ãí');

-- Corrigir acentuação dos tipos de acidentes
UPDATE tratado.acidente
SET tipo_acidente =
    translate(tipo_acidente, 'ćķēįźā', 'ãíçáêâ');

-- Corrigir acentuação das causas dos acidentes
UPDATE tratado.acidente
SET causa_acidente =
    translate(causa_acidente, 'ćķēįźā', 'ãíçáêâ');


-- Criar coluna para o dia da semana
ALTER TABLE tratado.acidente
ADD COLUMN IF NOT EXISTS dia_semana VARCHAR(20);

-- Preencher os dias da semana em português
UPDATE tratado.acidente
SET dia_semana =
    CASE EXTRACT(ISODOW FROM data_inversa)
        WHEN 1 THEN 'Segunda-feira'
        WHEN 2 THEN 'Terça-feira'
        WHEN 3 THEN 'Quarta-feira'
        WHEN 4 THEN 'Quinta-feira'
        WHEN 5 THEN 'Sexta-feira'
        WHEN 6 THEN 'Sábado'
        WHEN 7 THEN 'Domingo'
    END;


-- =====================================================
-- 2. ANÁLISE DAS PESSOAS
-- =====================================================

-- Distribuição por sexo
SELECT
    sexo,
    COUNT(*) AS total_pessoas
FROM tratado.pessoa
GROUP BY sexo
ORDER BY total_pessoas DESC;


-- Estatísticas descritivas da idade
SELECT
    COUNT(*) AS total_pessoas,
    ROUND(AVG(idade), 2) AS media,
    PERCENTILE_CONT(0.5)
        WITHIN GROUP (ORDER BY idade) AS mediana,
    ROUND(STDDEV(idade), 2) AS desvio_padrao,
    MIN(idade) AS idade_minima,
    MAX(idade) AS idade_maxima
FROM tratado.pessoa
WHERE idade BETWEEN 1 AND 100;


-- Distribuição por faixa etária
SELECT
    CASE
        WHEN idade BETWEEN 1 AND 17 THEN '01-17 anos'
        WHEN idade BETWEEN 18 AND 29 THEN '18-29 anos'
        WHEN idade BETWEEN 30 AND 44 THEN '30-44 anos'
        WHEN idade BETWEEN 45 AND 59 THEN '45-59 anos'
        ELSE '60 anos ou mais'
    END AS faixa_etaria,
    COUNT(*) AS total_pessoas
FROM tratado.pessoa
WHERE idade BETWEEN 1 AND 100
GROUP BY 1
ORDER BY MIN(idade);


-- =====================================================
-- 3. ANÁLISE DOS ACIDENTES
-- =====================================================

-- Classificação dos acidentes
SELECT
    classificacao_acidente,
    COUNT(*) AS total_acidentes
FROM tratado.acidente
GROUP BY classificacao_acidente
ORDER BY total_acidentes DESC;


-- Tipos de acidentes mais frequentes
SELECT
    tipo_acidente,
    COUNT(*) AS total_acidentes
FROM tratado.acidente
GROUP BY tipo_acidente
ORDER BY total_acidentes DESC;


-- Dez principais causas dos acidentes
SELECT
    causa_acidente,
    COUNT(*) AS total_acidentes
FROM tratado.acidente
GROUP BY causa_acidente
ORDER BY total_acidentes DESC
LIMIT 10;


-- Distribuição dos acidentes por estado
SELECT
    uf,
    COUNT(*) AS total_acidentes
FROM tratado.acidente
GROUP BY uf
ORDER BY total_acidentes DESC;


-- Distribuição dos acidentes por dia da semana
SELECT
    dia_semana,
    COUNT(*) AS total_acidentes
FROM tratado.acidente
GROUP BY dia_semana
ORDER BY MIN(EXTRACT(ISODOW FROM data_inversa));

-----------------------------------------------------------


SELECT
    tipo_acidente,
    classificacao_acidente,
    COUNT(*) AS total_acidentes
FROM tratado.acidente
GROUP BY tipo_acidente, classificacao_acidente
ORDER BY tipo_acidente, total_acidentes DESC;



SELECT
    p.sexo,
    e.estado_fisico,
    COUNT(*) AS total_registros
FROM tratado.pessoa p
JOIN tratado.envolvimento e
    ON p.pesid = e.pesid
GROUP BY p.sexo, e.estado_fisico
ORDER BY p.sexo, total_registros DESC;



SELECT
    CASE
        WHEN p.idade BETWEEN 1 AND 17 THEN '01-17 anos'
        WHEN p.idade BETWEEN 18 AND 29 THEN '18-29 anos'
        WHEN p.idade BETWEEN 30 AND 44 THEN '30-44 anos'
        WHEN p.idade BETWEEN 45 AND 59 THEN '45-59 anos'
        WHEN p.idade BETWEEN 60 AND 100 THEN '60 anos ou mais'
    END AS faixa_etaria,
    e.estado_fisico,
    COUNT(*) AS total_registros
FROM tratado.pessoa p
JOIN tratado.envolvimento e
    ON p.pesid = e.pesid
WHERE p.idade BETWEEN 1 AND 100
GROUP BY 1, e.estado_fisico
ORDER BY MIN(p.idade), total_registros DESC;



SELECT
    v.tipo_veiculo,
    COUNT(*) AS total_envolvimentos
FROM tratado.veiculo v
JOIN tratado.envolvimento e
    ON v.id_veiculo = e.id_veiculo
GROUP BY v.tipo_veiculo
ORDER BY total_envolvimentos DESC;



SELECT
    a.causa_acidente,
    COUNT(DISTINCT a.id) AS total_acidentes
FROM tratado.acidente a
JOIN tratado.envolvimento e
    ON a.id = e.id_acidente
WHERE a.classificacao_acidente = 'Com Vítimas Fatais'
GROUP BY a.causa_acidente
ORDER BY total_acidentes DESC
LIMIT 10;



