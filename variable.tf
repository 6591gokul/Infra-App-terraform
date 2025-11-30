

variable "env" {
    description = "this is an a envoirment name"
    type = string

}

variable "hashi_key" {
    description = "this is an a dynamodb table hashi key name"
    type = string
}
variable "instance_count" {
    description = "this is an a ec2 instance count "
    type = number
}
variable "instance_type" {
    description = "this is an a ec2 instance type "
    type = string
}
variable "ami_id" {
    description = "this is an a ec2 instance ami id "
    type = string
}
variable "volume_type" {
    description = "this is an a ec2 instance volume type"
    type = string
}
variable "volume_size" {
    description = "this is an a ec2 instance volume size "
    type = number
}