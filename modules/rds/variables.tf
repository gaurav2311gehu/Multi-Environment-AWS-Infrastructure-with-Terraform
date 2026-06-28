variable "env"              {}
variable "instance_class"   {}
variable "multi_az"         { default = false }
variable "subnet_ids"       { type = list(string) }
variable "vpc_id"           {}
variable "allowed_sg_id"    {}