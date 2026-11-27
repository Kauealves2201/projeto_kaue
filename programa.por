programa {

	// Variáveis de controle de navegação
		inteiro opcao_menu_principal = -1
		inteiro opcao_crud = -1
		inteiro opcao_pagamento = 0
		
		// Variável auxiliar para pausar a tela
		cadeia tecla_pausa = ""
		
		// Preços e Estoques fixos dos Produtos
		real preco_prod1 = 150.0, preco_prod2 = 60.0, preco_prod3 = 250.0
		inteiro estoque_prod1 = 10, estoque_prod2 = 15, estoque_prod3 = 8
		
		// Variáveis do CARRINHO DE COMPRAS (Qtds dos Itens)
		inteiro qtd_carrinho_prod1 = 0
		inteiro qtd_carrinho_prod2 = 0
		inteiro qtd_carrinho_prod3 = 0
		
		// Variáveis auxiliares para operações
		inteiro quantidade_temp = 0
		real valor_total_bruto = 0.0
		real valor_desconto = 0.0
		real valor_final = 0.0

  funcao adicionar_produto() {
    
limpa()
					escreva("--- CATÁLOGO DE PRODUTOS ---\n")
					escreva("1. Camisa Esportiva (Estoque: ", estoque_prod1, ") - R$ ", preco_prod1, "\n")
					escreva("2. Boné Casual (Estoque: ", estoque_prod2, ") - R$ ", preco_prod2, "\n")
					escreva("3. Tênis de Corrida (Estoque: ", estoque_prod3, ") - R$ ", preco_prod3, "\n")
					escreva("Escolha o produto que deseja adicionar: \n")
					leia(opcao_crud)
					escreva("Digite a quantidade desejada: \n ")
					leia(quantidade_temp)
					
					se (opcao_crud == 1) {
						se (quantidade_temp > 0 e quantidade_temp <= estoque_prod1) {
							qtd_carrinho_prod1 = qtd_carrinho_prod1 + quantidade_temp
							estoque_prod1 = estoque_prod1 - quantidade_temp
							escreva("Item adicionado ao carrinho com sucesso! \n ")
						} senao {
							escreva("Quantidade inválida ou estoque insuficiente!\n")
						}
					} senao se (opcao_crud == 2) {
						se (quantidade_temp > 0 e quantidade_temp <= estoque_prod2) {
							qtd_carrinho_prod2 = qtd_carrinho_prod2 + quantidade_temp
							estoque_prod2 = estoque_prod2 - quantidade_temp
							escreva("Item adicionado ao carrinho com sucesso!\n")
						} senao {
							escreva("Quantidade inválida ou estoque insuficiente!\n")
						}
					} senao se (opcao_crud == 3) {
						se (quantidade_temp > 0 e quantidade_temp <= estoque_prod3) {
							qtd_carrinho_prod3 = qtd_carrinho_prod3 + quantidade_temp
							estoque_prod3 = estoque_prod3 - quantidade_temp
							escreva("Item adicionado ao carrinho com sucesso!\n")
						} senao {
							escreva("Quantidade inválida ou estoque insuficiente!\n")
						}
					} senao {
						escreva("Produto inválido!\n")
					}
					escreva("Pressione ENTER para voltar ao menu...\n")
					leia(tecla_pausa)

    
  }

  funcao ver_carrinho() {

limpa()
					escreva("--- MEU CARRINHO DE COMPRAS ---\n")
					se (qtd_carrinho_prod1 == 0 e qtd_carrinho_prod2 == 0 e qtd_carrinho_prod3 == 0) {
						escreva("Seu carrinho está vazio.\n")
					} senao {
						se (qtd_carrinho_prod1 > 0) {
							escreva("- ", qtd_carrinho_prod1, "x Camisa Esportiva (R$ ", (qtd_carrinho_prod1 * preco_prod1), ")\n")
						}
						se (qtd_carrinho_prod2 > 0) {
							escreva("- ", qtd_carrinho_prod2, "x Boné Casual (R$ ", (qtd_carrinho_prod2 * preco_prod2), ")\n")
						}
						se (qtd_carrinho_prod3 > 0) {
							escreva("- ", qtd_carrinho_prod3, "x Tênis de Corrida (R$ ", (qtd_carrinho_prod3 * preco_prod3), ")\n")
						}
					}
					escreva("Pressione ENTER para voltar ao menu...\n")
					leia(tecla_pausa)

  }

  funcao alterar_quantidade() {

    limpa()
					escreva("--- ALTERAR QUANTIDADE NO CARRINHO ---\n")
					escreva("1. Camisa Esportiva (No carrinho: ", qtd_carrinho_prod1, ")\n")
					escreva("2. Boné Casual (No carrinho: ", qtd_carrinho_prod2, ")\n")
					escreva("3. Tênis de Corrida (No carrinho: ", qtd_carrinho_prod3, ")\n")
					escreva("Escolha o item para alterar a quantidade: \n")
					leia(opcao_crud)
					
					se (opcao_crud == 1) {
						estoque_prod1 = estoque_prod1 + qtd_carrinho_prod1
						escreva("Digite a NOVA quantidade total para este item: \n")
						leia(quantidade_temp)
						se (quantidade_temp >= 0 e quantidade_temp <= estoque_prod1) {
							qtd_carrinho_prod1 = quantidade_temp
							estoque_prod1 = estoque_prod1 - quantidade_temp
							escreva("Quantidade atualizada com sucesso!\n")
						} senao {
							estoque_prod1 = estoque_prod1 - qtd_carrinho_prod1
							escreva("Quantidade inválida ou acima do estoque disponível!\n")
						}
					} senao se (opcao_crud == 2) {
						estoque_prod2 = estoque_prod2 + qtd_carrinho_prod2
						escreva("Digite a NOVA quantidade total para este item: \n")
						leia(quantidade_temp)
						se (quantidade_temp >= 0 e quantidade_temp <= estoque_prod2) {
							qtd_carrinho_prod2 = quantidade_temp
							estoque_prod2 = estoque_prod2 - quantidade_temp
							escreva("Quantidade atualizada com sucesso!\n")
						} senao {
							estoque_prod2 = estoque_prod2 - qtd_carrinho_prod2
							escreva("Quantidade inválida ou acima do estoque disponível!\n")
						}
					} senao se (opcao_crud == 3) {
						estoque_prod3 = estoque_prod3 + qtd_carrinho_prod3
						escreva("Digite a NOVA quantidade total para este item: \n")
						leia(quantidade_temp)
						se (quantidade_temp >= 0 e quantidade_temp <= estoque_prod3) {
							qtd_carrinho_prod3 = quantidade_temp
							estoque_prod3 = estoque_prod3 - quantidade_temp
							escreva("Quantidade atualizada com sucesso!\n")
						} senao {
							estoque_prod3 = estoque_prod3 - qtd_carrinho_prod3
							escreva("Quantidade inválida ou acima do estoque disponível!\n")
						}
					} senao {
						escreva("Opção inválida!\n")
					}
					escreva("Pressione ENTER para voltar ao menu...\n")
					leia(tecla_pausa)

  }

  funcao remover_item() {

    limpa()
					escreva("--- REMOVER ITEM DO CARRINHO ---\n")
					escreva("1. Camisa Esportiva (No carrinho: ", qtd_carrinho_prod1, ")\n")
					escreva("2. Boné Casual (No carrinho: ", qtd_carrinho_prod2, ")\n")
					escreva("3. Tênis de Corrida (No carrinho: ", qtd_carrinho_prod3, ")\n")
					escreva("Escolha o item que deseja remover: \n")
					leia(opcao_crud)
					
					se (opcao_crud == 1) {
						estoque_prod1 = estoque_prod1 + qtd_carrinho_prod1
						qtd_carrinho_prod1 = 0
						escreva("Item removido do carrinho!\n")
					} senao se (opcao_crud == 2) {
						estoque_prod2 = estoque_prod2 + qtd_carrinho_prod2
						qtd_carrinho_prod2 = 0
						escreva("Item removido do carrinho!\n")
					} senao se (opcao_crud == 3) {
						estoque_prod3 = estoque_prod3 + qtd_carrinho_prod3
						qtd_carrinho_prod3 = 0
						escreva("Item removido do carrinho!\n")
					} senao {
						escreva("Opção inválida!\n")
					}
					escreva("Pressione ENTER para voltar ao menu...\n")
					leia(tecla_pausa)

  }

	funcao inicio() {
	
		
		// 1. LAÇO PRINCIPAL DO SISTEMA (Mudado para rodar até que o usuário decida sair no pagamento)
		enquanto (opcao_menu_principal != 99) {
			// Limpa a tela a cada iteração para manter o menu organizado
			limpa()
			escreva("=== BEM-VINDO À NOSSA LOJA VIRTUAL ===\n")
			escreva("------------------------------------\n")
			escreva("MENU PRINCIPAL\n")
			escreva("1. Ver Produtos e Adicionar ao Carrinho (CREATE)\n")
			escreva("2. Ver Meus Itens no Carrinho (READ)\n")
			escreva("3. Alterar Quantidade no Carrinho (UPDATE)\n")
			escreva("4. Remover Item do Carrinho (DELETE)\n")
			escreva("0. Finalizar Compra e Ir ao Pagamento\n")
			escreva("Escolha uma opção: \n")
			leia(opcao_menu_principal)
			
			escolha (opcao_menu_principal) {
				
				// ===================================================
				// C - CREATE (Adicionar Itens ao Carrinho)
				// ===================================================
				caso 1:
					adicionar_produto()


					pare
					
				// ===================================================
				// R - READ (Visualizar o Carrinho)
				// ===================================================
				caso 2:
					ver_carrinho()

					pare
					
				// ===================================================
				// U - UPDATE (Atualizar Quantidade no Carrinho)
				// ===================================================
				caso 3:
					alterar_quantidade()

					pare
					
				// ===================================================
				// D - DELETE (Remover Item do Carrinho)
				// ===================================================
				caso 4:
					remover_item()
          
					pare

				// ===================================================
				// PAGAMENTO (Caso 0)
				// ===================================================
				caso 0:
					limpa()
					// Calcula o valor total bruto baseado no que está no carrinho
					valor_total_bruto = (qtd_carrinho_prod1 * preco_prod1) + (qtd_carrinho_prod2 * preco_prod2) + (qtd_carrinho_prod3 * preco_prod3)

					se (valor_total_bruto == 0.0) {
						escreva("Seu carrinho está vazio! Adicione itens antes de pagar.\n")
						escreva("Pressione ENTER para voltar...\n")
						leia(tecla_pausa)
					} senao {
						escreva("--- TELA DE PAGAMENTO ---\n")
						escreva("Valor Total Bruto: R$ ", valor_total_bruto, "\n\n")
						escreva("Escolha a forma de pagamento:\n")
						escreva("1. Pix / Dinheiro (10% de Desconto)\n")
						escreva("2. Cartão de Crédito (Valor Integral)\n")
						leia(opcao_pagamento)

						se (opcao_pagamento == 1) {
							valor_desconto = valor_total_bruto * 0.10
							valor_final = valor_total_bruto - valor_desconto
							escreva("\nDesconto Aplicado (10%): R$ ", valor_desconto, "\n")
						} senao {
							valor_final = valor_total_bruto
							escreva("\nSem descontos aplicados.\n")
						}

						escreva("VALOR TOTAL A PAGAR: R$ ", valor_final, "\n")
						escreva("------------------------------------\n")
						escreva("Obrigado pela compra! Volte sempre.\n")
						
						// Altera a variável para quebrar o laço enquanto e fechar o programa
						opcao_menu_principal = 99 
					}
					pare
			}
		}
	}
}