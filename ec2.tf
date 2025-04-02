# resource "aws_instance" "web" {
#   ami                    = var.custom_ami
#   instance_type          = var.instance_type
#   subnet_id              = aws_subnet.public_subnet[0].id
#   vpc_security_group_ids = [aws_security_group.application_security_group.id]
#   iam_instance_profile   = aws_iam_instance_profile.ec2_instance_profile.name

#   user_data = <<-EOF
#     #!/bin/bash
#     echo "Setting up .env file..."

#     # Remove any existing .env file to ensure values are replaced
#     rm -f /opt/webapp/.env

#     # Write environment variables dynamically from Terraform
#     cat <<EOT > /opt/webapp/.env
#     HOST=${aws_db_instance.rds_db_instance.address}
#     DATABASE=${var.db_name}
#     USERNAME=${var.db_username}
#     PASSWORD=${var.db_password}
#     PORT=${aws_db_instance.rds_db_instance.port}
#     APPORT=${var.app_port}
#     AWS_BUCKET_NAME=${aws_s3_bucket.app_bucket.bucket}
#     AWS_REGION=${var.region}

#     EOT

#     # Set correct permissions                                    
#     chown csye6225:csye6225 /opt/webapp/.env
#     chmod 640 /opt/webapp/.env

#     # creating log file to store logs from CloudWatch
#     sudo touch /var/log/webapp.log
#     sudo chown csye6225:csye6225 /var/log/webapp.log
#     sudo chmod 644 /var/log/webapp.log

#     # starting CloudWatch agent
#     sudo /opt/aws/amazon-cloudwatch-agent/bin/amazon-cloudwatch-agent-ctl -a fetch-config -m ec2 -s -c file:/opt/aws/amazon-cloudwatch-agent/etc/amazon-cloudwatch-agent.json

#     # Restart web application to apply the new configuration
#     sleep 60
#     sudo systemctl restart webapp.service

#   EOF
#   root_block_device {
#     volume_size           = 25
#     volume_type           = "gp2"
#     delete_on_termination = true
#   }
#   # doesn't protects from accidental termination
#   disable_api_termination = false

#   tags = {
#     Name = "web-application-instance"
#   }
# }
