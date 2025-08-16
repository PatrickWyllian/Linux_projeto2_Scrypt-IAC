#!/bin/bash


echo "atualizando o servidor"

apt-get update 
apt-get upgrade -y

echo "instalando servidor web"

apt-get install apache2 -y

echo "instalando descompactador zip"

apt-get install unzip -y

echo "baixando aplicacao"

cd /tmp/

wget https://github.com/denilsonbonatti/linux-site-dio/archive/refs/heads/main.zip 

echo "descompactando aplicacao"

unzip main.zip

cd linux-site-dio-main

echo "copiando aplicacao para servidor web"

cp -r * /var/www/html
 

echo "aplicacao na web com sucesso!!!"
