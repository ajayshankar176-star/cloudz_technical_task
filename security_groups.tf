resource "aws_security_group" "ec2_wordpress_security_group" {
    vpc_id=aws_vpc.wordpress_vpc.id

ingress{
    from_port=80
    to_port=80
    protocol="tcp"
    cidr_blocks=["0.0.0.0/0"]  
}
ingress {
        from_port=22
        to_port=22
        protocol="tcp"
        cidr_blocks=["0.0.0.0/0"] # this should be only allow fromm my_ip but due to testing iam using allow anyone this should be not in production environamnet
    }
 
    egress{
        from_port=0
        to_port=0
        protocol=-1
        cidr_blocks = ["0.0.0.0/0"] 
    }
    tags={
        Name="wordpress_ec2_sg"
    }
}
resource "aws_security_group" "rds_sg" {
    vpc_id=aws_vpc.wordpress_vpc.id
ingress {
        from_port=3306
        to_port=3306
        protocol="tcp"
        security_groups=[aws_security_group.ec2_wordpress_security_group.id]
    }

    egress{
        from_port=0
        to_port=0
        protocol=-1
        cidr_blocks = ["0.0.0.0/0"]
    }
    tags={
        Name="wordpress_ec2_sg"
    }
}

