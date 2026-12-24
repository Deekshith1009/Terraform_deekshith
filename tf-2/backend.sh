#!/bin/bash
set -e
apt-get update
apt-get install -y git python3-venv python3-pip
git clone ${repo_url} /opt/app
cd /opt/app/backend
python3 -m venv venv
./venv/bin/pip install -r requirements.txt

cat > /etc/systemd/system/flask.service <<EOF
[Service]
WorkingDirectory=/opt/app/backend
ExecStart=/opt/app/backend/venv/bin/gunicorn -b 0.0.0.0:5000 app:app
Restart=always
[Install]
WantedBy=multi-user.target
EOF

systemctl daemon-reload
systemctl enable --now flask