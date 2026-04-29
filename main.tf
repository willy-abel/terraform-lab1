provider "aws" {
    region = "ca-central-1"
  
}
resource "aws_vpc" "webserver" {
  cidr_block       = "10.10.0.0/16"
  instance_tenancy = "default"

  tags = {
    Name = "web"
  }
}

resource "aws_subnet" "subnet" {
  vpc_id     = aws_vpc.webserver.id
  cidr_block = "10.10.1.0/24"
  availability_zone = "ca-central-1a"

  tags = {
    Name = "subnet"
  }
}

resource "aws_internet_gateway" "web" {
  vpc_id = aws_vpc.webserver.id

  tags = {
    Name = "web server"
  }
}

resource "aws_route" "web" {
  route_table_id            = aws_vpc.webserver.default_route_table_id
  destination_cidr_block    = "0.0.0.0/0"
  gateway_id                = aws_internet_gateway.web.id
}