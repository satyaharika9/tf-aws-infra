# For DEV environment 
resource "aws_lb_listener" "http_listener_dev" {
  count             = var.profile == "dev" ? 1 : 0
  load_balancer_arn = aws_lb.webapp_alb.arn
  port              = var.listener_port
  protocol          = var.listener_protocol
  certificate_arn   = aws_acm_certificate.dev_cert[0].arn

  default_action {
    type             = "forward"
    target_group_arn = aws_lb_target_group.webapp_target_group.arn
  }

  depends_on = [aws_acm_certificate_validation.dev_cert_validation]
}

# For DEMO environment 
resource "aws_lb_listener" "http_listener_demo" {
  count             = var.profile == "demo" ? 1 : 0
  load_balancer_arn = aws_lb.webapp_alb.arn
  port              = var.listener_port
  protocol          = var.listener_protocol
  certificate_arn   = var.imported_cert_arn

  default_action {
    type             = "forward"
    target_group_arn = aws_lb_target_group.webapp_target_group.arn
  }
}
