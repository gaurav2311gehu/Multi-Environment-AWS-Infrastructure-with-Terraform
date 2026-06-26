resource "aws_instance" "myvm" {
  ami               = var.ami_id
  instance_type     = var.instance_type
  security_groups   = [var.security_group_id] 
  subnet_id         = var.subnet_id
  associate_public_ip_address = true
  tags = {
    Name = "MyVM"
  }

}   

