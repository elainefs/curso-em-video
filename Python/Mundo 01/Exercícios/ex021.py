# faça um programa em Python que abra e reproduza o áudio de um arquivo MP3

# exemplo 01

import os
import pygame
pygame.init()
pygame.mixer.music.load(os.path.join(os.path.dirname(__file__), 'vienna.ogg'))
pygame.mixer.music.play()
pygame.event.wait()

# exemplo 02
# resolução do professor

# import pygame
# pygame.init()
# pygame.mixer.music.load('vienna.ogg')
# pygame.mixer.music.play()
# pygame.event.wait()

# o programa roda nos dois exemplos, mas não executa o áudio se usar o VS Code, usei o IDLE para executar o áudio. além disso, o programa só reconheceu o formato OGG. 
