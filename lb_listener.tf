resource "aws_lb_listener" "http_listener" {
  count             = var.profile == "dev" ? 1 : 0
  load_balancer_arn = aws_lb.webapp_alb.arn
  port              = var.listener_port
  protocol          = var.listener_protocol
  # certificate_arn   = data.aws_acm_certificate.issued[0].arn

  default_action {
    type             = "forward"
    target_group_arn = aws_lb_target_group.webapp_target_group.arn
  }
}
