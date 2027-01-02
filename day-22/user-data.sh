#!/bin/bash
apt-get update -y
apt-get install -y apache2 docker.io
systemctl enable --now apache2 docker
usermod -aG docker ubuntu
echo "<h1>Hello, I am Nithish</h1><p>Apache and Docker installed by user data</p>" > /var/www/html/index.html
