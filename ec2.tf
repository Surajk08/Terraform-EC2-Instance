# AWS ec2 Instance 

# Key Pair (Login)

resource "aws_key_pair" "my_key_pair" {
    key_name = "terra-key-ec2"
    public_key = file("terra-key-ec2.pub")
}


# VPC & Security Group

resource "aws_default_vpc" "default" {}

# Security Group (Port Opening)

resource "aws_security_group" "my_security_group" {
    name = "automate-sg"
    description = "This will allow all inbound and outbound traffic"
    vpc_id = aws_default_vpc.default.id  

    #Inboud Rules (Ingress)

    ingress {
        from_port = 22
        to_port = 22
        protocol = "tcp"
        cidr_blocks = ["0.0.0.0/0"]
        description = "SSH traffic"
    }

    ingress {
        from_port = 80
        to_port = 80
        protocol = "tcp"
        cidr_blocks = ["0.0.0.0/0"]
        description = "HTTP traffic"
    }

    ingress {
        from_port = 8000
        to_port = 8000
        protocol = "tcp"
        cidr_blocks = ["0.0.0.0/0"]
        description = "flask app"
    }

    # Outbound Rules (Egress)

    egress {
        from_port = 0
        to_port = 0
        protocol = "-1" # equivalent to all ports
        cidr_blocks = ["0.0.0.0/0"]
        description = "Allow all outbound traffic"
    }

    tags = { 
        Name = "automate-security-group"
    }
}

# EC2 Instance

resource "aws_instance" "my_instance" {
    key_name = aws_key_pair.my_key_pair.key_name # interpolation to get the key name from the aws_key_pair resource
    security_groups = [aws_security_group.my_security_group.name]
    instance_type = var.ec2_instance_type # using variable for instance type
    ami = var.ec2_ami_id  # Ubuntu Server 22.04 LTS (HVM), SSD Volume Type in us-east-1
    user_data = filebase64("install_nginx.sh")
    
    root_block_device {
        volume_size = var.ec2_root_stroage_size
        volume_type = "gp3"
    }

    tags = {
        Name = "terraform-automate-ec2-instance"
    }


}








