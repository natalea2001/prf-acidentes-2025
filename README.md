# Análise de Acidentes de Trânsito no Brasil — PRF 2025

Projeto de modelagem de banco de dados relacional e análise exploratória dos registros de acidentes de trânsito disponibilizados pela Polícia Rodoviária Federal (PRF), referentes ao ano de 2025.

## Sobre o projeto

Os acidentes de trânsito representam um problema de segurança pública. A análise dos registros dessas ocorrências permite investigar padrões relacionados às causas, aos tipos de acidentes, à localização e às características das pessoas e dos veículos envolvidos.

Este projeto usa dados públicos da Polícia Rodoviária Federal para desenvolver um banco de dados relacional no PostgreSQL e explorar informações sobre os acidentes registrados no Brasil em 2025.

## Objetivos

-> Organizar os registros em uma estrutura de banco de dados relacional.
-> Desenvolver a modelagem conceitual e lógica do banco.
-> Aplicar princípios de normalização.
-> Implementar tabelas, chaves e relacionamentos no PostgreSQL.
-> Desenvolver consultas SQL para exploração dos dados.
-> Investigar padrões e características dos acidentes registrados.

## Fonte dos dados

Os dados utilizados são dos arquivos de acidentes de trânsito disponibilizados pela Polícia Rodoviária Federal (PRF).

**Período analisado:** janeiro a dezembro de 2025.

Fonte oficial: [Polícia Rodoviária Federal — Dados Abertos](https://www.gov.br/prf/pt-br/acesso-a-informacao/dados-abertos)

## Tecnologias utilizadas

- **PostgreSQL:** implementação e gerenciamento do banco de dados.
- **SQL:** exploração, organização e análise dos dados.

## Etapas do projeto

1. Definição do problema e dos objetivos.
2. Coleta e preparação dos dados.
3. Modelagem conceitual e lógica do banco de dados.
4. Normalização das tabelas.
5. Implementação no PostgreSQL.
6. Desenvolvimento de consultas SQL.
7. Análise exploratória e interpretação dos resultados.

## Estrutura do banco de dados

A proposta inicial de modelagem tem quatro entidades:

- **ACIDENTE:** informações gerais das ocorrências.
- **PESSOA:** características das pessoas identificadas.
- **VEICULO:** características dos veículos registrados.
- **ENVOLVIMENTO:** associação entre acidentes, pessoas e veículos.

Os diagramas conceitual e lógico serão disponibilizados neste repositório.

## Estrutura do repositório

```text
prf-acidentes-2025/
│
├── README.md
│
├── docs/
│   ├── der.png
│   ├── modelo_relacional.png
│   └── relatorio.pdf
│
├── sql/
│   ├── 01_criacao_tabelas.sql
│   ├── 02_exploracao_modelagem.sql
│   ├── 03_tratamento_dados.sql
│   └── 04_consultas_analiticas.sql
│
└── data/
    └── README.md
```

*Estrutura planejada, sujeita a alterações durante o desenvolvimento.*

## Dashboard — Power BI

O projeto conta com um dashboard interativo desenvolvido
no Power BI, com análises dos acidentes de trânsito
registrados pela Polícia Rodoviária Federal em 2025.

O arquivo do painel está disponível para download

Para interagir com o painel, é necessário abrir o arquivo
`.pbix` no Power BI Desktop.

## Status do projeto

Em desenvolvimento.

## Autoria

Natália Ernesto Alves

Universidade Federal do Rio Grande do Norte (UFRN)
