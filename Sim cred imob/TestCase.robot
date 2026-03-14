*** Settings ***
Resource         ResourceBDD.robot    
Resource         BDDpt-br.robot    
Resource        Resource.robot        
Suite Teardown  Fechar navegador

*** Test Cases ***
Teste de Simulação de Crédito Imobiliário
    Dado que acessei o site mobills
    Quando inseri informacoes da simulacao
    Entao verifiquei o valor final da simulacao