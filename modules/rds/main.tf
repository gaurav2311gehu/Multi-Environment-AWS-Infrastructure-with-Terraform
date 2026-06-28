resource "aws_db_subnet_group" "main" {
  name       = "${var.env}-subnet-group"
  subnet_ids = var.subnet_ids
}

resource "aws_security_group" "rds" {
  name        = "${var.env}-rds-sg"
  description = "RDS security group for ${var.env} environment"
  vpc_id      = var.vpc_id

  ingress {
    from_port   = 3306
    to_port     = 3306
    protocol    = "tcp"
    cidr_blocks = [var.allowed_sg_id]
  }
}


resource "aws_db_instance" "main" {
  identifier             = "${var.env}-mysql"
  allocated_storage      = "20"
  engine                 = "mysql"
  engine_version         = "8.0"
  instance_class         = var.instance_class
  storage_encrypted     = true
  multi_az               = var.multi_az
  skip_final_snapshot    = var.env == "dev" ? true : false
  db_subnet_group_name   = aws_db_subnet_group.main.name
  vpc_security_group_ids = [aws_security_group.rds.id]
 
  tags = { Env = var.env }
}




