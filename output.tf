output "wordpress_website_url" {
    description = "wordpress website public url"
    value = "http://${aws_instance.wordpress_ec2.public_ip}"

}
output "rds_endpoint" {
    description = "rds data base endpoint"
    value=aws_db_instance.wordpress_db_mysql.address 
}
