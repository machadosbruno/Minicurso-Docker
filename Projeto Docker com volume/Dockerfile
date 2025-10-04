# Ubuntu base
FROM ubuntu:22.04

ENV DEBIAN_FRONTEND=noninteractive

# Atualizar e instalar pacotes
RUN apt-get update && apt-get install -y \
    apache2 \
    php \
    php-mysqli \
    mariadb-server \
    mariadb-client \
    nano \
    wget \
    curl \
    procps \
    && apt-get clean \
    && rm -rf /var/lib/apt/lists/*

# Definir ServerName para suprimir aviso do Apache
RUN echo "ServerName localhost" > /etc/apache2/conf-available/servername.conf \
    && a2enconf servername

# Copiar código PHP
COPY . /var/www/html/
RUN chown -R www-data:www-data /var/www/html

# Copiar script de inicialização
COPY init.sh /init.sh
RUN chmod +x /init.sh

# Criar volume para persistência do MariaDB
VOLUME ["/var/lib/mysql"]

# Expor porta 80
EXPOSE 80

# Rodar script de inicialização
CMD ["/init.sh"]
