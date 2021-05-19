# faça um algoritmo que leia o preço de um produto e mostre seu novo preço, com 5% de desconto.

# minha resolução 

produto = float(input("Qual o preço do produto? R$ "))

desconto = produto * 0.95

print("O novo valor do produto com desconto é R${:.2f}!".format(desconto))

# resolução do professor

# preco = float(input("Qual o preço do produto? R$ "))

# novo = preco - (preco * 5 / 100)

# print("O novo valor do produto com desconto é R${:.2f}!".format(novo))
