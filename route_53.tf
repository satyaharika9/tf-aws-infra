data "aws_route53_zone" "zone_required" {
  name         = var.domain_name
  private_zone = false
}

resource "aws_route53_record" "dev" {
  zone_id = data.aws_route53_zone.zone_required.zone_id
  name    = var.domain_name
  type    = var.record_type

  alias {
    name                   = aws_lb.webapp_alb.dns_name
    zone_id                = aws_lb.webapp_alb.zone_id
    evaluate_target_health = true
  }
}


