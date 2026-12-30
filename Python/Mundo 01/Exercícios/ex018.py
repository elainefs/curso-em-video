# faça um programa que leia um ângulo qualquer e mostre na tela o valor do seno, cosseno e tangente desse ângulo

import math

a = float(input("Digite um ângulo: "))

seno = math.sin(math.radians(a))
cos = math.cos(math.radians(a))
tag = math.tan(math.radians(a))

print("Para o ângulo {}, o seno é {:.2f}, o cosseno {:.2f} e a tangente {:.2f}".format(a, seno, cos, tag))

# foi preciso converter o valor que é em graus para radianos

# o professor importou apenas os metodos usados e não modulo math todo
# from math import radians, sin, cos, tan

