# -------------------------



# VPC



# -------------------------



resource "aws_vpc" "project1_vpc" {



  cidr_block = "10.0.0.0/16"



  enable_dns_support = true



  enable_dns_hostnames = true







  tags = {



    Name = "project1-vpc"



  }



}







# -------------------------



# Subnet (Public)



# -------------------------



resource "aws_subnet" "public_subnet" {



  vpc_id = aws_vpc.project1_vpc.id



  cidr_block = "10.0.1.0/24"



  availability_zone = "${var.aws_region}a"



  map_public_ip_on_launch = true







  tags = {



    Name = "project1-public-subnet"



  }



}







# -------------------------



# Internet Gateway



# -------------------------



resource "aws_internet_gateway" "igw" {



  vpc_id = aws_vpc.project1_vpc.id







  tags = {



    Name = "project1-igw"



  }



}







# -------------------------



# Route Table



# -------------------------



resource "aws_route_table" "public_rt" {



  vpc_id = aws_vpc.project1_vpc.id







  route {



    cidr_block = "0.0.0.0/0"



    gateway_id = aws_internet_gateway.igw.id



  }







  tags = {



    Name = "project1-public-rt"



  }



}







# Associate route table with subnet



resource "aws_route_table_association" "public_assoc" {



  subnet_id = aws_subnet.public_subnet.id



  route_table_id = aws_route_table.public_rt.id



}







# -------------------------



# Security Group



# -------------------------



resource "aws_security_group" "web_sg" {



  name = "project1-web-sg"



  description = "Allow SSH and HTTP"



  vpc_id = aws_vpc.project1_vpc.id







  # SSH access only from your IP



  ingress {



    description = "SSH"



    from_port = 22



    to_port = 22



    protocol = "tcp"



    cidr_blocks = [var.my_ip]



  }







  # HTTP open for everyone



  ingress {



    description = "HTTP"



    from_port = 80



    to_port = 80



    protocol = "tcp"



    cidr_blocks = ["0.0.0.0/0"]



  }







  egress {



    description = "All outbound"



    from_port = 0



    to_port = 0



    protocol = "-1"



    cidr_blocks = ["0.0.0.0/0"]



  }







  tags = {



    Name = "project1-web-sg"



  }



}







# -------------------------



# Find Latest Ubuntu AMI



# -------------------------



data "aws_ami" "ubuntu" {



  most_recent = true



  owners = ["099720109477"] # Canonical







  filter {



    name = "name"



    values = ["ubuntu/images/hvm-ssd/ubuntu-jammy-22.04-amd64-server-*"]



  }



}







# -------------------------



# EC2 Instance



# -------------------------



resource "aws_instance" "web_server" {



  ami = data.aws_ami.ubuntu.id



  instance_type = var.instance_type



  subnet_id = aws_subnet.public_subnet.id



  vpc_security_group_ids = [aws_security_group.web_sg.id]



  key_name = var.key_name



  associate_public_ip_address = true



  root_block_device {







    encrypted   = true







    volume_size = 8







  }



  user_data = file("user_data.sh")



  



  tags = {



    Name = "project1-terraform-webserver"



  }



}




