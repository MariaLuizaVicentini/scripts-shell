#!/bin/bash

cd ~/Downloads/imagens-livros


for img in *.jpg

do 
    # exe cmd que pega a img e remove a estensão do nome do arqv 
    img_sem_ext=$(ls $img | awk -F. '{ print $1 }')

    
    convert $img_sem_ext.jpg $img_sem_ext.png
done