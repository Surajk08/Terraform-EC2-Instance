variable "ec2_instance_type" {
    default = "t2.micro"
    type = string
}

variable "ec2_root_stroage_size" {
    default = 20
    type = number
}

variable "ec2_ami_id" {
    default = "ami-0b6c6ebed2801a5cb"
    type = string
}