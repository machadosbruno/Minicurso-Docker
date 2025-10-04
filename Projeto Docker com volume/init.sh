#!/bin/bash

# Configurar diretórios
mkdir -p /var/run/mysqld
chown -R mysql:mysql /var/run/mysqld
chown -R mysql:mysql /var/lib/mysql

# Inicializar banco se vazio
if [ ! -d "/var/lib/mysql/mysql" ]; then
    echo "Diretório vazio. Inicializando MariaDB..."
    mariadb-install-db --user=mysql --datadir=/var/lib/mysql
fi

# Iniciar MariaDB em background
mysqld_safe --datadir=/var/lib/mysql &

# Esperar MariaDB aceitar conexões
echo "Aguardando MariaDB iniciar..."
MAX_TRIES=30
TRIES=0
until mysql -uroot -e "SELECT 1;" >/dev/null 2>&1; do
    TRIES=$((TRIES+1))
    if [ $TRIES -ge $MAX_TRIES ]; then
        echo "Erro: MariaDB não iniciou em tempo hábil."
        exit 1
    fi
    sleep 2
done
echo "MariaDB iniciado com sucesso!"

# Apaga o index.html padrão do Apache
rm -f /var/www/html/index.html

# Criar banco de dados e usuário se ainda não existir
DB_EXISTS=$(mysql -uroot -e "SHOW DATABASES LIKE 'Topicos';" | grep Topicos || true)
if [ -z "$DB_EXISTS" ]; then
    echo "Criando banco de dados e usuário..."
    mysql -uroot <<MYSQL_SCRIPT
CREATE DATABASE Topicos CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE Topicos;
CREATE TABLE Clientes (
    Id_Cliente INT AUTO_INCREMENT PRIMARY KEY,
    Nome VARCHAR(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
    Endereco VARCHAR(150) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
    Cidade VARCHAR(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
    Telefone VARCHAR(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci
);
INSERT INTO Clientes (Nome, Endereco, Cidade, Telefone) VALUES
('Ana Souza','Rua das Flores,123','São Paulo','(11)91234-5678'),
('Carlos Pereira','Av. Paulista,456','São Paulo','(11)99876-5432'),
('Mariana Lima','Rua Verde,789','Rio de Janeiro','(21)93456-7890'),
('João Silva','Rua Azul,12','Belo Horizonte','(31)98888-1111'),
('Fernanda Costa','Av. Brasil,55','Curitiba','(41)97777-2222'),
('Ricardo Gomes','Rua das Palmeiras,88','Salvador','(71)96666-3333'),
('Juliana Martins','Rua Central,300','Fortaleza','(85)95555-4444'),
('Pedro Oliveira','Av. Atlântica,1010','Rio de Janeiro','(21)94444-5555'),
('Camila Rocha','Rua Bela Vista,22','São Paulo','(11)93333-6666'),
('Thiago Almeida','Rua do Sol,15','Recife','(81)92222-7777'),
('Luciana Santos','Rua Norte,400','Porto Alegre','(51)91111-8888'),
('Felipe Barros','Av. Getúlio Vargas,90','Manaus','(92)98877-9999'),
('Vanessa Ferreira','Rua Nova,11','Natal','(84)97766-0000'),
('Rafael Cardoso','Rua da Praia,200','Florianópolis','(48)96655-1111'),
('Patrícia Melo','Av. Independência,77','Porto Alegre','(51)95544-2222'),
('André Teixeira','Rua Rio Branco,123','São Luís','(98)94433-3333'),
('Gabriela Castro','Rua das Oliveiras,90','Vitória','(27)93322-4444'),
('Daniel Moreira','Rua do Comércio,300','Campinas','(19)92211-5555'),
('Aline Barbosa','Rua Santa Clara,75','Niterói','(21)91100-6666'),
('Gustavo Ribeiro','Av. das Américas,5000','Rio de Janeiro','(21)98899-7777'),
('Sabrina Moura','Rua Imperial,60','Recife','(81)97788-8888'),
('Eduardo Nunes','Rua XV de Novembro,40','Curitiba','(41)96677-9999'),
('Larissa Dias','Rua Goiás,18','Goiânia','(62)95566-0000'),
('Marcelo Fonseca','Rua Ceará,27','Fortaleza','(85)94455-1111'),
('Tatiane Araújo','Rua Bahia,300','Salvador','(71)93344-2222'),
('Bruno Carvalho','Rua Paraná,12','Londrina','(43)92233-3333'),
('Isabela Pires','Rua Amazonas,99','Manaus','(92)91122-4444'),
('Rodrigo Batista','Rua Sergipe,45','Belo Horizonte','(31)98833-5555'),
('Carolina Mendes','Rua Espírito Santo,80','Vitória','(27)97744-6666'),
('Lucas Faria','Rua Pernambuco,15','Recife','(81)96655-7777');

CREATE USER 'appuser'@'localhost' IDENTIFIED BY 'minhasenha';
GRANT ALL PRIVILEGES ON Topicos.* TO 'appuser'@'localhost' IDENTIFIED BY 'minhasenha';
FLUSH PRIVILEGES;
MYSQL_SCRIPT


else
    echo "Banco Topicos já existe, pulando criação."
fi

# Iniciar Apache no foreground
/usr/sbin/apache2ctl -D FOREGROUND
