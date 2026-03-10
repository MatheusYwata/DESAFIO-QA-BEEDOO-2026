*** Settings ***

Library    SeleniumLibrary


*** Keywords ***

### SETUP_TEARDOWN ###

abrir site
  Open Browser    https://creative-sherbet-a51eac.netlify.app/    chrome 
  Maximize Browser Window

fechar navegador
  Sleep  2s
  Close All Browsers


### GHERKIN STEPS ###

Dado que ${keyword}
    Run Keyword  ${keyword}

Quando ${keyword}
    Run Keyword  ${keyword}

E ${keyword}
    Run Keyword  ${keyword}

Então ${keyword}
    Run Keyword  ${keyword}
