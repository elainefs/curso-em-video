# crie um algoritmo que leia um número e mostre o seu dobro, triplo e raiz quadrada

# minha resolução

n = int(input("Digite um número: "))

dobro = n * 2
triplo = n * 3
r_quadrada = n ** (1/2)

print("O dobro de {} é {}, o triplo é {} e a sua raíz quadrada é {}!".format(n, dobro, triplo, r_quadrada))