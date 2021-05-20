# escreva um programa que pergunte a quantidade de Km percorridos por um carro alugado e a quantidade de dias pelos quais ele foi alugado. calcule o preço a pagar, sabendo que o carro custa R$60 por dia e R$0,15 por Km rodado.

km = float(input("Quantos Km foram percorridos? Km "))
dias = int(input("Por quantos dias o carro foi alugado? "))

p = 60 * dias + 0.15 * km

print("O preço a pagar pelo alugel do carro é de R${:.2f}".format(p))
