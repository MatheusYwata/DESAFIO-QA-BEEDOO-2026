# Desafio QA Júnior – Beedoo 2026

Este repositório contém a documentação de análise da aplicação, cenários de teste, execução dos testes, evidências e relatório de bugs encontrados durante o processo de validação do módulo de cadastro e listagem de cursos.

## Índice

- [1. Análise da aplicação](#1-análise-da-aplicação)
- [2. Principais fluxos identificados](#2-principais-fluxos-identificados)
- [3. Pontos críticos para teste](#3-pontos-críticos-para-teste)
- [4. Estratégia de testes](#4-estratégia-de-testes)
- [5. Decisões tomadas para criação dos testes](#5-decisões-tomadas-para-criação-dos-testes)
- [6. Raciocínio durante a análise](#6-raciocínio-durante-a-análise)
- [7. Casos de teste](#7-casos-de-teste)
- [8. Resumo dos resultados dos testes](#8-resumo-dos-resultados-dos-testes)
- [9. Evidências de execução](#9-evidências-de-execução)
- [10. Bugs encontrados](#10-bugs-encontrados)
- [11. Conclusão](#11-conclusão)

---

## Tecnologias utilizadas

- Testes manuais
- BDD (Gherkin)
- Robot Framework
- SeleniumLibrary
- Google Sheets

---

## 1. Análise da aplicação

A aplicação apresenta uma interface simples baseada em formulário para cadastro e listagem de cursos. 

Após o preenchimento das informações, o curso deve ser exibido na lista de cursos cadastrados, permitindo ao usuário visualizar os dados e também realizar a exclusão do curso.

Durante a exploração inicial foi possível observar que o sistema depende fortemente da validação correta dos dados inseridos no formulário, tornando essa área crítica para testes.

---

## 2. Principais fluxos identificados

Durante a exploração da aplicação foram identificados os seguintes fluxos principais:

1. Cadastro de novos cursos
2. Visualização da lista de cursos cadastrados
3. Exclusão de cursos cadastrados
4. Validação de campos do formulário de cadastro

---

## 3. Pontos críticos para teste

Os seguintes pontos foram considerados críticos para garantir a qualidade da aplicação:

* Validação de campos obrigatórios
* Regras de negócio relacionadas às datas
* Persistência dos dados após cadastro
* Atualização correta da lista de cursos
* Comportamento condicional dos campos (curso online ou presencial)
* Tratamento de entradas inválidas

---

## 4. Estratégia de testes

Para validar o comportamento da aplicação foram criados cenários de teste cobrindo:

* Fluxos principais
* Validações de campos
* Cenários negativos
* Testes exploratórios
* Comportamentos inesperados

Como complemento à análise manual, foram desenvolvidos alguns testes automatizados utilizando Robot Framework para validar fluxos críticos da aplicação.

---

## 5. Decisões tomadas para criação dos testes

A definição dos cenários de teste foi baseada na análise exploratória da aplicação,  considerando principalmente os fluxos mais críticos para o funcionamento do sistema.

Foram priorizados testes relacionados ao fluxo principal de cadastro de cursos, bem como validações de campos obrigatórios e regras de negócio relacionadas às datas e ao número de vagas.

Também foram incluídos cenários negativos e testes exploratórios com o objetivo de identificar possíveis falhas de validação e comportamentos inesperados da aplicação.

---

## 6. Raciocínio durante a análise

Durante a execução dos testes foi possível identificar algumas inconsistências no comportamento da aplicação, principalmente relacionadas à ausência de validações no formulário de cadastro.

Foram observados casos em que o sistema permitia o cadastro de cursos com campos vazios, número de vagas negativo ou valores extremamente altos, e datas inválidas. Também foi identificado comportamento incorreto na funcionalidade de exclusão de cursos, onde o sistema apresenta mensagem de sucesso, mas o curso permanece na lista, não sendo possível então excluí-lo.

Esses comportamentos foram registrados no relatório de bugs.

---

## 7. Casos de teste

Planilha com cenários e casos de teste:

[Planilha de casos de testes](https://docs.google.com/spreadsheets/d/1cy65pW-TbLqFizHpRpHQR-t-C6t4D3EMzz-XSynUOHM/edit?usp=drive_link)

---

## 8. Resumo dos resultados dos testes

Durante a execução dos cenários de teste foram identificados comportamentos inesperados relacionados principalmente à ausência de validação de dados no formulário de cadastro e inconsistências na funcionalidade de exclusão de cursos.

No total foram executados 14 cenários de teste, cobrindo fluxo principal, validações de campos, regras de negócio e testes exploratórios.

Resultado da execução dos testes:

| Status | Quantidade |
|------|------|
| PASS | 3 |
| FAIL | 11 |

A maioria das falhas identificadas está relacionada à ausência de validação de campos obrigatórios, validação de datas e validação do campo número de vagas.

Os defeitos encontrados foram documentados no relatório de bugs presente no repositório.

---

## 9. Evidências de execução

As evidências dos testes executados podem ser acessadas em:

[Evidências dos testes](https://drive.google.com/drive/folders/1L7EgznUX6N_-MA5x3K44s0lyK6p3jBnT?usp=sharing)

---

## 10. Bugs encontrados

Os bugs identificados durante a execução dos testes estão documentados em:

[Relatório de bugs](/bugs/bugs_report.md)

---

## 11. Conclusão


A execução dos testes permitiu identificar múltiplas inconsistências relacionadas à validação de dados e comportamento das funcionalidades principais da aplicação.

A análise demonstrou a importância da implementação adequada de validações no formulário de cadastro e do correto tratamento das operações de exclusão para garantir a integridade das informações do sistema.