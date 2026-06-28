resource "aws_security_group" "alb_sg" {

  name   = "alb-sg"
  vpc_id = var.vpc_id
}

resource "aws_lb" "alb" {

  name               = "prod-alb"

  internal           = false

  load_balancer_type = "application"

  subnets = var.public_subnets

  security_groups = [
    aws_security_group.alb_sg.id
  ]
}

resource "aws_lb_target_group" "tg" {

  name     = "app-tg"

  port     = 80

  protocol = "HTTP"

  vpc_id = var.vpc_id
}