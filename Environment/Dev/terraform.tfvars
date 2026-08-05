devrg = {
    rg1= {
        name = "devrg"
        location = "centralus"
    }

    rg1= {
        name = "devrg"
        location = "centralus"
    }
     rg2= {
        name = "devrg"
        location = "centralus"
    }

}

devvnet = {
    vnet1 ={
        name = "devvnet"
        location = "centralus"
        resource_group_name = "devrg"
        address_space = ["10.0.0.0/16"]

    }
}

devsubnet = {
  snet1 = {
    name                 = "devfrontendsubnet"
    resource_group_name  = "devrg"
    virtual_network_name = "devvnet"
    address_prefixes     = ["10.0.1.0/24"]
  }
  snet2 ={
    name                 = "devbackendsubnet"
    resource_group_name  = "devrg"
    virtual_network_name = "devvnet"
    address_prefixes     = ["10.0.2.0/24"]

  }
}

devpublicip ={
    pip1 = {
          name = "devfrondendpublicip"
          resource_group_name = "devrg"
         location            = "centralus"
         allocation_method   = "Static"


    }
    pip2 = {
        name = "devbackendpublicip"
          resource_group_name = "devrg"
         location            = "centralus"
         allocation_method   = "Static"
    }
}

frontvm = {

    vm1 = {
  nic_name        = "frontip"
  location        = "centralindia"
  rg_name         = "devrg"
  nic_subnet_name = "devfrontendsubnet"
  nic_vnet_name   = "devvnet"
  nic_pip_name    = "devfrondendpublicip"
  vm_name         = "frontvm"
  vm_size         = "Standard_B1s"
  admin_username  = "devopsadmin"
  admin_password  = "Dev0ps@123"
  image_publisher = "Canonical"
  image_offer     = "0001-com-ubuntu-server-jammy"
  image_sku       = "22_04-lts"
  image_version   = "latest"
}
}