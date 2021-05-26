# faça um programa que leia o comprimento do catero oposto e do cateto adjacente de um triângulo retângulo, calcule e mostre o comprimento da hipotenusa.

import math

# minha resolução

c_oposto = float(input("Digite o cateto oposto: "))
c_adjacente = float(input("Digite o cateto adjacente: "))

hipotenusa = math.hypot(c_oposto, c_adjacente)

print("A hipotenusa é {:.2f}".format(hipotenusa))

# resolução do professor

# from math import hypot

# c_oposto = float(input("Digite o cateto oposto: "))
# c_adjacente = float(input("Digite o cateto adjacente: "))

# hipotenusa = hypot(c_oposto, c_adjacente)

# print("A hipotenusa é {:.2f}".format(hipotenusa))