variable "ec2_instance_type" {
  default = "t2.micro"
  type = string
}

variable "ec2_root_storage_size" {
  default = 9
  type = number
}

variable "ec2_ami_id" {
  default = "ami-0de864d6a3bd20ea8"
  type = string
}

variable "ec2_instance_name" {
  default = "terraform_ec2_instance"
  type = string
}