# faça um programa que leia a largura e a altura de uma parede em metros, calcule a sua área e a quantidade de tinta necessária para pintá-la, sabendo que cada litro de tinta,pinta uma área de 2m2.

# minha resolução

largura = float(input("Qual a largura da parede? "))
altura = float(input("Qual a altura da parede? "))

area = largura * altura
q_tinta = area / 2

print("Área da parede igual a {} metros.".format(area))
print("Serão necessários {} litros de tinta para pintar a parede.".format(q_tinta))

# resolução do professor semelhante a minha