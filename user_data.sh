#!/bin/bash
set -e
apt-get update
apt-get install -y git python3-venv python3-pip nodejs npm

git clone ${repo_url} /opt/app

cd /opt/app/backend
python3 -m venv venv
./venv/bin/pip install -r requirements.txt

cd /opt/app/frontend
npm install

cat > /etc/systemd/system/flask.service <<EOF
[Service]
WorkingDirectory=/opt/app/backend
ExecStart=/opt/app/backend/venv/bin/gunicorn -b 0.0.0.0:5000 app:app
Restart=always
[Install]
WantedBy=multi-user.target
EOF

cat > /etc/systemd/system/express.service <<EOF
[Service]
WorkingDirectory=/opt/app/frontend
Environment=BACKEND_URL=http://localhost:5000
ExecStart=/usr/bin/node server.js
Restart=always
[Install]
WantedBy=multi-user.target
EOF

systemctl daemon-reload
systemctl enable --now flask express
