resource "aws_instance" "myec2" {
    ami           = "ami-04a886c8e882e03dc"
    instance_type = "t3.micro"

    vpc_security_group_ids      = [aws_security_group.launch_wizard.id]
    subnet_id                   = aws_subnet.main.id
    user_data_replace_on_change = true

    user_data = <<-EOF
#!/bin/bash
yum update -y
yum install -y httpd mod_ssl
systemctl start httpd
systemctl enable httpd
echo "<h1>Hello World from $(hostname -f)</h1>" > /var/www/html/index.html
openssl req -x509 -nodes -days 365 -newkey rsa:2048 \
  -keyout /etc/pki/tls/private/localhost.key \
  -out /etc/pki/tls/certs/localhost.crt \
  -subj "/CN=localhost"
systemctl restart httpd
EOF

    tags = {
        Name = "MyEC2"
    }

    lifecycle {
        ignore_changes = []
    }
}

resource "aws_vpc" "main" {
    cidr_block = "172.31.0.0/16"

    lifecycle {
        ignore_changes = [tags]
    }
}

resource "aws_subnet" "main" {
    vpc_id                  = aws_vpc.main.id
    cidr_block              = "172.31.32.0/20"
    availability_zone       = "ap-northeast-1a"
    map_public_ip_on_launch = true

    lifecycle {
        ignore_changes = [tags]
    }
}

resource "aws_security_group" "launch_wizard" {
    name        = "launch-wizard"
    description = "launch-wizard created 2026-12-19T16:09:07.133Z"
    vpc_id      = aws_vpc.main.id

    ingress {
        from_port   = 80
        to_port     = 80
        protocol    = "tcp"
        cidr_blocks = ["0.0.0.0/0"]
    }

    ingress {
        from_port   = 22
        to_port     = 22
        protocol    = "tcp"
        cidr_blocks = ["0.0.0.0/0"]
    }

    ingress {
        from_port = 443
        to_port = 443
        protocol = "tcp"
        cidr_blocks = ["0.0.0.0/0"]    
        
    }
    
    


    egress {
        from_port   = 0
        to_port     = 0
        protocol    = "-1"
        cidr_blocks = ["0.0.0.0/0"]
    }

    lifecycle {
        ignore_changes = [tags]
    }
}
