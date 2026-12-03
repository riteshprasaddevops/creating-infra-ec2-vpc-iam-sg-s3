resource "aws_instance" "server" {
  ami                         = var.ami-id
  instance_type               = var.instance-type
  key_name                    = var.key-name
  subnet_id                   = aws_subnet.public-subnet.id
  associate_public_ip_address = true
  security_groups             = [aws_security_group.terraform-sg.id]
  tags = {
    Name = var.server-name
  }
  user_data = <<-EOF
              #!/bin/bash
                sudo yum update -y
                apt install -y apache2
                systemctl start apache2
                systemctl enable apache2
                mkdir /var/www/html/terraform
                echo "<h1>Welcome to Terraform Server and Apache2</h1>" > /var/www/html/terraform/index.html
              EOF
}