variable "vpc_cidr" {
  description = "CIDR block for the VPC"
  type        = string
}

variable "vpc_name" {
  description = "Name of the VPC"
  type        = string
}

variable "region" {
  description = "region to deploy the resources in"
  type        = string
}

data "aws_availability_zones" "available" {
  state = "available"
}

variable "public_cidrs" {
  description = "values of public cidrs"
  type        = list(string)
}

variable "subnet_count" {
  description = "number of public subnets to be created"
  type        = number
}

variable "private_cidrs" {
  description = "values of private cidrs"
  type        = list(string)
}

variable "public_route_cidr" {
  description = "CIDR block for public route"
  type        = string
}

variable "profile" {
  description = "Profile either dev or demo"
  type        = string
}

variable "custom_ami" {
  description = "Custom AMI ID from Packer"
  type        = string
}

variable "instance_type" {
  description = "EC2 instance type"
  type        = string
  default     = "t2.micro"
}

variable "app_port" {
  description = "Port the web application runs on"
  type        = number
  default     = 3000
}
variable "db_storage_size" {
  description = "Db storage size"
  type        = number
  default     = 20
}

variable "db_engine" {
  description = "DB engine for RDS"
  type        = string
  default     = "postgres"
}


variable "db_engine_version" {
  description = "DB engine version for RDS"
  type        = string
  default     = "17"
}

variable "db_password" {
  type        = string
  description = "database password"
  default     = ""
}

variable "db_name" {
  type        = string
  description = "database name"
  default     = "dbname"
}

variable "db_username" {
  type        = string
  description = "database user name"
  default     = "postgres"
}

variable "bucket_name" {
  type    = string
  default = "abc"
}

# variable "aws_key" {
#   type = string
# }

# variable "secret_key" {
#   type = string
# }

variable "asg_desired_capacity" {
  description = "Desired number of EC2 instances in the Auto Scaling Group"
  type        = number
  default     = 1
}

variable "asg_max_size" {
  description = "Maximum number of EC2 instances"
  type        = number
  default     = 5
}

variable "asg_min_size" {
  description = "Minimum number of EC2 instances"
  type        = number
  default     = 3
}

variable "asg_health_check_type" {
  description = "Health check type for ASG (EC2 or ELB)"
  type        = string
  default     = "EC2"
}

variable "asg_health_check_grace_period" {
  description = "Time for grace period before health checks"
  type        = number
  default     = 60
}

variable "asg_termination_policy" {
  description = "Termination policy for ASG (e.g., OldestInstance)"
  type        = string
  default     = "OldestInstance"
}

# variable "ssh_key_name" {
#   type        = string
#   description = "ssh key name"
#   default     = "xxx"

# }

variable "asg_cool_down" {
  type        = number
  description = "cool down value"
  default     = 60
}

variable "lb_target_protocol" {
  type    = string
  default = "HTTP"
}

variable "health_check_path" {
  type    = string
  default = "/"
}

variable "health_check_interval" {
  type    = number
  default = 30
}

variable "health_check_timeout" {
  type    = number
  default = 5
}

variable "health_check_healthy_threshold" {
  type    = number
  default = 2
}

variable "health_check_unhealthy_threshold" {
  type    = number
  default = 2
}

variable "health_check_matcher" {
  type    = string
  default = "200"
}

variable "listener_port" {
  type    = number
  default = 443
}

variable "listener_protocol" {
  type    = string
  default = "HTTPS"
}

variable "domain_name" {
  type    = string
  default = "dev.harikapanangipalli.me"
}

variable "record_type" {
  type    = string
  default = "A"

}

variable "cpu_high_threshold" {
  type        = number
  default     = 8
  description = "CPU threshold (%) to trigger scale up"
}

variable "cpu_high_evaluation_periods" {
  type        = number
  default     = 1
  description = "Number of periods to evaluate before scaling up"
}

variable "cpu_high_period" {
  type        = number
  default     = 60
  description = "The period in seconds over which CPU is evaluated for high alarm"
}

variable "cpu_low_threshold" {
  type        = number
  default     = 6
  description = "CPU threshold (%) to trigger scale down"
}

variable "cpu_low_evaluation_periods" {
  type        = number
  default     = 1
  description = "Number of periods to evaluate before scaling down"
}

variable "cpu_low_period" {
  type        = number
  default     = 60
  description = "The period in seconds over which CPU is evaluated for low alarm"
}

variable "user_account_id" {
  type        = string
  description = "account id of using account (currently set to dev)"
  default     = "577638367891"
}

variable "iam_user" {
  type        = string
  description = "iam user"

}

variable "imported_cert_arn" {
  type        = string
  description = "arn for the SSL certificate"
  default     = "arn:aws:acm:us-east-1:340752808564:certificate/e4f65c71-e91c-4759-8fee-1b1189c3de50"
}