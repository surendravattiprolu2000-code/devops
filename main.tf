
provider "aws" {
  region = "us-west-1"
}

resource "aws_instance" "one" {
  count         = 4
  ami           = "ami-0bbc6941178e9f0a9"
  instance_type = "c7i-flex.large"
  key_name      = "rahamdocker"

  vpc_security_group_ids = ["sg-054d0d0333c295828"]

  tags = {
    Name = var.instance_names[count.index]
  }
}

variable "instance_names" {
  default = ["jenkins", "tomcat-1", "tomcat-2", "Monitoring server"]
}
