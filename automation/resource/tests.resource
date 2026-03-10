*** Settings ***

Resource   ${CURDIR}/../common/main.resource

*** Variables ***
${CADASTRO_CURSO}    //a[2]//span[2]
${NOME_CURSO}    //input[@aria-label="Nome do curso"]
        
${DESCRICAO_CURSO}    //textarea[@aria-label="Descrição do curso"]
${INSTRUTOR}    //input[@aria-label="Instrutor"]
${URL_CURSO}    //input[@aria-label="Url da imagem de capa"]
${DATA_INICIAL}    //input[@aria-label="Data de início"]
${DATA_FINAL}    //input[@aria-label="Data de fim"]
${NUMERO_VAGAS}    //input[@aria-label="Número de vagas"]
${TIPO_CURSO}    //div[@class='q-field__append q-field__marginal row no-wrap items-center q-anchor--skip']
${ENDERECO}    //input[@aria-label="Endereço"]
${BTN_CADASTRAR_CURSO}    //button[@type='button']//span[@class='q-btn__content text-center col items-center q-anchor--skip justify-center row']
${LISTA_CURSOS}    //span[contains(text(),'Listar cursos')]
${EXCLUIR_CURSO}    (//span[contains(text(),'Excluir curso')])[1]
${PRIMEIRO_CURSO_LISTA}    //div[@class='text-h5 q-mt-sm q-mb-xs'][normalize-space()='Curso de Teste']
                  
*** Keywords ***
# Cenário 1 - Cadastro de curso com dados válidos
o usuário acessa a página e clica em cadastro de curso
    Wait Until Element Is Visible    ${CADASTRO_CURSO}    timeout=10s
    Click Element    ${CADASTRO_CURSO}


o usuário preenche todos os campos com dados válidos
    Wait Until Element Is Visible    ${NOME_CURSO}    timeout=10s
    Input Text    ${NOME_CURSO}    Curso de Teste
    Input Text    ${DESCRICAO_CURSO}    Descrição do curso de teste
    Input Text    ${INSTRUTOR}    Instrutor de Teste
    Input Text    ${URL_CURSO}    https://example.com/curso-de-teste
    Input Text    ${DATA_INICIAL}    20032026
    Input Text    ${DATA_FINAL}    20042026
    Input Text    ${NUMERO_VAGAS}    30
    Click Element    ${TIPO_CURSO}
    Wait Until Page Contains Element    xpath=//*[text()='Presencial']    5s
    Click Element    xpath=//*[text()='Presencial']
    Input Text    ${ENDERECO}    Rua de Teste, 123

o usuário clica no botão Cadastrar Curso
    Click Element    ${BTN_CADASTRAR_CURSO}

o curso deve ser cadastro com sucesso mostrando uma mensagem de confirmação
    Wait Until Page Contains    Curso cadastrado com sucesso!    timeout=10s

o curso deve aparecer na lista de cursos cadastrados
    Wait Until Page Contains    Curso de Teste    timeout=10s

# Cenário 2 - Cadastro sem preencher campos obrigatórios
o usuário deixa os campos obrigatórios em branco
    # Não é necessário preencher os campos, apenas clicar no botão de cadastro
    Wait Until Element Is Visible    ${BTN_CADASTRAR_CURSO}    timeout=10s

o sistema deve exibir mensagens de erro para os campos obrigatórios não preenchidos e impedir o cadastro
    Wait Until Page Contains    Campos obrigatórios não preenchidos!    timeout=10s
    
# Cenário 3 - Cadastro com data final menor que data inicial
o usuário preenche a data final com uma data menor que a data inicial
    Wait Until Element Is Visible    ${NOME_CURSO}    timeout=10s
    Input Text    ${NOME_CURSO}    Curso de Teste
    Input Text    ${DESCRICAO_CURSO}    Descrição do curso de teste
    Input Text    ${INSTRUTOR}    Instrutor de Teste
    Input Text    ${URL_CURSO}    https://example.com/curso-de-teste
    Input Text    ${DATA_INICIAL}    20042026
    Input Text    ${DATA_FINAL}    20032026
    Input Text    ${NUMERO_VAGAS}    30
    Click Element    ${TIPO_CURSO}
    Wait Until Page Contains Element    xpath=//*[text()='Presencial']    5s
    Click Element    xpath=//*[text()='Presencial']
    Input Text    ${ENDERECO}    Rua de Teste, 123
    Capture Page Screenshot    data_final_menor_data_inicial.png

o sistema deve exibir uma mensagem de erro indicando que a data final deve ser maior que a data inicial e impedir o cadastro
    Wait Until Page Contains    A data final deve ser maior que a data inicial!    timeout=10s
    
# Cenário 4 - Exclusão de curso
o usuário acessa a página de lista de cursos
    # Cadastro inicial do curso para garantir que haja um curso para excluir
    Wait Until Element Is Visible    ${CADASTRO_CURSO}    timeout=10s
    Click Element    ${CADASTRO_CURSO}
    Wait Until Element Is Visible    ${NOME_CURSO}    timeout=10s
    Input Text    ${NOME_CURSO}    Curso de Teste
    Input Text    ${DESCRICAO_CURSO}    Descrição do curso de teste
    Input Text    ${INSTRUTOR}    Instrutor de Teste
    Input Text    ${URL_CURSO}    https://example.com/curso-de-teste
    Input Text    ${DATA_INICIAL}    20032026
    Input Text    ${DATA_FINAL}    20042026
    Input Text    ${NUMERO_VAGAS}    30
    Click Element    ${TIPO_CURSO}
    Wait Until Page Contains Element    xpath=//*[text()='Presencial']    5s
    Click Element    xpath=//*[text()='Presencial']
    Input Text    ${ENDERECO}    Rua de Teste, 123
    Click Element    ${BTN_CADASTRAR_CURSO}
    Wait Until Page Contains    Curso cadastrado com sucesso!    timeout=5s
    # Acessar a lista de cursos
    Wait Until Element Is Visible    ${LISTA_CURSOS}    timeout=5s
    Click Element    ${LISTA_CURSOS}

o usuário clica no botão Excluir Curso para um curso cadastrado
    Wait Until Page Contains    Excluir curso    timeout=5s
    Click Element    ${EXCLUIR_CURSO}

o sistema deve exibir uma mensagem de confirmação de exclusão
    Wait Until Page Contains    Curso excluído com sucesso!    timeout=5s

o curso deve ser removido da lista de cursos cadastrados
    Wait Until Page Does Not Contain    Curso de Teste     timeout=5s