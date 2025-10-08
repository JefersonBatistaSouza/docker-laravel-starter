#!/bin/bash

echo "===== FORMULÁRIO DE CONFIGURAÇÃO DO BUILD DO CONTAINER ====="

# Solicita informações do usuário  
read -p "Digite seu o nome do usuário do GIT: " GIT_USERNAME
read -p "Digite seu e-mail do GIT: " GIT_USEREMAIL
read -p "Digite o nome do  repositório " GIT_NAME_REPOSITORY
read -p "Digite o nome da  branch " GIT_BRANCHNAME
read -p "Digite o nome do  usuário do repositório " GIT_USERNAME_REPOSITORY
read -p "Digite o root path (Exemplo: /public): " APACHE_DOCUMENTROOT
echo ""
echo "|==========================================================================================================|"
echo "|ATENÇÃO: O nome do container definido no arquivo docker-compose.yml deve ser o mesmo nome do repositório  |" 
echo "|ATENÇÃO: O nome da imagem definido no arquivo docker-compose.yml deve ser o mesmo nome do repositório     |"
echo "|==========================================================================================================|"
echo ""
echo "Iniciando build da imagem Docker com os seguintes dados:"
echo "  ➤ GIT_USERNAME: $GIT_USERNAME"
echo "  ➤ GIT_USEREMAIL: $GIT_USEREMAIL"
echo "  ➤ IMAGE_BUILD: $GIT_NAME_REPOSITORY"
echo ""
# Aguarda 1 segundo
sleep 2
# Build da imagem Docker com argumentos passados
sudo docker build \
    --build-arg GIT_USERNAME=$GIT_USERNAME \
    --build-arg GIT_USEREMAIL=$GIT_USEREMAIL \
    --build-arg GIT_NAME_REPOSITORY=$GIT_NAME_REPOSITORY \
    --build-arg GIT_BRANCHNAME=$GIT_BRANCHNAME \
    --build-arg GIT_USERNAME_REPOSITORY=$GIT_USERNAME_REPOSITORY \
    --build-arg APACHE_DOCUMENTROOT=$APACHE_DOCUMENTROOT \
    -t $GIT_NAME_REPOSITORY .


# Sobe o container com Docker Compose
sudo docker compose up -d

# Copia o arquivo .env para dentro do container
sudo docker cp .env $GIT_NAME_REPOSITORY:/var/www/html/$GIT_NAME_REPOSITORY

sleep 3

# Abre o navegador (compatível com Windows e macOS/Linux)
if command -v xdg-open > /dev/null; then
    xdg-open http://localhost:8080
elif command -v open > /dev/null; then
    open http://localhost:8080
elif command -v start > /dev/null; then
    start http://localhost:8080
else
    echo "Abra manualmente: http://localhost:8080"
fi
