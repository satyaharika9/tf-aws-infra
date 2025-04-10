resource "aws_lb" "webapp_alb" {
  name               = "webapp-alb"
  internal           = false
  load_balancer_type = "application"
  security_groups    = [aws_security_group.load_balancer_security.id]
  subnets            = [for subnet in aws_subnet.public_subnet : subnet.id]

  tags = {
    Name = "${var.profile}-webapp-alb"
  }
}
# data "aws_acm_certificate" "issued" {
#   count    = var.profile == "dev" ? 1 : 0
#   domain   = var.domain_name
#   statuses = ["ISSUED"]
# }