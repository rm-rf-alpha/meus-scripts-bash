#!/bin/bash

if [ "$#" -ne 1 ]; then
	echo "Fila da puta, esqueceu o nome do arquivo!"
	exit 1
fi

log_msg() {
	AGORA=$(date "+%H:%M:%S")
	echo "[$AGORA] $1"
}

logmsg "Criando o projeto [$NOME]..."

mkdir "$NOME"
cd "$NOME"

for SUBDIR in src tests docs
do
	log_msg "Criando a pasta $SUBDIR..."
	mkdir "$SUBDIR"
done

log_msg "Criando o arquivo index.js..."
touch src/index.js

log_msg "Projeto $NOME inciado com sucesso! Bora que bora."
