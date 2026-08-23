resource "aws_iam_role" "splunk" {
  name = "${var.instance_name}-role"

  assume_role_policy = jsonencode({
    Version = "2012-10-17"

    Statement = [{
      Effect = "Allow"

      Principal = {
        Service = "ec2.amazonaws.com"
      }

      Action = "sts:AssumeRole"
    }]
  })
}

resource "aws_secretsmanager_secret" "splunk" {
  name = "${var.instance_name}-admin-password"

  tags = {
    Name = "${var.instance_name}-admin-password"
  }
}

resource "aws_secretsmanager_secret_version" "splunk" {
  secret_id     = aws_secretsmanager_secret.splunk.id
  secret_string = var.splunk_password
}

resource "aws_iam_role_policy" "splunk" {
  name = "${var.instance_name}-secret-policy"
  role = aws_iam_role.splunk.id

  policy = jsonencode({
    Version = "2012-10-17"

    Statement = [{
      Effect = "Allow"

      Action = [
        "secretsmanager:GetSecretValue"
      ]

      Resource = aws_secretsmanager_secret.splunk.arn
    }]
  })
}

resource "aws_iam_instance_profile" "splunk" {
  name = "${var.instance_name}-profile"
  role = aws_iam_role.splunk.name
}

resource "aws_security_group" "splunk" {
  name        = "${var.instance_name}-sg"
  description = "Security group for Splunk"
  vpc_id      = var.vpc_id

  ingress {
    description = "Splunk Web"
    from_port   = 8000
    to_port     = 8000
    protocol    = "tcp"
    cidr_blocks = [var.splunk_cidr]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}

resource "aws_instance" "splunk" {
  ami                    = var.ami_id
  instance_type          = var.instance_type
  subnet_id              = var.subnet_id
  vpc_security_group_ids = [aws_security_group.splunk.id]

  iam_instance_profile = aws_iam_instance_profile.splunk.name

  user_data = <<-EOF
#!/bin/bash

cd /opt

yum install -y wget awscli

wget -O splunk-9.0.4.1-419ad9369127-Linux-x86_64.tgz \
https://download.splunk.com/products/splunk/releases/9.0.4.1/linux/splunk-9.0.4.1-419ad9369127-Linux-x86_64.tgz

tar -zxvf splunk-9.0.4.1-419ad9369127-Linux-x86_64.tgz -C /opt

rm -f splunk-9.0.4.1-419ad9369127-Linux-x86_64.tgz

cd /opt/splunk/bin

SPLUNK_PASSWORD=$(aws secretsmanager get-secret-value \
  --secret-id "${aws_secretsmanager_secret.splunk.id}" \
  --query SecretString \
  --output text)

./splunk start \
  --accept-license \
  --answer-yes \
  --no-prompt \
  --seed-passwd "$SPLUNK_PASSWORD"

./splunk enable boot-start

echo "Splunk is running on port 8000"
echo "Username: admin"

EOF

  tags = {
    Name = var.instance_name
  }
}