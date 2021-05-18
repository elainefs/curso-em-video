# faça um programa que leia um número inteiro e mostre na tela o seu sucesso e seu antecessor

# minha resolução

n = int(input("Digite um número inteiro: "))

sucesso = n + 1
print("O sucesso de {} é: {}!".format(n, sucesso))

antecessor = n - 1
print("O antecessor de {} é: {}!".format(n, antecessor))