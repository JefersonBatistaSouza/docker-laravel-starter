# Base image
FROM php:8.1-apache

LABEL maintainer="Rondon Site <rondonsite@gmail.com>"

# Definir argumentos de build
ARG GIT_USERNAME
ARG GIT_USEREMAIL
ARG GIT_NAME_REPOSITORY
ARG GIT_BRANCHNAME
ARG GIT_USERNAME_REPOSITORY
ARG APACHE_DOCUMENTROOT

# Definir variáveis de ambiente para reuso
ENV APP_DIR=/var/www/html/${GIT_NAME_REPOSITORY}

# Instalar dependências do sistema e extensões PHP
RUN apt-get update && apt-get install -y \
    libpng-dev libjpeg62-turbo-dev libfreetype6-dev \
    git git-flow unzip bash curl \
    libxml2-dev libzip-dev libonig-dev libpq-dev firebird-dev \
    zsh wget \
    && docker-php-ext-install \
        pdo pdo_mysql pdo_firebird pdo_pgsql \
        mbstring zip exif pcntl bcmath gd \
    && rm -rf /var/lib/apt/lists/*

# Habilitar mod_rewrite do Apache
RUN a2enmod rewrite

# Configurar Apache para permitir .htaccess
RUN sed -i 's/AllowOverride None/AllowOverride All/g' /etc/apache2/apache2.conf

# Instalar Composer
RUN curl -sS https://getcomposer.org/installer \
    | php -- --install-dir=/usr/local/bin --filename=composer

# Criar diretório de aplicação
RUN mkdir -p $APP_DIR
WORKDIR $APP_DIR

# Clonar repositório Laravel
RUN git config --global credential.helper store \
    && git config --global user.name "${GIT_USERNAME}" \
    && git config --global user.email "${GIT_USEREMAIL}" \
    && git clone --depth 1 --branch ${GIT_BRANCHNAME} \
        https://github.com/${GIT_USERNAME_REPOSITORY}/${GIT_NAME_REPOSITORY}.git $APP_DIR \
    && rm -rf $APP_DIR/.git  # Remove o .git por segurança

# Ajustar DocumentRoot do Apache
RUN sed -i "s|/var/www/html|${APP_DIR}/${APACHE_DOCUMENTROOT}|" /etc/apache2/sites-available/000-default.conf

# Instalar dependências do Laravel
RUN composer install --no-interaction --prefer-dist \
    && chown -R www-data:www-data bootstrap/cache storage \
    && chmod -R 775 bootstrap/cache storage

# Voltar para root e definir shell padrão
USER root
RUN chsh -s /usr/bin/zsh www-data

# Expor a porta padrão do Apache
EXPOSE 80

# Iniciar o Apache
CMD ["apache2-foreground"]
