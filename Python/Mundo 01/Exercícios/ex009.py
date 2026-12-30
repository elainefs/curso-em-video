# faça um programa que leia um número inteiro qualquer e mostre na tela a sua tabuada.

# minha resolução 

print('-' * 30)

print("         TABUADA     ")

print('-' * 30)

soma = print("Tabuada da soma [1]")
div = print("Tabuada da divisão [2]")
sub = print("Tabuada da subtração [3]")
mult = print("Tabuada da multiplicação [4]\n")

tipo = int(input("Digite o número do tipo de tabuada que você quer: "))

if (tipo != 1) and (tipo != 2) and (tipo != 3) and (tipo != 4):
    print("Esse não é um número válido")
    tipo = int(input("Digite o número do tipo de tabuada que você quer: "))
else:
    n = int(input("Digite um número inteiro: "))
    print('-' * 20)
    i = 1

    while i <= 9:
        if tipo == 1:
            soma = n + i
            print(n, "+", i, "=", soma)
            i = i + 1
        elif tipo == 2:
            divisao = n / i
            print(n, "/", i, "= %.2f" % (divisao))
            i = i + 1
        elif tipo == 3:
            subtracao = n - i
            print(n, "-", i, "=", subtracao)
            i = i + 1
        else:
            multiplicacao = n * i
            print(n, "x", i, "=", multiplicacao)
            i = i + 1        

# na aula o professor fez print por print de multiplicação
    