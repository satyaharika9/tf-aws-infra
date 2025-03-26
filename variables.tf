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