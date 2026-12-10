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

	funcao registrarSaida(cadeia placas[], cadeia modelos[], inteiro horaEntrada[], inteiro ocupado[])
	{
		cadeia placaBusca
		inteiro horaSaida, tempo
		real valor

		escreva("Digite a placa do veículo: ")
		leia(placaBusca)

		para (inteiro i = 0; i < 10; i++)
		{
			se (ocupado[i] == 1 e placas[i] == placaBusca)
			{
				escreva("Digite a hora de saída (0 a 23): ")
				leia(horaSaida)

				tempo = horaSaida - horaEntrada[i]
				se (tempo <= 0)
				{
					tempo = 1
				}
				valor = tempo * 5.0

				escreva("Modelo: ", modelos[i], " | Tempo: ", tempo, "h | Total: R$ ", valor, "\n")

				ocupado[i] = 0
				placas[i] = ""
				modelos[i] = ""
				horaEntrada[i] = 0
				retorne
			}
		}
		escreva("Veículo não encontrado.\n")
	}

	funcao listarVeiculos(cadeia placas[], cadeia modelos[], inteiro horaEntrada[], inteiro ocupado[])
	{
		logico temVeiculo = falso

		para (inteiro i = 0; i < 10; i++)
		{
			se (ocupado[i] == 1)
			{
				escreva("Vaga ", i + 1, " - Placa: ", placas[i], " | Modelo: ", modelos[i], " | Entrada: ", horaEntrada[i], "h\n")
				temVeiculo = verdadeiro
			}
		}

		se (temVeiculo == falso)
		{
			escreva("Nenhum veículo estacionado.\n")
		}
	}

	funcao consultarVagas(inteiro ocupado[])
	{
		inteiro livres = 0

		para (inteiro i = 0; i < 10; i++)
		{
			se (ocupado[i] == 0)
			{
				livres++
			}
		}

		escreva("Vagas livres: ", livres, " | Vagas ocupadas: ", 10 - livres, "\n")
	}

	funcao inicio()
	{
		inteiro opcao = -1
		cadeia placas[10]
		cadeia modelos[10]
		inteiro horaEntrada[10]
		inteiro ocupado[10]
		cadeia enter

		para (inteiro i = 0; i < 10; i++)
		{
			ocupado[i] = 0
		}

		enquanto (opcao != 0)
		{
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

			escolha (opcao)
			{
				caso 1:
					registrarEntrada(placas, modelos, horaEntrada, ocupado)
					pare
				caso 2:
					registrarSaida(placas, modelos, horaEntrada, ocupado)
					pare
				caso 3:
					listarVeiculos(placas, modelos, horaEntrada, ocupado)
					pare
				caso 4:
					consultarVagas(ocupado)
					pare
				caso 0:
					escreva("Saindo...\n")
					pare
				caso contrario:
					escreva("Opção inválida!\n")
			}

			se (opcao != 0)
			{
				escreva("\nPressione ENTER para continuar...")
				leia(enter)
			}
		}
	}
}
