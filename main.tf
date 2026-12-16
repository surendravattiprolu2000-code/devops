provider "aws" {
  region = "us-east-1"
}
resource "aws_instance" "demo" {
  ami           = "ami-040bf97b1644734d8"
  instance_type = "t3.micro"
  tags = {
    Name = "dev-server"
  }
}
