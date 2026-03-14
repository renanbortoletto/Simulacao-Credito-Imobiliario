*** Settings ***
Library     SeleniumLibrary
Resource    Resource.robot

*** Variables ***
${URL}                 https://www.mobills.com.br/calculadoras/simulador-de-financiamento-imobiliario/
${ENTRADA}             10000
${TAXA_JUROS}          10
${VALOR_IMOVEL}        300000
${PRAZO}               360
${btn_cookie}          cookie-consent
${ADS}                 close_button_icon
${BTN_CALCULAR}        btnSend
${BROWSER}             Firefox
${EVIDENCIA_PATH}      ./evidencias/

*** Keywords ***
##### Dado #####
que acessei o site mobills
    Start Video Recording
    Open Browser    ${URL}    ${BROWSER}
    Maximize Browser Window
    Capture Page Screenshot    ${EVIDENCIA_PATH}inicio_simulacao.png


##### Quando #####
inseri informacoes da simulacao
    Input Text    id=entryInput    ${ENTRADA}
    Input Text    id=interestInput    ${TAXA_JUROS}
    Input Text    id=valueInput     ${VALOR_IMOVEL}
    Input Text    id=nParcelInput    ${PRAZO}

    Capture Page Screenshot    ${EVIDENCIA_PATH}preenchimento_campos.png

##### Entao #####

verifiquei o valor final da simulacao
    Wait Until Element Is Visible    ${btn_cookie}    10s
    Click Element    ${btn_cookie}
    Wait Until Element Is Visible    ${BTN_CALCULAR}    10s
    Click Button    ${BTN_CALCULAR}
    Run Keyword    Verifica se o ADS está presente antes de tentar clicar
    Capture Page Screenshot    ${EVIDENCIA_PATH}resultado_simulacao.png


    ${mensagem}    Get Text    id=totPagar
    Should Be Equal    ${mensagem}    R$ 104.400,00
