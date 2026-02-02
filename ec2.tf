resource "aws_instance" "wordpress_ec2" {
    ami=var.ami_id
    instance_type=var.ec2_instance_type
    subnet_id=aws_subnet.public_subnet_1.id
    vpc_security_group_ids=[aws_security_group.ec2_wordpress_security_group.id]
    associate_public_ip_address=true # for stable public ip we can attch elastic ip which will not change when the ec2 stop and started
    user_data=templatefile("userdata.sh",{
        db_name=var.db_name
        db_username=var.db_username
        db_password=var.db_password
        db_host=aws_db_instance.wordpress_db_mysql.address


    })


    tags={
        Name="wordpress_ec2"
    }
  
}