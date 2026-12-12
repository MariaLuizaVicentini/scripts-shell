#!/bin/bash

PATH_IMGS=~/Downloads/imagens-livros


for img in $@
do 
    convert $PATH_IMGS/$img.jpg $PATH_IMGS/$img.png
done