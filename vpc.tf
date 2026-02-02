resource "aws_vpc" "wordpress_vpc" {
    cidr_block=var.vpc_cidr
    enable_dns_hostnames=true
    enable_dns_support=true
    tags={
        Name="wordpress_vpc"
    }
}


resource "aws_subnet" "public_subnet_1" {
    vpc_id=aws_vpc.wordpress_vpc.id
    cidr_block=var.public_subnet_1_cidr
    availability_zone=var.az1
    tags={
        Name="public_subnet_1"
    }
}

resource "aws_subnet" "private_subnet_1" {
    vpc_id=aws_vpc.wordpress_vpc.id
    cidr_block=var.private_subnet_1_cidr
    availability_zone=var.az1
    tags={
        Name="private_subnet_1"
    }
}

resource "aws_subnet" "private_subnet_2" {
    vpc_id=aws_vpc.wordpress_vpc.id
    cidr_block=var.private_subnet_2_cidr
    availability_zone=var.az2
    tags={
        Name="private_subnet_2"
    }
}

resource "aws_internet_gateway" "internet_gateway_1" {
    vpc_id=aws_vpc.wordpress_vpc.id
    tags={
        Name="internet_gateway_1"
    }
}
resource "aws_route_table" "public_route_table_1" {
    vpc_id = aws_vpc.wordpress_vpc.id
    route{
        cidr_block="0.0.0.0/0"
        gateway_id=aws_internet_gateway.internet_gateway_1.id
    } 
    tags={
        Name="public_route_table_1"
    }
}
resource "aws_route_table_association" "public_subnet_association" {
    route_table_id = aws_route_table.public_route_table_1.id
    subnet_id = aws_subnet.public_subnet_1.id
  
}



