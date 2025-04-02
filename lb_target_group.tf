resource "aws_lb_target_group" "webapp_target_group" {
  name     = "${var.profile}-webapp-tg"
  port     = var.app_port
  protocol = var.lb_target_protocol
  vpc_id   = aws_vpc.cloud_vpc.id

  health_check {
    path                = var.health_check_path
    interval            = var.health_check_interval
    timeout             = var.health_check_timeout
    healthy_threshold   = var.health_check_healthy_threshold
    unhealthy_threshold = var.health_check_unhealthy_threshold
    matcher             = var.health_check_matcher
  }

  tags = {
    Name = "${var.profile}-webapp-tg"
  }
}
