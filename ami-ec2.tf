data "aws_ami" "Devops_ami" {
  most_recent = true
  owners = ["self"]
  filter {
    name   = "name"
    values = var.value
  }
}

variable "value" {
  description = "AMI name filter values"
  type        = list(string)
}

resource "aws_instance" "Devops_instance" {
  ami           = "${data.aws_ami.Devops_ami.id}"
  instance_type = var.machinetype
  key_name = "ret"

  tags = {
    Name = "HelloWorld"
  }
}
