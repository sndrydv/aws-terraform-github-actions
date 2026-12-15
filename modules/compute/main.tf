
resource "aws_instance" "web" {
  ami                    = var.ami_id
  instance_type           = var.instance_type
  subnet_id               = var.subnet_id
  vpc_security_group_ids = [var.security_group_id]
  iam_instance_profile    = var.iam_instance_profile

  user_data = <<-EOF
    #!/bin/bash
    set -eux

    dnf update -y
    dnf install -y nginx

    systemctl enable nginx
    systemctl start nginx

    cat > /usr/share/nginx/html/index.html <<'HTML'
    <!DOCTYPE html>
    <html>
    <head>
      <title>Project 03</title>
      <style>
        body {
          font-family: Arial, sans-serif;
          background: #f4f7fb;
          text-align: center;
          padding: 80px;
        }
        .container {
          background: white;
          padding: 40px;
          border-radius: 12px;
          max-width: 700px;
          margin: auto;
          box-shadow: 0 4px 12px rgba(0,0,0,0.1);
        }
        h1 {
          color: #232f3e;
        }
        p {
          color: #555;
          font-size: 18px;
        }
      </style>
    </head>
    <body>
      <div class="container">
        <h1>AWS Terraform Project 03</h1>
        <p>Infrastructure deployed using Terraform.</p>
        <p>Automated using GitHub Actions CI/CD.</p>
        <p>Nginx Web Server is running successfully.</p>
      </div>
    </body>
    </html>
    HTML
  EOF

  user_data_replace_on_change = true

  tags = {
    Name = "${var.project_name}-web-server"
  }
}

resource "aws_eip" "web" {
  domain = "vpc"

  tags = {
    Name = "${var.project_name}-web-eip"
  }
}

resource "aws_eip_association" "web" {
  instance_id   = aws_instance.web.id
  allocation_id = aws_eip.web.id
}
