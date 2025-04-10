#!/bin/bash
echo "Setting up .env file..."

# Remove any existing .env file
rm -f /opt/webapp/.env

SECRET_STRING=$(aws secretsmanager get-secret-value \
  --region "${AWS_REGION}" \
  --secret-id "${SECRET_ID}" \
  --query SecretString \
  --output text)


# Parse values
USERNAME=$(echo $SECRET_STRING | jq -r '.username')
PASSWORD=$(echo $SECRET_STRING | jq -r '.password')


# Write environment variables to .env file
cat <<EOT > /opt/webapp/.env
HOST=${HOST}
DATABASE=${DATABASE}
USERNAME=${USERNAME}
PASSWORD=${PASSWORD}
PORT=${PORT}
APPORT=${APPORT}
AWS_BUCKET_NAME=${AWS_BUCKET_NAME}
AWS_REGION=${AWS_REGION}
EOT

# Set correct permissions                                    
chown csye6225:csye6225 /opt/webapp/.env
chmod 640 /opt/webapp/.env

# Create log file for CloudWatch logs
touch /var/log/webapp.log
chown csye6225:csye6225 /var/log/webapp.log
chmod 644 /var/log/webapp.log

# Start CloudWatch agent
/opt/aws/amazon-cloudwatch-agent/bin/amazon-cloudwatch-agent-ctl -a fetch-config -m ec2 -s -c file:/opt/aws/amazon-cloudwatch-agent/etc/amazon-cloudwatch-agent.json

# Give app time to boot, then restart service
sleep 60
systemctl restart webapp.service
