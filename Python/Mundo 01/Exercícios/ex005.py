# faça um programa que leia um número inteiro e mostre na tela o seu sucesso e seu antecessor

# minha resolução

n = int(input("Digite um número inteiro: "))

antecessor = n - 1
sucessor = n + 1

print("O antecessor de {} é {} e o seu sucesso é {}!".format(n, antecessor, sucessor))

# resolução do professor

# n = int(input("Digite um número inteiro: "))

# print("Analisando o valor {}, seu antecessor é {} e o seu sucessor é {}!".format(n, (n-1), (n+1)))
