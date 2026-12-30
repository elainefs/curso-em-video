# faça um algoritmo que leia o salário de um funcionário e mostre seu novo salário, com 15% de aumento

# minha resolução

salario = float(input("Qual o seu salário? R$ "))

novo_salario = salario * 1.15

print("O seu novo salário com 15""%" " de aumento é R${:.2f}!".format(novo_salario))

# resolução do professor

# salario = float(input("Qual é o seu salário? R$ "))

# novo = salario + (salario * 15 / 100)

# print("O seu novo sálario com 15""%" " de aumento é R${:.2f}".format(novo))