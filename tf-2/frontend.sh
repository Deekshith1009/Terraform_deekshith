#!/bin/bash
set -e
apt-get update
apt-get install -y git nodejs npm
git clone ${repo_url} /opt/app
cd /opt/app/frontend
npm install

cat > /etc/systemd/system/express.service <<EOF
[Service]
WorkingDirectory=/opt/app/frontend
Environment=BACKEND_URL=http://${backend_ip}:5000
ExecStart=/usr/bin/node server.js
Restart=always
[Install]
WantedBy=multi-user.target
EOF

systemctl daemon-reload
systemctl enable --now express