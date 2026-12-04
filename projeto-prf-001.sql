
-- ============================================================
-- PROJETO: Análise dos Acidentes de Trânsito da PRF - 2025
-- Arquivo: 02_criacao_tabelas.sql
-- Criação das tabelas para armazenamento dos dados
--            brutos disponibilizados pela Polícia Rodoviária
--            Federal (PRF).
-- ============================================================


-- O banco de dados foi organizado em dois schemas, criados
-- manualmente pela interface gráfica do pgAdmin:
--
-- bruto:
--    Armazena as tabelas originais importadas dos arquivos
--    disponibilizados pela Polícia Rodoviária Federal.
--
-- tratado:
--    Armazena a tabela preparada para as etapas de análise.


-- Tabela de dados brutos dos acidentes

CREATE TABLE IF NOT EXISTS bruto.acidentes_2025 (
    id TEXT,
    pesid TEXT,
    data_inversa TEXT,
    dia_semana TEXT,
    horario TEXT,
    uf TEXT,
    br TEXT,
    km TEXT,
    municipio TEXT,
    causa_acidente TEXT,
    tipo_acidente TEXT,
    classificacao_acidente TEXT,
    fase_dia TEXT,
    sentido_via TEXT,
    condicao_metereologica TEXT,
    tipo_pista TEXT,
    tracado_via TEXT,
    uso_solo TEXT,
    id_veiculo TEXT,
    tipo_veiculo TEXT,
    marca TEXT,
    ano_fabricacao_veiculo TEXT,
    tipo_envolvido TEXT,
    estado_fisico TEXT,
    idade TEXT,
    sexo TEXT,
    ilesos TEXT,
    feridos_leves TEXT,
    feridos_graves TEXT,
    mortos TEXT,
    latitude TEXT,
    longitude TEXT,
    regional TEXT,
    delegacia TEXT,
    uop TEXT
);




-- Tabela de acidentes com todas as causas e tipos

CREATE TABLE IF NOT EXISTS bruto.acidentes_2025_todas_causas_tipos (
    id TEXT,
    pesid TEXT,
    data_inversa TEXT,
    dia_semana TEXT,
    horario TEXT,
    uf TEXT,
    br TEXT,
    km TEXT,
    municipio TEXT,
    causa_principal TEXT,
    causa_acidente TEXT,
    ordem_tipo_acidente TEXT,
    tipo_acidente TEXT,
    classificacao_acidente TEXT,
    fase_dia TEXT,
    sentido_via TEXT,
    condicao_metereologica TEXT,
    tipo_pista TEXT,
    tracado_via TEXT,
    uso_solo TEXT,
    id_veiculo TEXT,
    tipo_veiculo TEXT,
    marca TEXT,
    ano_fabricacao_veiculo TEXT,
    tipo_envolvido TEXT,
    estado_fisico TEXT,
    idade TEXT,
    sexo TEXT,
    ilesos TEXT,
    feridos_leves TEXT,
    feridos_graves TEXT,
    mortos TEXT,
    latitude TEXT,
    longitude TEXT,
    regional TEXT,
    delegacia TEXT,
    uop TEXT
);



-- Tabela de dados preparados para análise

CREATE TABLE IF NOT EXISTS tratado.acidentes_analise (
    id TEXT,
    data_inversa TEXT,
    uf TEXT,
    municipio TEXT,
    causa_acidente TEXT,
    tipo_acidente TEXT,
    classificacao_acidente TEXT,
    tipo_veiculo TEXT,
    estado_fisico TEXT,
    ilesos TEXT,
    feridos_leves TEXT,
    feridos_graves TEXT,
    mortos TEXT,
    sexo TEXT,
    idade TEXT,
    pesid TEXT,
    id_veiculo TEXT
);


