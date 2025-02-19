resource "aws_subnet" "public_subnet" {
  count                   = var.subnet_count
  vpc_id                  = aws_vpc.cloud_vpc.id
  cidr_block              = var.public_cidrs[count.index] # Assign CIDR blocks from the variable list
  availability_zone       = data.aws_availability_zones.available.names[count.index % length(data.aws_availability_zones.available.names)]
  # Allow automatic assignment of public IPs to instances in this subnet
  map_public_ip_on_launch = true

  tags = {
    Name = "${var.vpc_name}_public_subnet_${count.index + 1}"
  }
}

resource "aws_subnet" "private_subnet" {
  count             = var.subnet_count
  vpc_id            = aws_vpc.cloud_vpc.id
  cidr_block        = var.private_cidrs[count.index]
  # Spreads private subnets across different Availability Zones.
  availability_zone = data.aws_availability_zones.available.names[count.index % length(data.aws_availability_zones.available.names)]


  tags = {
    Name = "${var.vpc_name}_private_subnet_${count.index + 1}"
  }
}