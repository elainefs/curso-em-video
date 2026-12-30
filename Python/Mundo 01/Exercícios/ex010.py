# crie um programa que leia quanto dinheiro uma pessoa tem na carteira e mostre quantos dólares ela pode comprar. U$ 1,00 = R$ 3,27

# minha resolução

dinheiro = float(input("Quanto dinheiro você tem na carteira? R$ "))

print("Com R${} você pode comprar U${:.2f}".format(dinheiro, (dinheiro / 3.27)))

# resolução do professor semelhante a minha