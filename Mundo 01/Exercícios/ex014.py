# escreva um programa que converta uma temperatura digitada em °C e converta para °F.

temp_C = float(input("Digite uma temperatura em °C: "))

temp_F = ((temp_C * 9 ) / 5) + 32

print("A temperatura em {}°C corresponde a {}°F!".format(temp_C, temp_F))