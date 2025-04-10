resource "aws_kms_key" "secrets_kms_key" {
  description             = "KMS key for encrypting secrets"
  deletion_window_in_days = 10
  rotation_period_in_days = 90
  enable_key_rotation     = true
  multi_region            = true
  tags = {
    Name = "Secrets Manager KMS Key"
  }

  policy = jsonencode({
    Version = "2012-10-17",
    Statement = [
      {
        Sid    = "AllowRootAccess",
        Effect = "Allow",
        Principal = {
          AWS = "arn:aws:iam::${var.user_account_id}:root"
        },
        Action   = "kms:*",
        Resource = "*"
      },
      {
        Sid    = "AllowSecretsManagerUse",
        Effect = "Allow",
        Principal = {
          Service = "secretsmanager.amazonaws.com"
        },
        Action = [
          "kms:Encrypt",
          "kms:Decrypt",
          "kms:ReEncrypt*",
          "kms:GenerateDataKey*",
          "kms:DescribeKey"
        ],
        Resource = "*"
      },
      {
        Sid    = "AllowSecretsManagerGrant",
        Effect = "Allow",
        Principal = {
          Service = "secretsmanager.amazonaws.com"
        },
        Action = [
          "kms:CreateGrant",
          "kms:ListGrants",
          "kms:RevokeGrant"
        ],
        Resource = "*",
        Condition = {
          Bool = {
            "kms:GrantIsForAWSResource" : true
          }
        }
      },
      {
        Sid    = "AllowUserAccess",
        Effect = "Allow",
        Principal = {
          AWS = "arn:aws:iam::${var.user_account_id}:user/${var.iam_user}"
        },
        Action = [
          "kms:Encrypt",
          "kms:Decrypt",
          "kms:DescribeKey",
          "kms:GenerateDataKey*",
          "kms:ReEncrypt*",
          "kms:CreateGrant"
        ],
        Resource = "*"
      }
    ]
  })
}
