resource "aws_db_instance" "rds_db_instance" {
  allocated_storage      = var.db_storage_size
  identifier             = "csye6225"
  db_name                = var.db_name
  engine                 = var.db_engine
  engine_version         = var.db_engine_version
  instance_class         = "db.t3.micro"
  username               = var.db_username
  password               = var.db_password
  parameter_group_name   = aws_db_parameter_group.postgres_parameter_group.name
  multi_az               = false
  publicly_accessible    = false 
  db_subnet_group_name   = aws_db_subnet_group.private_subnet_group.name
  skip_final_snapshot    = true
  vpc_security_group_ids = [aws_security_group.db_sg.id]

  storage_encrypted = true

}

resource "aws_db_subnet_group" "private_subnet_group" {
  name       = "rds_private_subnet_group"
  subnet_ids = aws_subnet.private_subnet[*].id

  tags = {
    Name = "RDS subnet group"
  }
}