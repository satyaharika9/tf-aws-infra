resource "aws_autoscaling_group" "webapp_asg" {
  name_prefix         = "${var.profile}-asg-"
  desired_capacity    = var.asg_desired_capacity
  max_size            = var.asg_max_size
  min_size            = var.asg_min_size
  vpc_zone_identifier = [for subnet in aws_subnet.public_subnet : subnet.id]
  target_group_arns   = [aws_lb_target_group.webapp_target_group.arn]

  launch_template {
    id      = aws_launch_template.webapp_launch_template.id
    version = "$Latest"
  }

  tag {
    key                 = "Name"
    value               = "${var.profile}-webapp-auto-scaling"
    propagate_at_launch = true
  }

  health_check_type         = var.asg_health_check_type
  health_check_grace_period = var.asg_health_check_grace_period
  termination_policies      = [var.asg_termination_policy]
  default_cooldown          = var.asg_cool_down


  lifecycle {
    create_before_destroy = true
  }
}
