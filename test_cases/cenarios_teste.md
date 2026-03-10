# Cenários de teste

Os cenários abaixo foram definidos com base na análise exploratória da aplicação, considerando fluxos principais, validações de campos e possíveis cenários negativos.

## Fluxo principal

##### Cenário 1 - Cadastro de curso com dados válidos
    Dado que o usuário acessa a página de cadastrado de curso
    Quando preenche todos os campos com dados válidos
    E clica no botão Cadastrar Curso
    Então o curso deve ser cadastro com sucesso mostrando uma mensagem de confirmação
    E deve aparecer na lista de cursos cadastrados
 
 
Resultado esperado:

O curso deve ser cadastrado com sucesso e aparecer na lista de cursos.

---

##### Cenário 2 - Visualização de curso cadastrado

    Dado que um curso foi cadastrado
    Quando o usuário visualiza a lista de cursos
    Então o curso cadastrado deve ser exibido na lista

Resultado esperado:

O curso cadastrado deve aparecer na lista.

---

##### Cenário 3 - Exclusão de curso

    Dado que o usuário acessa a página de lista de cursos
    Quando o usuário clica no botão Excluir Curso para um curso cadastrado
    Então o sistema deve exibir uma mensagem de confirmação de exclusão
    E o curso deve ser removido da lista de cursos cadastrados

Resultado esperado:

O curso deve ser removido da lista.

---

# Validação de campos

#### Cenário 4 - Cadastro sem preencher nenhum campo
    Dado que o usuário acessa a página de cadastro de curso
    Quando o usuário tenta cadastrar um curso sem preencher nenhum campo
    E o usuário clica no botão Cadastrar Curso
    Então o sistema deve impedir o cadastro
    E deve exibir mensagens de validação informando que os campos são obrigatórios

Resultado esperado:

O sistema não deve permitir o cadastro de um curso sem preenchimento dos campos obrigatórios.

---

#### Cenário 5 - Cadastro com campo nome vazio
    Dado que o usuário acessa a página de cadastro de curso
    Quando o usuário preenche todos os campos exceto o campo nome do curso
    E o usuário clica no botão Cadastrar Curso
    Então o sistema deve impedir o cadastro
    E deve exibir uma mensagem informando que o campo nome é obrigatório

Resultado esperado:

O sistema deve impedir o cadastro quando o campo nome estiver vazio.

---

#### Cenário 6 - Cadastro com campo descrição do curso vazio
    Dado que o usuário acessa a página de cadastro de curso
    Quando o usuário preenche todos os campos exceto o campo descrição do curso
    E o usuário clica no botão Cadastrar Curso
    Então o sistema deve impedir o cadastro
    E deve exibir uma mensagem informando que o campo descrição do curso é obrigatório

Resultado esperado:

O sistema deve impedir o cadastro quando o campo descrição do curso estiver vazio.

---

# Regras de negócio

#### Cenário 7 - Data final anterior à data inicial

    Dado que o usuário acessa a página de cadastro de curso
    Quando o usuário preenche o formulário informando uma data final anterior à data inicial
    E o usuário clica no botão Cadastrar Curso
    Então o sistema deve impedir o cadastro
    E deve exibir uma mensagem informando que a data final deve ser posterior à data inicial

Resultado esperado:

O sistema não deve permitir o cadastro quando a data final for anterior à data inicial.

---

#### Cenário 8 - Número de vagas negativo

    Dado que o usuário acessa a página de cadastro de curso
    Quando o usuário informa um número negativo no campo número de vagas
    E o usuário clica no botão Cadastrar Curso
    Então o sistema deve impedir o cadastro
    E deve exibir uma mensagem informando que o número de vagas deve ser positivo

Resultado esperado:

O sistema deve aceitar apenas valores positivos para o número de vagas.

---

#### Cenário 9 - Número de vagas extremamente alto

    Dado que o usuário acessa a página de cadastro de curso
    Quando o usuário informa um número extremamente alto no campo número de vagas
    E o usuário clica no botão Cadastrar Curso
    Então o sistema deve validar o limite máximo permitido para vagas

Resultado esperado:

O sistema deve validar ou limitar o número máximo de vagas permitido.

---

# Testes Exploratórios

#### Cenário 10 - Cadastro de curso duplicado

    Dado que um curso já foi cadastrado no sistema
    Quando o usuário tenta cadastrar um novo curso com os mesmos dados
    E o usuário clica no botão Cadastrar Curso
    Então o sistema deve impedir o cadastro duplicado
    Ou exibir uma mensagem informando que o curso já existe

Resultado esperado:

O sistema deve impedir ou alertar sobre a duplicidade de cursos cadastrados.

---

#### Cenário 11 - Cadastro com campos preenchidos apenas com espaços

    Dado que o usuário acessa a página de cadastro de curso
    Quando o usuário preenche os campos apenas com espaços em branco
    E o usuário clica no botão Cadastrar Curso
    Então o sistema deve considerar os campos inválidos
    E impedir o cadastro

Resultado esperado:

O sistema deve validar campos preenchidos apenas com espaços como inválidos.

---

#### Cenário 12 - URL de imagem inválida

    Dado que o usuário acessa a página de cadastro de curso
    Quando o usuário informa um valor inválido no campo URL da imagem
    E o usuário clica no botão Cadastrar Curso
    Então o sistema deve validar o formato da URL

Resultado esperado:

O sistema deve validar o formato da URL antes de permitir o cadastro.

---

#### Cenário 13 - Cadastro com texto muito longo
    Dado que o usuário acessa a página de cadastro de curso
    Quando o usuário informa um texto extremamente longo no campo nome do curso
    E o usuário tenta cadastrar o curso
    Então o sistema deve validar o limite máximo de caracteres

Resultado esperado:

O sistema deve limitar ou validar o tamanho máximo permitido para o campo nome.

---

#### Cenário 14 - Persistência de cursos após atualização da página
    Dado que existem cursos cadastrados no sistema
    Quando o usuário atualiza a página do navegador
    Então os cursos cadastrados devem permanecer na lista

Resultado esperado:

Os cursos cadastrados devem continuar sendo exibidos após atualizar a página.

---