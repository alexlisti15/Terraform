#region y provedor que uso

provider "aws"{
    region ="us-east-1"
    
}

resource "aws_vpc" "vpc_alex"{
    cidr_block = "192.168.1.0/24"
    tags = {
        Name = "tf-vpc_alex"
    }

}

resource "aws_subnet" "subnet1_alex"{
    vpc_id = aws_vpc.vpc_alex.id
    cidr_block = "192.168.1.0/26"
    availability_zone = "us-east-1a"

    tags ={
        Name = "tf-subred"
    }

}

resource "aws_security_group" "gs_migrupo"{
    name = "gs_migrupo"
    vpc_id = aws_vpc.vpc_alex.id

    ingress{
        cidr_blocks = ["0.0.0.0/0"]
        description = "Acceso al puerto 80 desde fuera"
        from_port = 80
        to_port = 80
        protocol = "TCP"

    }

}

resource "aws_instance" "example"{
    ami = "ami-0ed094fb1304fd857"
    instance_type = "t3.micro"
    key_name = "vockey"
    subnet_id = aws_subnet.subnet1_alex.id
    associate_public_ip_address = "true"
    vpc_security_group_ids = [aws_security_group.gs_migrupo.id]

    tags ={
        Name = "Ec2Instance"
    }

}



