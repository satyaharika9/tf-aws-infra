resource "aws_db_parameter_group" "postgres_parameter_group" {
  name   = "postgres-pg"
  family = "postgres17"

  parameter {
    name  = "log_statement"
    value = "all"
  }
}