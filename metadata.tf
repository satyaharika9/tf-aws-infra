data "aws_launch_template" "webapp_template" {
  name = aws_launch_template.webapp_launch_template.name
}


resource "random_id" "metadata_secret_suffix" {
  byte_length = 4
}

resource "aws_secretsmanager_secret" "asg_metadata" {
  name        = "launch-data-${random_id.metadata_secret_suffix.hex}"
  description = "Stores Launch Template metadata for refresh and automation"
  kms_key_id  = aws_kms_key.secrets_kms_key.arn
}

resource "aws_secretsmanager_secret_version" "asg_metadata_version" {
  secret_id = aws_secretsmanager_secret.asg_metadata.id

  secret_string = jsonencode({
    launch_template_id      = aws_launch_template.webapp_launch_template.id
    launch_template_name    = aws_launch_template.webapp_launch_template.name
    launch_template_version = data.aws_launch_template.webapp_template.latest_version
    autoscaling_group_name  = aws_autoscaling_group.webapp_asg.name
  })
  depends_on = [
    aws_launch_template.webapp_launch_template,
    aws_autoscaling_group.webapp_asg
  ]
}

