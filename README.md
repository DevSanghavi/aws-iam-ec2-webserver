# AWS IAM & EC2: Static Website on an EC2 Web Server

Module 02 project of my AWS Cloud & DevOps internship at Codomax Digital Solutions.

A static HTML website served by **Apache** on an **Amazon EC2** instance (Amazon Linux 2023). Access to the AWS account is managed with **IAM** (group, user, MFA) following the principle of least privilege.

## Architecture

![Architecture](docs/architecture.png)

The editable diagram is in `docs/architecture.drawio` (open it at app.diagrams.net).

## What I did

1. Created an AWS account (Free plan) and protected the root user with MFA.
2. Set up a daily cost budget so I get alerted on unexpected spending.
3. Created an IAM group with managed policies and an IAM user with MFA.
4. Launched an EC2 instance and attached a Security Group (HTTP 80 open, SSH 22 only from my IP).
5. Connected over SSH, installed Apache and deployed `index.html`.

## Commands used on the server

```bash
sudo dnf update -y
sudo dnf install -y httpd git
sudo systemctl enable --now httpd
git clone https://github.com/DevSanghavi/aws-iam-ec2-webserver.git
sudo cp aws-iam-ec2-webserver/index.html /var/www/html/index.html
sudo systemctl status httpd
```

## Files

| File | Purpose |
| --- | --- |
| `index.html` | The website |
| `user-data.sh` | Optional script to install Apache automatically at launch |
| `docs/architecture.png` / `.drawio` | Architecture diagram |

## Live website

`http://13.201.188.236/` (replace with the public IPv4 address of the instance)

## What I learned

- Why the root user should not be used for daily work, and how MFA protects it
- How IAM users, groups, roles and policies control access
- How a Security Group works as a virtual firewall for an EC2 instance
- How to install and manage a web server on Linux with `dnf` and `systemctl`

## Security notes

No keys, passwords or `.pem` files are stored in this repository.
