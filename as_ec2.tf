resource "aws_launch_template" "webapp_launch_template" {
  name_prefix   = "webapp-template"
  image_id      = var.custom_ami
  instance_type = var.instance_type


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
    PASSWORD        = random_password.rds_password.result,
    PORT            = aws_db_instance.rds_db_instance.port,
    APPORT          = var.app_port,
    AWS_BUCKET_NAME = aws_s3_bucket.app_bucket.bucket,
    AWS_REGION      = var.region
    SECRET_ID       = aws_secretsmanager_secret.rds_password_secret.name
  }))

  block_device_mappings {
    device_name = "/dev/xvda"

    ebs {
      volume_size           = 25
      volume_type           = "gp2"
      delete_on_termination = true
      kms_key_id            = aws_kms_key.ec2_kms_key.arn
      encrypted             = true

    }
  }
  depends_on = [aws_kms_key.ec2_kms_key]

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

resource "aws_kms_key" "ec2_kms_key" {
  description              = "KMS key for EC2 EBS volume encryption"
  deletion_window_in_days  = 20
  rotation_period_in_days  = 90
  customer_master_key_spec = "SYMMETRIC_DEFAULT"
  enable_key_rotation      = true
  multi_region             = true

  tags = {
    Name = "EC2 KMS Key"
  }

  policy = <<EOF
{
    "Id": "key-for-ebs",
    "Version": "2012-10-17",
    "Statement": [
        {
            "Sid": "Enable IAM User Permissions",
            "Effect": "Allow",
            "Principal": {
                "AWS": "arn:aws:iam::${var.user_account_id}:root"
            },
            "Action": "kms:*",
            "Resource": "*"
        },

        {
            "Sid": "AllowEC2InstanceRole",
            "Effect": "Allow",
            "Principal": {
              "AWS": "arn:aws:iam::${var.user_account_id}:role/ec2_s3_access_role"
            },
            "Action": [
              "kms:Encrypt",
              "kms:Decrypt",
              "kms:ReEncrypt*",
              "kms:GenerateDataKey*",
              "kms:DescribeKey"
            ],
            "Resource": "*"
        },

        {
            "Sid": "Allow access for Key Administrators",
            "Effect": "Allow",
            "Principal": {
               "AWS": "arn:aws:iam::${var.user_account_id}:role/aws-service-role/autoscaling.amazonaws.com/AWSServiceRoleForAutoScaling"
            },
            "Action": [
                "kms:Create*",
                "kms:Describe*",
                "kms:Enable*",
                "kms:List*",
                "kms:Put*",
                "kms:Update*",
                "kms:Revoke*",
                "kms:Disable*",
                "kms:Get*",
                "kms:Delete*",
                "kms:TagResource",
                "kms:UntagResource",
                "kms:ScheduleKeyDeletion",
                "kms:CancelKeyDeletion"
            ],
            "Resource": "*"
        },
        {
            "Sid": "Allow use of the key",
            "Effect": "Allow",
            "Principal": {
                "AWS": "arn:aws:iam::${var.user_account_id}:role/aws-service-role/autoscaling.amazonaws.com/AWSServiceRoleForAutoScaling"
            },
            "Action": [
                "kms:Encrypt",
                "kms:Decrypt",
                "kms:ReEncrypt*",
                "kms:GenerateDataKey*",
                "kms:DescribeKey"
            ],
            "Resource": "*"
        },
        {
            "Sid": "Allow attachment of persistent resources",
            "Effect": "Allow",
            "Principal": {
                "AWS": "arn:aws:iam::${var.user_account_id}:role/aws-service-role/autoscaling.amazonaws.com/AWSServiceRoleForAutoScaling"
            },
            "Action": [
                "kms:CreateGrant",
                "kms:ListGrants",
                "kms:RevokeGrant"
            ],
            "Resource": "*",
            "Condition": {
                "Bool": {
                    "kms:GrantIsForAWSResource": "true"
                }
            }
        }
    ]
}

EOF

}

