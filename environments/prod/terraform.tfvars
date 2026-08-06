resource_group = {
  rg1 = {
    name     = "raman-resource-group"
    location = "westus"
  }
}

virtual_network = {
  vnet = {
    name                = "dev-vnet"
    resource_group_name = "raman-resource-group"
    location            = "westus"
    address_space       = ["10.143.0.0/16"]
  }
}

subnets = {
  subnet1 = {
    name                 = "frontend-subnet"
    resource_group_name  = "raman-resource-group"
    virtual_network_name = "dev-vnet"
    address_prefixes     = ["10.143.1.0/24"]
  }
  subnet2 = {
    name                 = "backend-subnet"
    resource_group_name  = "raman-resource-group"
    virtual_network_name = "dev-vnet"
    address_prefixes     = ["10.143.2.0/24"]
  }
}

public_ip = {
  pip1 = {
    name                = "dev-pip"
    resource_group_name = "raman-resource-group"
    location            = "westus"
    allocation_method   = "Static"
  }
}

network_interface = {
  vm1 = {
    nic_name             = "frontend-nic"
    resource_group_name  = "raman-resource-group"
    location             = "westus"
    subnet_name          = "frontend-subnet"
    virtual_network_name = "dev-vnet"
    public_ip_name       = "dev-pip"
    ip_config_name       = "internal"
  }
}

virtual_machine = {
  vm1 = {
    name                   = "dev-vm1"
    resource_group_name    = "raman-resource-group"
    location               = "westus"
    size                   = "Standard_B1s"
    admin_username         = "azureuser"
    admin_password         = "P@ssw0rd1234!"
    network_interface_name = "frontend-nic"
    os_disk = {
      caching              = "ReadWrite"
      storage_account_type = "Standard_LRS"
    }
    source_image_reference = {
      publisher = "Canonical"
      offer     = "0001-com-ubuntu-server-jammy"
      sku       = "22_04-lts"
      version   = "latest"
    }
  }
}
