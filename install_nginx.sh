#!/bin/bash
sudo apt-get update
sudo apt-get install -y nginx
sudo systemctl start nginx
sudo systemctl enable nginx

echo "<h1>Welcome to Nginx on AWS EC2</h1>" | sudo tee /var/www/html/index.html