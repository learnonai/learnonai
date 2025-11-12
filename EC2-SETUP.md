# AWS EC2 Deployment Guide

## Step 1: Launch EC2 Instance

1. Login to AWS Console: https://console.aws.amazon.com
2. Go to EC2 Dashboard
3. Click "Launch Instance"
4. Configure:
   - **Name**: learnonai-website
   - **AMI**: Amazon Linux 2023 (Free tier)
   - **Instance Type**: t2.micro (Free tier)
   - **Key Pair**: Create new or select existing (.pem file)
   - **Security Group**: 
     - Allow SSH (Port 22) from your IP
     - Allow HTTP (Port 80) from anywhere (0.0.0.0/0)
     - Allow HTTPS (Port 443) from anywhere (0.0.0.0/0)
5. Click "Launch Instance"

## Step 2: Connect to EC2

```bash
# Change permission of your key file
chmod 400 your-key.pem

# Connect to EC2 (replace with your IP and key)
ssh -i "your-key.pem" ec2-user@YOUR_EC2_PUBLIC_IP
```

## Step 3: Upload Website Files

**From your local machine:**

```bash
# Navigate to project folder
cd /Users/somesh.nawale/Desktop/System-pipeline/LearnOnAI

# Upload files to EC2 (replace with your IP and key)
scp -i "your-key.pem" -r * ec2-user@YOUR_EC2_PUBLIC_IP:/home/ec2-user/learnonai/
```

## Step 4: Deploy on EC2

**On EC2 instance (after SSH):**

```bash
# Make deploy script executable
chmod +x /home/ec2-user/learnonai/deploy.sh

# Run deployment
cd /home/ec2-user/learnonai
./deploy.sh
```

## Step 5: Access Your Website

Open browser: `http://YOUR_EC2_PUBLIC_IP`

## Optional: Add Custom Domain

1. Go to Route 53 in AWS
2. Create hosted zone for your domain
3. Add A record pointing to EC2 IP
4. Update domain nameservers

## Optional: Add SSL (HTTPS)

```bash
# Install Certbot
sudo yum install certbot python3-certbot-nginx -y

# Get SSL certificate
sudo certbot --nginx -d yourdomain.com -d www.yourdomain.com
```

## Troubleshooting

**Can't connect to EC2?**
- Check Security Group allows your IP on port 22
- Verify key file permissions: `chmod 400 your-key.pem`

**Website not loading?**
- Check Security Group allows port 80 (HTTP)
- Verify Nginx is running: `sudo systemctl status nginx`
- Check EC2 public IP is correct

**Need to update website?**
- Upload new files using scp
- Run: `sudo cp -r /home/ec2-user/learnonai/* /usr/share/nginx/html/`
- Restart: `sudo systemctl restart nginx`
