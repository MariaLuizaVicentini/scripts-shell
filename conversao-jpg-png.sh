#!/bin/bash

cd ~/Downloads/imagens-livros

if [ ! -d png ]
then
    mkdir png
fi


for img in *.jpg

do 
    img_sem_ext=$(ls $img | awk -F. '{ print $1 }')


    convert $img_sem_ext.jpg png/$img_sem_ext.png
done