*** Settings ***
Library    SeleniumLibrary
Library    Collections
Library    OperatingSystem
Library    BuiltIn
Resource    TestCase.robot
Library                ScreenCapLibrary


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
Fechar navegador
    Capture Page Screenshot    ${EVIDENCIA_PATH}erro.pn
    Stop All Video Recordings
    Remove File    selenium-screenshot_1.jpg
    Close Browser

Verifica se o ADS está presente antes de tentar clicar
    ${ads_existe}    Run Keyword And Return Status    Wait Until Element Is Visible    ${ADS}    10s
    IF    ${ads_existe}    
        Sleep    17s
        Click Element    ${ADS}
        Log    "Elemento encontrado e clicado."
    ELSE    
        Log    "Elemento não encontrado, continuando o teste..."
    END
    #Run Keyword If    ${ads_existe}    Sleep    16s
    #Run Keyword If    ${ads_existe}    Click Element    ${ADS}