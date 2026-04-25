FROM php:8.2-apache

# PHP 扩展
# phpMyAdmin 需要 mysqli 来连接数据库，需要 gd/zip 等处理文件
RUN apt-get update && apt-get install -y \ 
libpng-dev \ 
libzip-dev \ 
&& docker-php-ext-install mysqli gd zip

# 将解压好的源码复制到 Apache 的网页根目录
COPY ./pma_src /var/www/html

# 修正权限，确保 Apache 有权读取文件
RUN chown -R www-data:www-data /var/www/html

#  配置 phpMyAdmin 连接的数据库地址
# 默认连接名为 'my-mysql' 的容器，因为PHP和mysql不在一个容器里面
RUN cp /var/www/html/config.sample.inc.php /var/www/html/config.inc.php \
    && sed -i "s/localhost/my-mysql/g" /var/www/html/config.inc.php

# 暴露端口
EXPOSE 80