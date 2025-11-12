#!/bin/bash

# AWS EC2 Deployment Script for Learn On AI

echo "Installing Nginx..."
sudo yum update -y
sudo yum install nginx -y

echo "Starting Nginx..."
sudo systemctl start nginx
sudo systemctl enable nginx

echo "Deploying website files..."
sudo rm -rf /usr/share/nginx/html/*
sudo cp -r /home/ec2-user/learnonai/* /usr/share/nginx/html/

echo "Setting permissions..."
sudo chmod -R 755 /usr/share/nginx/html
sudo chown -R nginx:nginx /usr/share/nginx/html

echo "Restarting Nginx..."
sudo systemctl restart nginx

echo "Deployment complete! Your site is live at http://YOUR_EC2_IP"
