rg_names = {
  rg1 = {
    name     = "rg-prod-001"
    location = "Central India"
  }
  rg2 = {
    name     = "rg-prod-002"
    location = "West US"
  }
}

vnet_names = {
  vnet1 = {
    name                = "vnet-prod-001"
    location            = "Central India"
    resource_group_name = "rg-prod-001"
    address_space       = ["10.20.0.0/16"]
  }
}

subnet_names = {
  web = {
    name                 = "snet-web"
    resource_group_name  = "rg-prod-001"
    virtual_network_name = "vnet-prod-001"
    address_prefixes     = ["10.20.1.0/24"]
  }

  app = {
    name                 = "snet-app"
    resource_group_name  = "rg-prod-001"
    virtual_network_name = "vnet-prod-001"
    address_prefixes     = ["10.20.2.0/24"]
  }

  db = {
    name                 = "snet-db"
    resource_group_name  = "rg-prod-001"
    virtual_network_name = "vnet-prod-001"
    address_prefixes     = ["10.20.3.0/24"]
  }

  management = {
    name                 = "snet-management"
    resource_group_name  = "rg-prod-001"
    virtual_network_name = "vnet-prod-001"
    address_prefixes     = ["10.20.4.0/24"]
  }

  bastion = {
    name                 = "AzureBastionSubnet"
    resource_group_name  = "rg-prod-001"
    virtual_network_name = "vnet-prod-001"
    address_prefixes     = ["10.20.5.0/26"]
  }

  private_endpoint = {
    name                 = "snet-private-endpoint"
    resource_group_name  = "rg-prod-001"
    virtual_network_name = "vnet-prod-001"
    address_prefixes     = ["10.20.6.0/27"]
  }
}

nsgs = {
  web = {
    name                = "nsg-web"
    location            = "Central India"
    resource_group_name = "rg-prod-001"
  }

  app = {
    name                = "nsg-app"
    location            = "Central India"
    resource_group_name = "rg-prod-001"
  }

  db = {
    name                = "nsg-db"
    location            = "Central India"
    resource_group_name = "rg-prod-001"
  }

  management = {
    name                = "nsg-management"
    location            = "Central India"
    resource_group_name = "rg-prod-001"
  }

  private_endpoint = {
    name                = "nsg-private-endpoint"
    location            = "Central India"
    resource_group_name = "rg-prod-001"
  }
  bastion = {
    name                = "nsg-bastion"
    location            = "Central India"
    resource_group_name = "rg-prod-001"
  }

}

nsg_associations = {
  web = {
    subnet_key = "web"
    nsg_key    = "web"
  }

  app = {
    subnet_key = "app"
    nsg_key    = "app"
  }

  db = {
    subnet_key = "db"
    nsg_key    = "db"
  }

  management = {
    subnet_key = "management"
    nsg_key    = "management"
  }

  private_endpoint = {
    subnet_key = "private_endpoint"
    nsg_key    = "private_endpoint"
  }
  bastion = {
    subnet_key = "bastion"
    nsg_key    = "bastion"
  }

}

public_ips = {
  bastion = {
    name                = "pip-bastion-prod-001"
    location            = "Central India"
    resource_group_name = "rg-prod-001"
    allocation_method   = "Static"
    sku                 = "Standard"
  }

  loadbalancer = {
    name                = "pip-lb-prod-001"
    location            = "Central India"
    resource_group_name = "rg-prod-001"
    allocation_method   = "Static"
    sku                 = "Standard"
  }
}

nic_names = {
  web = {
    name                = "nic-web-prod-001"
    location            = "Central India"
    resource_group_name = "rg-prod-001"

    ip_configuration = {
      name                          = "ipconfig-web-prod-001"
      subnet_key                    = "web"
      subnet_name                   = "snet-web"
      virtual_network_name          = "vnet-prod-001"
      private_ip_address_allocation = "Dynamic"
      public_ip_key                 = ""
    }
  }

  app = {
    name                = "nic-app-prod-001"
    location            = "Central India"
    resource_group_name = "rg-prod-001"

    ip_configuration = {
      name                          = "ipconfig-app-prod-001"
      subnet_key                    = "app"
      subnet_name                   = "snet-app"
      virtual_network_name          = "vnet-prod-001"
      private_ip_address_allocation = "Dynamic"
      public_ip_key                 = ""
    }
  }

  db = {
    name                = "nic-db-prod-001"
    location            = "Central India"
    resource_group_name = "rg-prod-001"

    ip_configuration = {
      name                          = "ipconfig-db-prod-001"
      subnet_key                    = "db"
      subnet_name                   = "snet-db"
      virtual_network_name          = "vnet-prod-001"
      private_ip_address_allocation = "Dynamic"
      public_ip_key                 = ""
    }
  }

  management = {
    name                = "nic-management-prod-001"
    location            = "Central India"
    resource_group_name = "rg-prod-001"

    ip_configuration = {
      name                          = "ipconfig-management-prod-001"
      subnet_key                    = "management"
      subnet_name                   = "snet-management"
      virtual_network_name          = "vnet-prod-001"
      private_ip_address_allocation = "Dynamic"
      public_ip_key                 = null
    }
  }
}

