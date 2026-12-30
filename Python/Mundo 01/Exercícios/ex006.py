# crie um algoritmo que leia um número e mostre o seu dobro, triplo e raiz quadrada

# minha resolução

n = int(input("Digite um número: "))

dobro = n * 2
triplo = n * 3
r_quadrada = n ** (1/2)

print("O dobro de {} é {}, o triplo é {} e a sua raíz quadrada é {:.2f}!".format(n, dobro, triplo, r_quadrada))

# resolução do professor 01

# n = int(input("Digite um número: "))

# print("O dobro de {} vale {}.".format(n, (n * 2)))
# print("O triplo de {} vale {}. \nA raiz quadrada de {} é igual a {:.2f}.".format(n, (n * 3), n, (n ** (1/2))))

# resolução do professor 02

# n = int(input("Digite um número: "))

# print("O dobro de {} vale {}.".format(n, (n * 2)))
# print("O triplo de {} vale {}. \nA raiz quadrada de {} é igual a {:.2f}.".format(n, (n * 3), n, pow(n, (1/2))))

