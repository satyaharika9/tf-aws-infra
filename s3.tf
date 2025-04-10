resource "aws_s3_bucket" "app_bucket" {
  bucket        = "s3-bucket-${uuid()}"
  force_destroy = true
  tags = {
    Name = "S3 bucket"
  }
}

resource "aws_s3_bucket_versioning" "versioning" {
  bucket = aws_s3_bucket.app_bucket.id
  versioning_configuration {
    status = "Enabled"
  }
}

resource "aws_s3_bucket_lifecycle_configuration" "lifecycle" {
  bucket = aws_s3_bucket.app_bucket.id

  rule {
    id = "transition_rule"
    filter {
      prefix = "logs/"
    }
    status = "Enabled"

    transition {
      days          = 30
      storage_class = "STANDARD_IA"
    }
  }
}
# resource "aws_s3_bucket_server_side_encryption_configuration" "s3_key_encryption" {
#   bucket = aws_s3_bucket.app_bucket.id
#   rule {
#     apply_server_side_encryption_by_default {
#       sse_algorithm = "AES256"
#     }
#   }
# }

resource "aws_s3_bucket_server_side_encryption_configuration" "encryption" {
  bucket = aws_s3_bucket.app_bucket.id

  rule {
    apply_server_side_encryption_by_default {
      sse_algorithm     = "aws:kms"
      kms_master_key_id = aws_kms_key.s3_kms_key.arn
    }
  }
  depends_on = [aws_kms_key.s3_kms_key]
}

resource "aws_s3_bucket_public_access_block" "s3_public_access" {
  bucket = aws_s3_bucket.app_bucket.id

  block_public_acls       = true
  block_public_policy     = true
  ignore_public_acls      = true
  restrict_public_buckets = true # Completely disables public access
}

resource "aws_kms_key" "s3_kms_key" {
  description              = "KMS key for S3"
  deletion_window_in_days  = 20
  rotation_period_in_days  = 90
  customer_master_key_spec = "SYMMETRIC_DEFAULT"
  enable_key_rotation      = true
  multi_region             = true

  tags = {
    Name = "S3 KMS Key"
  }

  policy = jsonencode({
    Version = "2012-10-17",
    Id      = "key-s3-scope",
    Statement = [
      # Allow root user full access
      {
        Sid: "AllowRootAccount",
        Effect: "Allow",
        Principal: {
          AWS: "arn:aws:iam::${var.user_account_id}:root"
        },
        Action: "kms:*",
        Resource: "*"
      },

      # Allow developer or IAM user to rotate keys
      {
        Sid: "AllowUserRotationAccess",
        Effect: "Allow",
        Principal: {
          AWS: "arn:aws:iam::${var.user_account_id}:user/${var.iam_user}"
        },
        Action: [
          "kms:GetKeyRotationStatus",
          "kms:DescribeKey",
          "kms:GetKeyPolicy",
          "kms:EnableKeyRotation",
          "kms:DisableKeyRotation",
          "kms:ListKeys",
          "kms:ListAliases",
          "kms:ListResourceTags"
        ],
        Resource: "*"
      },
      {
            "Sid": "AllowEC2RoleToUseKMSForS3",
            "Effect": "Allow",
            "Principal": {
              "AWS": "arn:aws:iam::${var.user_account_id}:role/ec2_s3_access_role"
            },
            "Action": [
              "kms:Encrypt",
              "kms:Decrypt",
              "kms:ReEncrypt*",
              "kms:GenerateDataKey",
              "kms:GenerateDataKeyWithoutPlaintext",
              "kms:DescribeKey",
              "kms:CreateGrant"
            ],
            "Resource": "*"
          },


      # Allow S3 service access
      {
        Sid: "AllowS3Usage",
        Effect: "Allow",
        Principal: {
          Service: "s3.amazonaws.com"
        },
        Action: [
          "kms:Encrypt",
          "kms:Decrypt",
          "kms:ReEncrypt*",
          "kms:GenerateDataKey",
          "kms:DescribeKey"
        ],
        Resource: "*"
      },

      # Allow S3 to create and revoke grants
      {
        Sid: "AllowS3Grants",
        Effect: "Allow",
        Principal: {
          Service: "s3.amazonaws.com"
        },
        Action: [
          "kms:CreateGrant",
          "kms:ListGrants",
          "kms:RevokeGrant"
        ],
        Resource: "*",
        Condition: {
          Bool: {
            "kms:GrantIsForAWSResource": true
          }
        }
      }
    ]
  })
}


