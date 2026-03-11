resource "aws_instance" "web" {

  ami           = "ami-0f58b397bc5c1f2e8"
  instance_type = "t2.micro"

  subnet_id = aws_subnet.public_subnet.id

  vpc_security_group_ids = [
    aws_security_group.web_sg.id
  ]

  user_data = <<-EOF
              #!/bin/bash
              yum update -y
              yum install httpd git -y

              systemctl start httpd
              systemctl enable httpd

              cd /tmp
              git clone https://github.com/SwarupsinhPatil/registration1.git

              cp -r my-static-site/* /var/www/html/

              systemctl restart httpd
              EOF

  tags = {
    Name = "Terraform-WebServer"
  }
}
