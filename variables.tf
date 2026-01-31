variable "aws_region" {



  description = "AWS region where resources will be created"



  type = string



  default = "eu-west-1"



}







variable "instance_type" {



  description = "EC2 instance type"



  type = string



  default = "t2.micro"



}







variable "key_name" {



  description = "Existing AWS key pair name (same name used while creating pem in AWS)"



  type = string



}







variable "my_ip" {



  description = "Your public IP for SSH access (example: 1.2.3.4/32)"



  type = string



}




