resource "aws_launch_template" "app" {

  name_prefix = "app"

  image_id = data.aws_ami.amazon_linux.id

  instance_type = "t3.micro"

  iam_instance_profile {
    name = var.instance_profile
  }
}

resource "aws_autoscaling_group" "app" {

  desired_capacity = 2

  min_size = 2

  max_size = 5

  target_group_arns = [
    var.target_group_arn
  ]

  vpc_zone_identifier = var.private_subnets
}