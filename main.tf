

module "dev-infra" {
  source         = "./infra"
  env            = "dev"
  hashi_key      = "student"
  instance_count = 2
  instance_type  = "t2.micro"
  ami_id         = "ami-02d26659fd82cf299"
  volume_type    = "gp3"
  volume_size    = 8
  

}

module "test-infra" {
  source         = "./infra"
  env            = "test"
  hashi_key      = "student"
  instance_count = 1
  instance_type  = "t2.micro"
  ami_id         = "ami-02d26659fd82cf299"
  volume_type    = "gp3"
  volume_size    = 10
  

}

module "prod-infra" {
  source         = "./infra"
  env            = "prod"
  hashi_key      = "student"
  instance_count = 3
  instance_type  = "t2.micro"
  ami_id         = "ami-02d26659fd82cf299"
  volume_type    = "gp3"
  volume_size    = 15
  

}