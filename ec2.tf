# Fetch latest Amazon Linux 2023 AMI
data "aws_ami" "amazon_linux_2023" {
  most_recent = true
  owners      = ["amazon"]

  filter {
    name   = "name"
    values = ["al2023-ami-*-x86_64"]
  }

  filter {
    name   = "architecture"
    values = ["x86_64"]
  }
}

# EC2 Instance
resource "aws_instance" "example" {
  ami           = data.aws_ami.amazon_linux_2023.id
  instance_type = "t3.micro"

  tags = {
    Name = "amazon-linux-2023-ec2"
  }
}
resource "aws_instance" "example1" {
  ami           = data.aws_ami.amazon_linux_2023.id
  instance_type = "t3.micro"
  key_name      = "terraform-project"  # must match AWS key pair name
}
# Output for example1 EC2 instance public IP
output "example1_public_ip" {
  description = "Public IP of EC2 instance example1"
  value       = aws_instance.example1.public_ip
}


