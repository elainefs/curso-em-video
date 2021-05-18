# escreva um programa que leia um valor em metros e o exiba convertido em centímetros e milímetros

# minha resolução

metros = int(input("Digite um valor em metros: "))

centimetros = metros * 100

milimetros = centimetros * 10

print("{} metros equivalem a {} centímetros e {} milímetros".format(metros, centimetros, milimetros))