vm_names = {
  frontend = {
    name                 = "vm-web-prod-001"
    location             = "Central India"
    resource_group_name  = "rg-prod-001"
    vm_size              = "Standard_B2s"
    nic_name             = "nic-web-prod-001"
    admin_username       = "azureuser"
    admin_ssh_public_key = "ssh-rsa AAAAB3NzaC1yc2EAAAADAQABAAACAQDaznW6VtkIlJsvgyJM90DI/zymDMrJOZe+VoFpO+GGfQzqjqBoT664At6JXK3ezZvIgdwFnsXj37Xr1rw+HnDNHSNjPG8XgjwfyJFyk19mfaGjzQvJgkF3ltx0JR08ji/qBDw7dZFpIW3wrqniReGXLgOQiuUpdz9E8rzvAZROYzFbQHAdmaT1C5kQB3O7yOTvzhbPeKjFeTDGhUMnm0DMIhRLOfqc9z2ZNGh7DOfXPoiinLemv3exCfgYI8oWt7GSGJA4t25TNAhFM2XaOrKNgVQg/aQBT8mMitUz+OkpiXKNnmKJYCnwA8nE2O7xd7ZzhVJN8zeO/d57HP5Rgk3pw8jai80erT9JElMG+0SvusE1kvQ1PAP2khyAaxuy80X0ijoyP3znbLCoTIJJMIBkIlWqRXNPo93YDT7eBlDnTbmzA76946vcDMtG6awsR/8RcatxsV5pGgNEvbK4bWJp2289QtXt6nYshkfSGCmPygKttYHIH1tjIdaswgZ3GFvaSjnEJMltGYO1peaR13HO8ERWM+PVhKFVzG749JUBLYigZ5U434G1fS0uh6NPKN3vtaa4arv0/QIdamT/qVD5i0kera86y+kJiMcu++meR+ep+RXtfstBl6EoH8zksZl7AAhEmCoVdS46bqpkb0Ogpop6lmd8hdhqUlwkqDUfNQ== azure-prodops-vms"
  }

  backend = {
    name                 = "vm-app-prod-001"
    location             = "Central India"
    resource_group_name  = "rg-prod-001"
    vm_size              = "Standard_B2s"
    nic_name             = "nic-app-prod-001"
    admin_username       = "azureuser"
    admin_ssh_public_key = "ssh-rsa AAAAB3NzaC1yc2EAAAADAQABAAACAQDaznW6VtkIlJsvgyJM90DI/zymDMrJOZe+VoFpO+GGfQzqjqBoT664At6JXK3ezZvIgdwFnsXj37Xr1rw+HnDNHSNjPG8XgjwfyJFyk19mfaGjzQvJgkF3ltx0JR08ji/qBDw7dZFpIW3wrqniReGXLgOQiuUpdz9E8rzvAZROYzFbQHAdmaT1C5kQB3O7yOTvzhbPeKjFeTDGhUMnm0DMIhRLOfqc9z2ZNGh7DOfXPoiinLemv3exCfgYI8oWt7GSGJA4t25TNAhFM2XaOrKNgVQg/aQBT8mMitUz+OkpiXKNnmKJYCnwA8nE2O7xd7ZzhVJN8zeO/d57HP5Rgk3pw8jai80erT9JElMG+0SvusE1kvQ1PAP2khyAaxuy80X0ijoyP3znbLCoTIJJMIBkIlWqRXNPo93YDT7eBlDnTbmzA76946vcDMtG6awsR/8RcatxsV5pGgNEvbK4bWJp2289QtXt6nYshkfSGCmPygKttYHIH1tjIdaswgZ3GFvaSjnEJMltGYO1peaR13HO8ERWM+PVhKFVzG749JUBLYigZ5U434G1fS0uh6NPKN3vtaa4arv0/QIdamT/qVD5i0kera86y+kJiMcu++meR+ep+RXtfstBl6EoH8zksZl7AAhEmCoVdS46bqpkb0Ogpop6lmd8hdhqUlwkqDUfNQ== azure-prodops-vms"
  }

  database = {
    name                 = "vm-db-prod-001"
    location             = "Central India"
    resource_group_name  = "rg-prod-001"
    vm_size              = "Standard_B2s"
    nic_name             = "nic-db-prod-001"
    admin_username       = "azureuser"
    admin_ssh_public_key = "ssh-rsa AAAAB3NzaC1yc2EAAAADAQABAAACAQDaznW6VtkIlJsvgyJM90DI/zymDMrJOZe+VoFpO+GGfQzqjqBoT664At6JXK3ezZvIgdwFnsXj37Xr1rw+HnDNHSNjPG8XgjwfyJFyk19mfaGjzQvJgkF3ltx0JR08ji/qBDw7dZFpIW3wrqniReGXLgOQiuUpdz9E8rzvAZROYzFbQHAdmaT1C5kQB3O7yOTvzhbPeKjFeTDGhUMnm0DMIhRLOfqc9z2ZNGh7DOfXPoiinLemv3exCfgYI8oWt7GSGJA4t25TNAhFM2XaOrKNgVQg/aQBT8mMitUz+OkpiXKNnmKJYCnwA8nE2O7xd7ZzhVJN8zeO/d57HP5Rgk3pw8jai80erT9JElMG+0SvusE1kvQ1PAP2khyAaxuy80X0ijoyP3znbLCoTIJJMIBkIlWqRXNPo93YDT7eBlDnTbmzA76946vcDMtG6awsR/8RcatxsV5pGgNEvbK4bWJp2289QtXt6nYshkfSGCmPygKttYHIH1tjIdaswgZ3GFvaSjnEJMltGYO1peaR13HO8ERWM+PVhKFVzG749JUBLYigZ5U434G1fS0uh6NPKN3vtaa4arv0/QIdamT/qVD5i0kera86y+kJiMcu++meR+ep+RXtfstBl6EoH8zksZl7AAhEmCoVdS46bqpkb0Ogpop6lmd8hdhqUlwkqDUfNQ== azure-prodops-vms"
  }
}

