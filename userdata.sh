#!/bin/bash
set -e
# update system
yum update -y
# install apache ,PHP,  MYSQL-CLIENT ,wget
yum install -y httpd php php-mysqlnd wget

#start and enable services
systemctl enable httpd
systemctl start httpd

#download and extract wordpress
cd /var/www/html
wget https://wordpress.org/latest.tar.gz
tar -xzf latest.tar.gz
rm -f latest.tar.gz

#move wordpress files to web root
cp -r wordpress/* .
rm -rf wordpress

# set ownership
chown -R apache:apache  /var/www/html
chmod -R 755 /var/www/html

#configure wordpress
cp wp-config-sample.php wp-config.php

sed -i "s/database_name_here/${db_name}/" wp-config.php
sed -i "s/username_here/${db_username}/" wp-config.php
sed -i "s/password_here/${db_password}/" wp-config.php
sed -i "s/localhost/${db_host}/" wp-config.php

# restart apache
systemctl restart httpd