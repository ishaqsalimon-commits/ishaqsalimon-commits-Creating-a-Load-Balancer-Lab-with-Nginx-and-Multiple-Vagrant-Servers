
#!/bin/bash

apt-get update
apt-get install -y nginx

SERVER_NUMBER="$1"

cat > /var/www/html/index.html <<EOF
<!DOCTYPE html>
<html>
<head>
    <title>Web Server ${SERVER_NUMBER}</title>
</head>
<body>
    <h1>Welcome to Web Server ${SERVER_NUMBER}</h1>

    <h2>Nginx Load Balancer Lab</h2>

    <p>This webpage is hosted by Web Server ${SERVER_NUMBER}.</p>

    <p>Server IP: 192.168.56.1${SERVER_NUMBER}</p>

    <p>Load balancing is working successfully!</p>
</body>
</html>
EOF

systemctl enable nginx
systemctl restart nginx
