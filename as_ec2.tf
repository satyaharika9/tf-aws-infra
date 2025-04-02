resource "aws_launch_template" "webapp_launch_template" {
  name_prefix   = "webapp-template"
  image_id      = var.custom_ami
  instance_type = var.instance_type
  # key_name      = var.ssh_key_name

  vpc_security_group_ids = [
    aws_security_group.application_security_group.id
  ]

  iam_instance_profile {
    name = aws_iam_instance_profile.ec2_instance_profile.name
  }

  user_data = base64encode(templatefile("${path.module}/user_script.sh", {
    HOST            = aws_db_instance.rds_db_instance.address,
    DATABASE        = var.db_name,
    USERNAME        = var.db_username,
    PASSWORD        = var.db_password,
    PORT            = aws_db_instance.rds_db_instance.port,
    APPORT          = var.app_port,
    AWS_BUCKET_NAME = aws_s3_bucket.app_bucket.bucket,
    AWS_REGION      = var.region
  }))

  block_device_mappings {
    device_name = "/dev/xvda"

    ebs {
      volume_size           = 25
      volume_type           = "gp2"
      delete_on_termination = true
    }
  }

  # doesn't protects from accidental termination
  disable_api_termination = false

  tag_specifications {
    resource_type = "instance"
    tags = {
      Name = "${var.profile}-webapp"
    }
  }

  lifecycle {
    create_before_destroy = true
  }
}
