module "networking" {
  source = "../modules/networking"

  environment        = "dev"
  tags               = "dev-vpc"
  vpc_name           = "dev-vpc"
  vpc_cidr           = "10.0.0.0/16"
  vpc_cidr_ipv4      = "10.0.0.0/16"
  availability_zones = ["ap-south-2a", "ap-south-2b", "ap-south-2c"]
  subnet_prefix      = "dev-subnet"

  public_subnet = {
    public-1 = { cidr_block = "10.0.0.0/24", az = "ap-south-2a" }
    public-2 = { cidr_block = "10.0.1.0/24", az = "ap-south-2b" }
    public-3 = { cidr_block = "10.0.2.0/24", az = "ap-south-2c" }
  }

  private_subnet = {
    private-1 = { cidr_block = "10.0.10.0/24", az = "ap-south-2a" }
    private-2 = { cidr_block = "10.0.11.0/24", az = "ap-south-2b" }
    private-3 = { cidr_block = "10.0.12.0/24", az = "ap-south-2c" }
  }

  # Required by the module but not used by any of its resources.
  subnet_cidrs     = {}
  internet_gateway = {}

  route_table = {

  }
}
