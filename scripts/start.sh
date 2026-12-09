

#!/bin/bash
set -e

APP_DIR="/var/www/student-feedback"

cd "$APP_DIR"

# Create Python virtual environment
python3 -m venv venv

# Install application dependencies
./venv/bin/pip install --upgrade pip
./venv/bin/pip install -r requirements.txt

# Create systemd service
cat > /etc/systemd/system/student-feedback.service <<EOF
[Unit]
Description=Student Feedback Flask Application
After=network.target

[Service]
User=ec2-user
WorkingDirectory=$APP_DIR
ExecStart=$APP_DIR/venv/bin/gunicorn --workers 2 --bind 0.0.0.0:5000 app:app
Restart=always

[Install]
WantedBy=multi-user.target
EOF

# Start application
systemctl daemon-reload
systemctl enable student-feedback
systemctl restart student-feedback

echo "Student Feedback Application Started Successfully"
