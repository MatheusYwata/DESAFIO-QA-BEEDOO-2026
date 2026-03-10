*** Settings ***

Resource    ${CURDIR}/../common/main.resource
Resource    ${CURDIR}/../resource/tests.resource

Test Setup      abrir site
Test Teardown   fechar navegador

*** Test Cases ***

Cenário 1 - Cadastro de curso com dados válidos
    [Tags]    cadastro
    Dado que o usuário acessa a página e clica em cadastro de curso
    Quando o usuário preenche todos os campos com dados válidos
    E o usuário clica no botão Cadastrar Curso
    Então o curso deve ser cadastro com sucesso mostrando uma mensagem de confirmação
    E o curso deve aparecer na lista de cursos cadastrados
    

Cenário 2 - Cadastro sem preencher campos obrigatórios
    [Tags]    campos_vazios
    Dado que o usuário acessa a página e clica em cadastro de curso
    Quando o usuário deixa os campos obrigatórios em branco
    E o usuário clica no botão Cadastrar Curso
    Então o sistema deve exibir mensagens de erro para os campos obrigatórios não preenchidos e impedir o cadastro


Cenário 3 - Cadastro com data final menor que data inicial
    [Tags]    data_invalida
    Dado que o usuário acessa a página e clica em cadastro de curso
    Quando o usuário preenche a data final com uma data menor que a data inicial
    E o usuário clica no botão Cadastrar Curso
    Então o sistema deve exibir uma mensagem de erro indicando que a data final deve ser maior que a data inicial e impedir o cadastro

Cenário 4 -Exclusão de curso
    [Tags]    exclusao
    Dado que o usuário acessa a página de lista de cursos
    Quando o usuário clica no botão Excluir Curso para um curso cadastrado
    Então o sistema deve exibir uma mensagem de confirmação de exclusão
    E o curso deve ser removido da lista de cursos cadastrados