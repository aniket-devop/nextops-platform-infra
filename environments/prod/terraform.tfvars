rgs = {
  rg1 = {
    name     = "rg-nextops-prod"
    location = "centralindia"
    tags = {
      environment = "prod"
      project     = "nextops"
      managed_by  = "terraform"
    }
  }
}

vnets = {
  vnet1 = {
    name                = "vnet-nextops-prod"
    location            = "centralindia"
    resource_group_name = "rg-nextops-prod"
    address_space       = ["10.2.0.0/16"]
    tags = {
      environment = "prod"
      project     = "nextops"
      managed_by  = "terraform"
    }
  }
}

subnets = {
  subnet1 = {
    name                 = "frontend-subnet"
    resource_group_name  = "rg-nextops-prod"
    virtual_network_name = "vnet-nextops-prod"
    address_prefixes     = ["10.2.1.0/24"]
  }
}

nsgs = {
  nsg1 = {
    name                = "nsg-nextops-prod"
    location            = "centralindia"
    resource_group_name = "rg-nextops-prod"
    subnet_key          = "subnet1"
    rules = {
      allow-http = { priority = 100, port = "80", source = "*" }
      allow-ssh  = { priority = 110, port = "22", source = "49.43.92.26/32" }
    }
  }
}

public_ips = {
  pip1 = {
    name                = "pip-nextops-prod-vm"
    location            = "centralindia"
    resource_group_name = "rg-nextops-prod"
  }
}

nics = {
  nic1 = {
    name                = "nic-nextops-prod-vm"
    location            = "centralindia"
    resource_group_name = "rg-nextops-prod"
    subnet_key          = "subnet1"
    public_ip_key       = "pip1"
  }
}

ssh_public_key = "ssh-rsa AAAAB3NzaC1yc2EAAAADAQABAAACAQCrn8b3kxqwm0YrmIPEX49qyPlqhLYndV9ucIGJ3pUp7ASjpcyW9BdJUc3SPr7w4MgB4A3S7LJ5c9nfNQDS5GJeNnbDLVFaQd95rloHg+n67k3Bb3ngT7mIS3hhDLmSGgDVoQ+uqzdh7n5/kC0nSlhuTUr/kxRAYud/FEg26uX+BYEEmJJodu+H0ryykgELvFdUVt9RyAiL4PVQSBaEGys92RFcuUD2yZmMOMFt8a+Dm3WoJEzGQTlPdkTlnL9cHXi5GzmzNZqPC3FpHe+/r9HM/CDhaV8qeSfKbnoDEkugXmbq+nRAgjYUzOcwLV0xmvSkHkQ5KMF3Z42jb36qgetdzR+DivpM2Rr6T43gErbaC3EHO1tg+CCH64X6JSSsDigRkigfgVcf5lO/oY1xbovAyMyHT1H3i9hEZh/NrSbDzpOmU7VsIYM/uqP4HY60bKLw+Cs70mxoGEbzEFh7mDbqK2DErDAs/9O8jk9xCtQFPM7EqEDvM3hy/UOsPDbFxMQxFaXRoFBTGX5gAfevDQWo3iG2aPCz4Ii5LrXj+yms76FVqbzGC5qGi1VelWE4480/IiRHMIBY3Z1upJgQKxkK+TQnonDvSnkRHXD252rVOR4Dkk87oP9JlfE5voeZCggWmzQ+t2EQOBZh7PDDVsFip1SzVU/6XCipRf4Kzx4MzQ== aniket kumar@LAPTOP-4B9OH5AG"

vms = {
  vm1 = {
    name                = "nextops-prod-vm"
    location            = "centralindia"
    resource_group_name = "rg-nextops-prod"
    size                = "Standard_B2ats_v2"
    admin_username      = "azureuser"
    nic_key             = "nic1"
  }
}
