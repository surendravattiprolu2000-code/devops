provider "aws" {
  region = "us-east-1"
}
resource "aws_instance" "demo" {
  ami           = "ami-0bea84de378110048"
  instance_type = "t3.micro"
  tags = {
    Name = "dev-server"
  }
}
