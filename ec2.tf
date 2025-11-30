#key pair

resource "aws_key_pair" "my_key" {
  key_name   = "${var.env}-infra-app-key"
  public_key = file("terrfirst-ec2-key.pub")

}

#vpc 

resource "aws_default_vpc" "deployer" {
  
}

#security groups
resource "aws_security_group" "my_security_group" {
  name        = "${var.env}-info-app-sg"
  description = "Allow SSH and HTTP"
  vpc_id = aws_default_vpc.deployer.id
  

  ingress {
    description = "SSH"
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    description = "HTTP"
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "${var.env}-info-app-sg"
  }
}

#ec2
resource "aws_instance" "my_ec2_instance" {
    count = var.instance_count
    
    depends_on = [aws_key_pair.my_key, aws_security_group.my_security_group]  #meta arguments 
    tags = {
      name = "${var.env}-infra-app-instance"
      envoirment = var.env
    }
    key_name = aws_key_pair.my_key.key_name
    security_groups = [aws_security_group.my_security_group.name]
    instance_type = var.instance_type
    ami = var.ami_id #linux uboun2"
    root_block_device {
      volume_size = var.volume_size
      volume_type = var.volume_type
    }
    
    
}
