module "vpc" {
  source = "./modules/vpc"

  vpc-config = {
    cidr_block = "10.0.0.0/16"
    name       = "vpc-main"
  }

  subnet-config = {
    public_subnet = {
      cidr_block = "10.0.1.0/24"
      az         = "us-east-1a"
      public     = true
      name       = "prod-public-subnet"
    }
    public_subnet-1 = {
      cidr_block = "10.0.3.0/24"
      az         = "us-east-1b"
      public     = true
      name       = "nonprod-public-subnet"
    }
    private_subnet = {
      cidr_block = "10.0.2.0/24"
      az         = "us-east-1a"
      name       = "prod-private-subnet"
    }
    private_subnet-1 = {
      cidr_block = "10.0.4.0/24"
      az         = "us-east-1b"
      name       = "nonprod-private-subnet"
    }
  }
}

