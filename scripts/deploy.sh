#!/bin/bash

set -e

echo "Updating system and installing NGINX..."
sudo apt update -y
sudo apt install nginx -y

echo "Creating website directory..."
sudo mkdir -p /var/www/group5newsblog

echo "Cleaning old website files..."
sudo rm -rf /var/www/group5newsblog/*

echo "Preparing css and js folders..."
mkdir -p /home/ubuntu/css
mkdir -p /home/ubuntu/js

if [ -f /home/ubuntu/styles.css ]; then
    mv /home/ubuntu/styles.css /home/ubuntu/css/
fi

if [ -f /home/ubuntu/main.js ]; then
    mv /home/ubuntu/main.js /home/ubuntu/js/
fi

echo "Copying website files..."
sudo cp /home/ubuntu/index.html /var/www/group5newsblog/
sudo cp /home/ubuntu/about.html /var/www/group5newsblog/
sudo cp -r /home/ubuntu/css /var/www/group5newsblog/
sudo cp -r /home/ubuntu/js /var/www/group5newsblog/

echo "Creating nginx config..."
sudo tee /etc/nginx/sites-available/group5newsblog > /dev/null <<EOF
server {
    listen 80;
    listen [::]:80;

    server_name _;

    root /var/www/group5newsblog;
    index index.html;

    location / {
        try_files \$uri \$uri/ =404;
    }
}
EOF

echo "Enabling site..."
sudo ln -sf /etc/nginx/sites-available/group5newsblog /etc/nginx/sites-enabled/group5newsblog

echo "Removing default nginx site..."
sudo rm -f /etc/nginx/sites-enabled/default

echo "Testing nginx configuration..."
sudo nginx -t

echo "Restarting nginx..."
sudo systemctl restart nginx
sudo systemctl enable nginx

echo "Deployment completed successfully!"
echo "Open your site here: http://13.60.60.195"