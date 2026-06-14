#!/usr/bin/env bash

# Exit immediately if a command exits with a non-zero status
set -e

# Prevent interactive prompts during installation
export DEBIAN_FRONTEND=noninteractive

echo "==> Updating package repository..."
apt-get update -y

echo "==> Installing Nginx web server..."
apt-get install -y nginx

echo "==> Creating user 'student'..."
if ! id -u student &>/dev/null; then
  useradd -m -s /bin/bash student
  echo "User 'student' created."
else
  echo "User 'student' already exists, skipping."
fi

echo "==> Creating custom test page..."
cat <<EOF > /var/www/html/index.html
<!DOCTYPE html>
<html lang="ru">
<head>
    <meta charset="UTF-8">
    <title>Homework 1 - Virtualization Basics</title>
    <style>
        body {
            font-family: -apple-system, BlinkMacSystemFont, "Segoe UI", Roboto, "Helvetica Neue", Arial, sans-serif;
            background-color: #0f172a;
            color: #f8fafc;
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh;
            margin: 0;
        }
        .container {
            background-color: #1e293b;
            padding: 2.5rem;
            border-radius: 12px;
            box-shadow: 0 10px 25px -5px rgba(0, 0, 0, 0.3), 0 8px 10px -6px rgba(0, 0, 0, 0.3);
            border: 1px solid #334155;
            max-width: 450px;
            width: 100%;
        }
        h1 {
            color: #38bdf8;
            margin-top: 0;
            margin-bottom: 1.5rem;
            font-size: 1.75rem;
            text-align: center;
            border-bottom: 2px solid #334155;
            padding-bottom: 0.75rem;
        }
        .info-row {
            display: flex;
            justify-content: space-between;
            margin-bottom: 1rem;
            font-size: 1.05rem;
        }
        .label {
            color: #94a3b8;
            font-weight: 500;
        }
        .value {
            color: #f1f5f9;
            font-weight: 600;
        }
        .status-badge {
            display: inline-block;
            margin-top: 1.5rem;
            background-color: #065f46;
            color: #34d399;
            padding: 0.5rem 1rem;
            border-radius: 9999px;
            font-size: 0.875rem;
            font-weight: 600;
            text-align: center;
            width: calc(100% - 2rem);
        }
    </style>
</head>
<body>
    <div class="container">
        <h1>ДЗ №1: Основы виртуализации</h1>
        <div class="info-row">
            <span class="label">ФИО:</span>
            <span class="value">Хошов Станислав</span>
        </div>
        <div class="info-row">
            <span class="label">Группа:</span>
            <span class="value">virtualization-and-containerization</span>
        </div>
        <div class="info-row">
            <span class="label">Дата:</span>
            <span class="value">$(date +"%d.%m.%Y %H:%M:%S %Z")</span>
        </div>
        <div class="status-badge">
            ✓ Nginx Provisioned Successfully
        </div>
    </div>
</body>
</html>
EOF

echo "==> Enabling Nginx service to run on boot and restarting..."
systemctl enable nginx
systemctl restart nginx

echo "==> Provisioning complete!"