load_balancers = {
  lb = {
    name                = "lb-prod-001"
    location            = "Central India"
    resource_group_name = "rg-prod-001"
    sku                 = "Standard"
    public_ip_name      = "pip-lb-prod-001"
    backend_nic_name    = "nic-app-prod-001"
  }
}

nat_gateways = {
  nat = {
    name                    = "nat-prod-001"
    location                = "Central India"
    resource_group_name     = "rg-prod-001"
    sku_name                = "Standard"
    idle_timeout_in_minutes = 10
    public_ip_name          = "pip-nat-prod-001"
  }
}

route_tables = {
  app = {
    name                 = "rt-app-prod-001"
    location             = "Central India"
    resource_group_name  = "rg-prod-001"
    subnet_name          = "snet-app"
    virtual_network_name = "vnet-prod-001"
  }

  db = {
    name                 = "rt-db-prod-001"
    location             = "Central India"
    resource_group_name  = "rg-prod-001"
    subnet_name          = "snet-db"
    virtual_network_name = "vnet-prod-001"
  }
}

key_vaults = {
  kv = {
    name                          = "kv-prod-001"
    location                      = "Central India"
    resource_group_name           = "rg-prod-001"
    tenant_id                     = "e74ea476-8bff-44dd-9650-6af2d78a029a"
    sku_name                      = "standard"
    soft_delete_retention_days    = 7
    purge_protection_enabled      = true
    public_network_access_enabled = false
    ip_rules                      = []
  }
}

storage_accounts = {
  storage = {
    name                       = "stprod001terraform"
    resource_group_name        = "rg-prod-001"
    location                   = "Central India"
    account_tier               = "Standard"
    account_replication_type   = "LRS"
    min_tls_version            = "TLS1_2"
    https_traffic_only_enabled = true
  }
}

managed_disks = {
  app_data = {
    name                 = "disk-app-data-prod-001"
    location             = "Central India"
    resource_group_name  = "rg-prod-001"
    storage_account_type = "Standard_LRS"
    create_option        = "Empty"
    disk_size_gb         = 32
    vm_name              = "frontend"
    lun                  = 10
  }

  db_data = {
    name                 = "disk-db-data-prod-001"
    location             = "Central India"
    resource_group_name  = "rg-prod-001"
    storage_account_type = "Standard_LRS"
    create_option        = "Empty"
    disk_size_gb         = 64
    vm_name              = "database"
    lun                  = 10
  }
}

azure_bastion = {
  name                 = "bastion-prod-001"
  location             = "centralindia"
  resource_group_name  = "rg-prod-001"
  virtual_network_name = "vnet-prod-001"
  public_ip_name       = "pip-bastion-prod-001"
}

private_dns = {
  resource_group_name  = "rg-prod-001"
  virtual_network_name = "vnet-prod-001"
  zone_name            = "privatelink.vaultcore.azure.net"
  link_name            = "link-keyvault-prod-001"
}

private_endpoint = {
  name                            = "pe-kv-prod-001"
  location                        = "Central India"
  resource_group_name             = "rg-prod-001"
  private_service_connection_name = "psc-keyvault-prod-001"
}


