# crie um programa que leia um número real qualquer pelo teclado e mostre na tela a sua porção inteira.. ex: digite um número 6.127 o número tem a parte inteira 6

import math

# minha resolução

n = float(input("Digite um número real: "))

print("O número digitado é {} e tem a parte inteira {}".format(n, math.floor(n)))

# resolução do professor 01

# from math import trunc

# n = float(input("Digite um número real: "))

# print("O número digitado é {} e tem a parte inteira {}".format(n, trunc(n)))

# resolução do professor 02

# n = float(input("Digite um número real: "))

# print("O número digitado é {} e tem a parte inteira {}".format(n, int(n)))


