#!/bin/bash
clear
echo "Instalando Dependencias"

sudo apt update

sudo apt install git gcc make cmatrix glances duf -y

echo "Instalando paquetes"

apt install cmatrix 

git clone https://github.com/bartobri/no-more-secrets.git
cd ./no-more-secrets
make nms
make sneakers
sudo make install