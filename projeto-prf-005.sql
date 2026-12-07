
-- CONSULTAS DE VALIDAÇÃO E EXPLORAÇÃO


-- Verificação de pessoas com idade superior a 100 anos

SELECT
    pesid,
    sexo,
    idade
FROM tratado.pessoa
WHERE idade > 100
ORDER BY idade DESC;


-- Distribuição das pessoas segundo o sexo

SELECT
    sexo,
    COUNT(*) AS total_pessoas
FROM tratado.pessoa
GROUP BY sexo
ORDER BY total_pessoas DESC;


-- Distribuição dos acidentes por município e UF

SELECT
    uf,
    municipio,
    COUNT(*) AS total_acidentes
FROM tratado.acidente
GROUP BY uf, municipio
ORDER BY total_acidentes DESC
LIMIT 10;



-- ANÁLISE DESCRITIVA DAS IDADES


-- Estatísticas descritivas das idades válidas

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


-- Distribuição das pessoas por faixa etária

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
GROUP BY faixa_etaria
ORDER BY MIN(idade);



-- ANÁLISE DOS ACIDENTES


-- Dez causas de acidentes mais frequentes

SELECT
    CASE causa_acidente
        WHEN 'Ausźncia de reaēćo do condutor'
            THEN 'Ausência de reação do condutor'
        WHEN 'Reaēćo tardia ou ineficiente do condutor'
            THEN 'Reação tardia ou ineficiente do condutor'
        WHEN 'Acessar a via sem observar a presenēa dos outros veķculos'
            THEN 'Acessar a via sem observar a presença dos outros veículos'
        WHEN 'Condutor deixou de manter distāncia do veķculo da frente'
            THEN 'Condutor deixou de manter distância do veículo da frente'
        WHEN 'Velocidade Incompatķvel'
            THEN 'Velocidade incompatível'
        WHEN 'Manobra de mudanēa de faixa'
            THEN 'Manobra de mudança de faixa'
        WHEN 'Ingestćo de įlcool pelo condutor'
            THEN 'Ingestão de álcool pelo condutor'
        WHEN 'Demais falhas mecānicas ou elétricas'
            THEN 'Demais falhas mecânicas ou elétricas'
        WHEN 'Transitar na contramćo'
            THEN 'Transitar na contramão'
        WHEN 'Condutor Dormindo'
            THEN 'Condutor dormindo'
        ELSE causa_acidente
    END AS causa_acidente,
    COUNT(*) AS total_acidentes
FROM tratado.acidente
GROUP BY 1
ORDER BY total_acidentes DESC
LIMIT 10;


-- Tipos de acidentes mais frequentes

SELECT
    CASE tipo_acidente
        WHEN 'Colisćo traseira'
            THEN 'Colisão traseira'
        WHEN 'Saķda de leito carroēįvel'
            THEN 'Saída de leito carroçável'
        WHEN 'Colisćo transversal'
            THEN 'Colisão transversal'
        WHEN 'Colisćo lateral mesmo sentido'
            THEN 'Colisão lateral mesmo sentido'
        WHEN 'Colisćo com objeto'
            THEN 'Colisão com objeto'
        WHEN 'Colisćo frontal'
            THEN 'Colisão frontal'
        WHEN 'Queda de ocupante de veķculo'
            THEN 'Queda de ocupante de veículo'
        WHEN 'Atropelamento de Pedestre'
            THEN 'Atropelamento de pedestre'
        WHEN 'Colisćo lateral sentido oposto'
            THEN 'Colisão lateral sentido oposto'
        WHEN 'Incźndio'
            THEN 'Incêndio'
        WHEN 'Atropelamento de Animal'
            THEN 'Atropelamento de animal'
        WHEN 'Eventos atķpicos'
            THEN 'Eventos atípicos'
        WHEN 'Derramamento de carga'
            THEN 'Derramamento de carga'
        ELSE tipo_acidente
    END AS tipo_acidente,
    COUNT(*) AS total_acidentes
FROM tratado.acidente
GROUP BY 1
ORDER BY total_acidentes DESC;


-- Acidentes segundo a classificação

SELECT
    classificacao_acidente,
    COUNT(*) AS total_acidentes
FROM tratado.acidente
GROUP BY classificacao_acidente
ORDER BY total_acidentes DESC;


-- Acidentes por unidade federativa

SELECT
    uf,
    COUNT(*) AS total_acidentes
FROM tratado.acidente
GROUP BY uf
ORDER BY total_acidentes DESC;


-- Distribuição dos acidentes ao longo dos meses

SELECT
    EXTRACT(MONTH FROM data_inversa) AS mes,
    COUNT(*) AS total_acidentes
FROM tratado.acidente
WHERE data_inversa IS NOT NULL
GROUP BY EXTRACT(MONTH FROM data_inversa)
ORDER BY mes;


--  distribuição dos acidentes por dia da semana

SELECT
    CASE EXTRACT(ISODOW FROM data_inversa)
        WHEN 1 THEN 'Segunda-feira'
        WHEN 2 THEN 'Terça-feira'
        WHEN 3 THEN 'Quarta-feira'
        WHEN 4 THEN 'Quinta-feira'
        WHEN 5 THEN 'Sexta-feira'
        WHEN 6 THEN 'Sábado'
        WHEN 7 THEN 'Domingo'
    END AS dia_semana,
    COUNT(*) AS total_acidentes
FROM tratado.acidente
WHERE data_inversa IS NOT NULL
GROUP BY EXTRACT(ISODOW FROM data_inversa)
ORDER BY EXTRACT(ISODOW FROM data_inversa);




-- Distribuição dos envolvidos segundo sexo e estado físico

SELECT
    p.sexo,
    e.estado_fisico,
    COUNT(*) AS total_envolvimentos
FROM tratado.pessoa p
JOIN tratado.envolvimento e
    ON p.pesid = e.pesid
WHERE p.sexo NOT IN ('Não Informado', 'Ignorado')
GROUP BY p.sexo, e.estado_fisico
ORDER BY p.sexo, total_envolvimentos DESC;


-- Tipos de veículos mais envolvidos em acidentes

SELECT
    v.tipo_veiculo,
    COUNT(*) AS total_envolvimentos
FROM tratado.veiculo v
JOIN tratado.envolvimento e
    ON v.id_veiculo = e.id_veiculo
GROUP BY v.tipo_veiculo
ORDER BY total_envolvimentos DESC
LIMIT 10;


-- Distribuição dos envolvidos por faixa etária e estado físico

SELECT
    CASE
        WHEN p.idade BETWEEN 1 AND 17 THEN '01-17 anos'
        WHEN p.idade BETWEEN 18 AND 29 THEN '18-29 anos'
        WHEN p.idade BETWEEN 30 AND 44 THEN '30-44 anos'
        WHEN p.idade BETWEEN 45 AND 59 THEN '45-59 anos'
        WHEN p.idade BETWEEN 60 AND 100 THEN '60 anos ou mais'
        ELSE 'Não informado'
    END AS faixa_etaria,
    e.estado_fisico,
    COUNT(*) AS total_envolvimentos
FROM tratado.pessoa p
JOIN tratado.envolvimento e
    ON p.pesid = e.pesid
GROUP BY faixa_etaria, e.estado_fisico
ORDER BY faixa_etaria, total_envolvimentos DESC;
