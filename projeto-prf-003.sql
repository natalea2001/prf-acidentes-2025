-- Imoplementação do modelo relacional 
-- 1. CRIACAO DAS TABELAS

CREATE TABLE tratado.acidente (
    id INTEGER PRIMARY KEY,
    data_inversa DATE,
    horario TIME,
    uf CHAR(2),
    municipio VARCHAR(100),
    causa_acidente VARCHAR(150),
    tipo_acidente VARCHAR(150),
    classificacao_acidente VARCHAR(50)
);

CREATE TABLE tratado.pessoa (
    pesid INTEGER PRIMARY KEY,
    sexo VARCHAR(20),
    idade SMALLINT
);

CREATE TABLE tratado.veiculo (
    id_veiculo INTEGER PRIMARY KEY,
    tipo_veiculo VARCHAR(100),
    marca VARCHAR(100),
    ano_fabricacao_veiculo SMALLINT
);

CREATE TABLE tratado.envolvimento (
    id_envolvimento INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    id_acidente INTEGER NOT NULL,
    pesid INTEGER,
    id_veiculo INTEGER,
    tipo_envolvido VARCHAR(50),
    estado_fisico VARCHAR(30),
    ilesos SMALLINT,
    feridos_leves SMALLINT,
    feridos_graves SMALLINT,
    mortos SMALLINT,
    FOREIGN KEY (id_acidente) REFERENCES tratado.acidente(id),
    FOREIGN KEY (pesid) REFERENCES tratado.pessoa(pesid),
    FOREIGN KEY (id_veiculo) REFERENCES tratado.veiculo(id_veiculo)
);


-- 2. INSERCAO DOS ACIDENTES

INSERT INTO tratado.acidente
SELECT DISTINCT
    id::INTEGER,
    NULLIF(data_inversa, '')::DATE,
    NULLIF(horario, '')::TIME,
    uf,
    municipio,
    causa_acidente,
    tipo_acidente,
    classificacao_acidente
FROM bruto.acidentes_2025
WHERE id IS NOT NULL
  AND TRIM(id) <> '';


-- 3. INSERCAO DAS PESSOAS

INSERT INTO tratado.pessoa (
    pesid,
    sexo,
    idade
)
SELECT
    pesid::INTEGER,
    MAX(sexo),
    NULLIF(MAX(NULLIF(idade, '')::SMALLINT), 0)
FROM bruto.acidentes_2025
WHERE pesid IS NOT NULL
  AND TRIM(pesid) <> ''
  AND pesid <> '0'
GROUP BY pesid;


-- 4. INSERCAO DOS VEICULOS

INSERT INTO tratado.veiculo
SELECT DISTINCT
    id_veiculo::INTEGER,
    tipo_veiculo,
    marca,
    NULLIF(ano_fabricacao_veiculo, '')::SMALLINT
FROM bruto.acidentes_2025
WHERE id_veiculo IS NOT NULL
  AND TRIM(id_veiculo) <> ''
  AND id_veiculo <> '0';


-- 5. INSERCAO DOS ENVOLVIMENTOS

INSERT INTO tratado.envolvimento (
    id_acidente,
    pesid,
    id_veiculo,
    tipo_envolvido,
    estado_fisico,
    ilesos,
    feridos_leves,
    feridos_graves,
    mortos
)
SELECT
    id::INTEGER,
    NULLIF(pesid, '0')::INTEGER,
    NULLIF(id_veiculo, '0')::INTEGER,
    tipo_envolvido,
    estado_fisico,
    NULLIF(ilesos, '')::SMALLINT,
    NULLIF(feridos_leves, '')::SMALLINT,
    NULLIF(feridos_graves, '')::SMALLINT,
    NULLIF(mortos, '')::SMALLINT
FROM bruto.acidentes_2025
WHERE id IS NOT NULL
  AND TRIM(id) <> '';


-- 6. CONFERENCIA DAS TABELAS

SELECT 'ACIDENTE' AS tabela, COUNT(*) AS total
FROM tratado.acidente

UNION ALL

SELECT 'PESSOA', COUNT(*)
FROM tratado.pessoa

UNION ALL

SELECT 'VEICULO', COUNT(*)
FROM tratado.veiculo

UNION ALL

SELECT 'ENVOLVIMENTO', COUNT(*)
FROM tratado.envolvimento;
