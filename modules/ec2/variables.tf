variable "ami_id" {
  description = "The AMI ID to use for the EC2 instance"
  type        = string
  default     = "ami-0aba19e56f3eaec05" # Example AMI ID, replace with a valid one for your region
}

variable "instance_type" {
  description = "The type of instance to use"
  type        = string
  default     = "t3.micro"
}

variable "security_group_id" {
  description = "The ID of the security group to associate with the instance"
  type        = string 
}

variable "subnet_id" {
  description = "The ID of the subnet to launch the instance in"
  type        = string
}
