programa{
	funcao inicio(){
		inteiro opcao = -1
    cadeia placas[10]
		cadeia modelos[10]
		inteiro horaEntrada[10]
		inteiro ocupado[10]
		
		limpa()
		escreva("==========================================\n")
		escreva("   SISTEMA DE CONTROLE DE ESTACIONAMENTO  \n")
		escreva("==========================================\n")
		escreva("1 - Registrar entrada de veículo\n")
		escreva("2 - Registrar saída de veículo\n")
		escreva("3 - Listar veículos estacionados\n")
		escreva("4 - Consultar vagas disponíveis\n")
		escreva("0 - Sair\n")
		escreva("==========================================\n")
		escreva("Escolha uma opção: ")
		leia(opcao)

		limpa()

		escolha (opcao){
			caso 1:
			 registrarEntrada(placas, modelos, horaEntrada, ocupado)
			 pare
			
     }
  }  
  
 }  