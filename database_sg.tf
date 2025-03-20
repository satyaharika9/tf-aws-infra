resource "aws_security_group" "db_sg" {
  name   = "database_security_group"
  vpc_id = aws_vpc.cloud_vpc.id

  ingress {
    from_port       = 5432
    to_port         = 5432
    protocol        = "tcp"
    security_groups = [aws_security_group.application_security_group.id]
  }
  # egress {
  #   from_port       = 5432
  #   to_port         = 5432
  #   protocol        = "tcp"
  #   security_groups = [aws_security_group.application_security_group.id]
  # }
}
