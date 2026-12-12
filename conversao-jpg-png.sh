#!/bin/bash


converte_imagem(){

cd ~/Downloads/idmagens-livros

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

converte_imagem 2>log/erro_conversao.txt



if [ $? -eq 0 ]
then
    echo "conversão realizada com sucesso"
else
    echo "houve uma falha no processo"
fi
