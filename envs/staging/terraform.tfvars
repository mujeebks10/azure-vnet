resource_group_name = "AZURE-RG-STAGING"
location            = "Central US"

vnet_name     = "network"
address_space = ["10.0.0.0/16"]

subnets = {
  public = {
    address_prefix = "10.0.1.0/24"
  }
  private = {
    address_prefix = "10.0.2.0/24"
  }
}

nsgs = {
  public-nsg  = "public-nsg"
  private-nsg = "private-nsg"
}

subnet_nsg_map = {
  public  = "public-nsg"
  private = "private-nsg"
}

nsg_rules = {
  allow-ssh = {
    nsg_name    = "public-nsg"
    priority    = 100
    direction   = "Inbound"
    access      = "Allow"
    protocol    = "Tcp"
    source_port = "*"
    dest_port   = "22"
    source      = "0.0.0.0/0"
    destination = "*"
  }
}

#enable_nat_gateway = false

tags = {
  project = "azure-network"
}