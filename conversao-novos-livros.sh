#!/bin/bash



converte_imagem(){
    local path_img=$1

    local img_sem_ext=$(ls $path_img | awk -F. '{ print $1 }')

    convert $img_sem_ext.jpg $img_sem_ext.png
}

varrer_dir(){
    cd $1

    for arqv in *
        do
            local path_arquivo=$(find ~/Downloads/imagens-novos-livros/ -name $arqv)

            if [ -d $path_arquivo ]
            then
                #Entrar no diretorio e fazer varredura do conteúdo
                varrer_dir $path_arquivo            
            else    
                #convesão jpg pra png
                converte_imagem $path_arquivo
            fi

        done
}


varrer_dir ~/Downloads/imagens-novos-livros
if [ $? -eq 0 ]
then 
    echo "Conversão realizada com sucesso"
else
    echo "houve um problema na conversão"
fi