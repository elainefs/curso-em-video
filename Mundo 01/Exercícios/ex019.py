# um professor quer sortear um dos seus quatro alunos para apagar o quadro. faça um programa que ajude ele, lendo o nome deles e escrevendo o nome do escolhido. 

# minha resolução

import random

a1 = input("Digite o nome do primeiro aluno: ")
a2 = input("Digite o nome do segundo aluno: ")
a3 = input("Digite o nome do terceiro aluno: ")
a4 = input("Digite o nome do quarto aluno: ")

escolhido = random.randrange(1, 5)

if escolhido == 1:
    print("O aluno escolhido é {}".format(a1))
elif escolhido == 2:
    print("O aluno escolhido é {}".format(a2))
elif escolhido == 3:
    print("O aluno escolhido é {}".format(a3))
elif escolhido == 4:
    print("O aluno escolhido é {}".format(a4))

# resolução do professor

# from random import choice

# n1 = str(input("Primeiro aluno: "))
# n2 = str(input("Segundo aluno: "))
# n3 = str(input("Terceiro aluno: "))
# n4 = str(input("Quarto aluno: "))

# lista = [n1, n2, n3, n4]
# escolhido = choice(lista)
# print("O aluno escolhido foi {}".format(escolhido))

