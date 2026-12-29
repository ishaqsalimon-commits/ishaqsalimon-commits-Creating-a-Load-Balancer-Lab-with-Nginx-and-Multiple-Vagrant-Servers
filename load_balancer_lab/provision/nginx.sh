
#!/bin/bash

apt-get update
apt-get install -y nginx

# Enable Nginx
systemctl enable nginx
systemctl start nginx

# Configure the upstream web servers
cat > /etc/nginx/sites-available/default <<'EOF'

upstream web_servers {
    server 192.168.56.11:80;
    server 192.168.56.12:80;
    server 192.168.56.13:80;
}

server {
    listen 80;
    server_name _;

    location / {
        proxy_pass http://web_servers;

        proxy_set_header Host $host;
        proxy_set_header X-Real-IP $remote_addr;
        proxy_set_header X-Forwarded-For $proxy_add_x_forwarded_for;
        proxy_set_header X-Forwarded-Proto $scheme;
    }
}

EOF

# Validate configuration
nginx -t

# Reload Nginx
systemctl reload nginx
