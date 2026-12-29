#!/bin/bash
# Optional: paste this into "Advanced details > User data" when launching the instance.
# It installs Apache and starts it automatically on first boot.
dnf update -y
dnf install -y httpd git
systemctl enable --now httpd
echo "<h1>Server is up. Replace this with index.html</h1>" > /var/www/html/index.html
