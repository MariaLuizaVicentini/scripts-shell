#!/bin/bash


converte_imagem(){

cd ~/Downloads/imagens-livros

if [ ! -d png ]
then
    mkdir png
fi


for img in *.jpg

do 
    local img_sem_ext=$(ls $img | awk -F. '{ print $1 }')


    convert $img_sem_ext.jpg png/$img_sem_ext.png
done

}

converte_imagem


echo $img_sem_ext