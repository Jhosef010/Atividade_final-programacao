programa{

  	funcao registrarEntrada(cadeia placas[], cadeia modelos[], inteiro horaEntrada[], inteiro ocupado[])
	{
		para (inteiro i = 0; i < 10; i++)
		{
			se (ocupado[i] == 0)
			{
				escreva("Digite a placa do veículo: ")
				leia(placas[i])
				escreva("Digite o modelo do veículo: ")
				leia(modelos[i])
				escreva("Digite a hora de entrada (0 a 23): ")
				leia(horaEntrada[i])
				ocupado[i] = 1
				escreva("Veículo estacionado na vaga ", i + 1, "!\n")
				retorne
			}
		}
		escreva("Estacionamento lotado!\n")
	}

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
	
			
     }
  }  
  
 }  