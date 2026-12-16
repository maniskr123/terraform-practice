resource "aws_instance" "web_server" {
    ami = data.aws_ami.amazon_linux.id
    instance_type = "t3.micro"

    tags = {
        Name = "Terraform-EC2"
    }

}

# Fetching the AMI 

data "aws_ami" "amazon_linux" {
    most_recent = true
    owners = ["amazon"]

    filter {
        name = "name"
        values = ["al2023-ami-2023*-x86_64"]
    }
}