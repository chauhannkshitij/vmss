#!/bin/bash

apt update
apt install nginx -y

cat <<EOF > /etc/nginx/sites-available/default
server {
    listen 80;

    location / {
        return 200 "VMSS Web Tier 🚀";
    }

    location /api/ {
        proxy_pass http://10.0.2.4:5000/api/;
    }
}
EOF

systemctl restart nginx