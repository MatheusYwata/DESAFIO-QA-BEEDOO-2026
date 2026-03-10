# Relatório de Bugs

Este documento contém o registro dos bugs identificados durante a execução dos testes na aplicação de cadastro e listagem de cursos.

---

## BUG 01 — Sistema permite cadastro de curso com campos obrigatórios em branco

**Severidade:** Alta

**Passos para reproduzir**

1. Acessar a página de cadastro de cursos
2. Não preencher nenhum campo do formulário
3. Clicar no botão "Cadastrar Curso"

**Resultado atual**

O sistema permite cadastrar o curso mesmo com os campos obrigatórios vazios.

**Resultado esperado**

O sistema deve impedir o cadastro e exibir mensagem de validação informando que os campos obrigatórios devem ser preenchidos.

---

## BUG 02 — Sistema permite cadastro com campo nome vazio

**Severidade:** Alta

**Passos para reproduzir**

1. Acessar a página de cadastro de cursos
2. Preencher todos os campos exceto o campo nome do curso
3. Clicar no botão "Cadastrar Curso"

**Resultado atual**

O sistema permite cadastrar o curso mesmo com o campo nome vazio.

**Resultado esperado**

O sistema deve impedir o cadastro e exibir mensagem informando que o campo nome é obrigatório.

---

## BUG 03 — Sistema permite cadastro com campo descrição vazio

**Severidade:** Média

**Passos para reproduzir**

1. Acessar a página de cadastro de cursos
2. Preencher todos os campos exceto o campo descrição do curso
3. Clicar no botão "Cadastrar Curso"

**Resultado atual**

O sistema permite cadastrar o curso mesmo com o campo descrição do curso vazio.

**Resultado esperado**

O sistema deve impedir o cadastro e exibir mensagem informando que o campo descrição do curso é obrigatório.

---

## BUG 04 — Sistema permite cadastro com data final anterior à data inicial

**Severidade:** Média

**Passos para reproduzir**

1. Acessar a página de cadastro de cursos
2. Informar data final anterior à data inicial
3. Preencher os demais campos
4. Clicar no botão "Cadastrar Curso"

**Resultado atual**

O sistema permite cadastrar o curso mesmo com data final anterior à data inicial.

**Resultado esperado**

O sistema deve validar as datas e impedir o cadastro quando a data final for anterior à data inicial.

---

## BUG 05 — Sistema permite cadastro com número de vagas negativo

**Severidade:** Média

**Passos para reproduzir**

1. Acessar a página de cadastro de cursos
2. Informar número negativo no campo de vagas
3. Preencher os demais campos
4. Clicar no botão "Cadastrar Curso"

**Resultado atual**

O sistema permite cadastrar curso com número de vagas negativo.

**Resultado esperado**

O sistema deve validar o campo de vagas e aceitar apenas valores positivos.

---

## BUG 06 — Funcionalidade de exclusão de curso não remove o curso da lista

**Severidade:** Alta

**Passos para reproduzir**

1. Acessar a lista de cursos
2. Clicar no botão "Excluir Curso" de um curso cadastrado

**Resultado atual**

O sistema exibe mensagem de sucesso, porém o curso permanece na lista e não é removido.

**Resultado esperado**

O curso deve ser removido da lista após a exclusão.

## BUG 07 — Sistema permite cadastro com número de vagas extremamente alto

**Severidade:** Média

**Passos para reproduzir**

1. Acessar a página de cadastro de cursos
2. Informar um valor extremamente alto no campo número de vagas (ex: 999999999999)
3. Preencher os demais campos com dados válidos
4. Clicar no botão "Cadastrar Curso"

**Resultado atual**

O sistema permite cadastrar o curso com número de vagas extremamente alto.

**Resultado esperado**

O sistema deve validar o campo número de vagas e limitar a quantidade permitida para evitar valores irreais.

## BUG 08 — Sistema permite cadastro de cursos duplicados

**Severidade:** Média

**Passos para reproduzir**

1. Acessar a página de cadastro de cursos
2. Preencher todos os campos com dados válidos
3. Clicar no botão "Cadastrar Curso"
4. Repetir o cadastro utilizando exatamente os mesmos dados do curso anterior

**Resultado atual**

O sistema permite cadastrar múltiplos cursos com exatamente as mesmas informações.

**Resultado esperado**

O sistema deveria impedir ou alertar sobre a duplicidade de cursos cadastrados, evitando registros duplicados no sistema.`

## BUG 09 — Sistema permite cadastro com nome do curso extremamente longo

**Severidade:** Média

**Passos para reproduzir**

1. Acessar a página de cadastro de cursos
2. Inserir um texto extremamente longo no campo nome do curso
3. Preencher os demais campos com dados válidos
4. Clicar no botão "Cadastrar Curso"

**Resultado atual**

O sistema permite cadastrar o curso com um nome extremamente longo sem qualquer validação de limite de caracteres.

**Resultado esperado**

O sistema deve validar o tamanho máximo permitido para o campo nome do curso e impedir o cadastro caso o limite seja ultrapassado.