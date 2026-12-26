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

}

resource "aws_security_group" "database_sg" {
  name        = "database-sg"
  description = "Security group for the database"
  vpc_id      = module.networking.vpc_id

  ingress {
    from_port   = 5432
    to_port     = 5432
    protocol    = "tcp"
    cidr_blocks = [module.networking.vpc_cidr]
  }
}

module "database" {
  source = "../modules/database"

  database_name               = "devdb"
  database_username           = "dbadmin"
  database_engine             = "postgres"
  database_instance_class     = "db.t3.micro"
  database_allocated_storage  = 20
  database_iam_authentication = true

  private_subnet_ids = module.networking.private_subnet_ids
  security_group_ids = [aws_security_group.database_sg.id]
}
