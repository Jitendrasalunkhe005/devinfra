module "RG" {
    source = "../../Modules/azurerm_resource_group"
    devrg = var.devrg
  }

  module "vnet" {
    depends_on = [ module.RG ]
    source = "../../Modules/azurerm_virtual_network"
    devvnet = var.devvnet
   
     }

     module "subnet" {
      depends_on = [ module.vnet ]
        source = "../../Modules/azurerm_subnet"
        devsubnet = var.devsubnet
       
     }

     module "publicip" {
   depends_on = [ module.subnet ]
       source = "../../Modules/azurerm_public_ip"
       devpublicip = var.devpublicip
     }

     module "VM" {
      depends_on = [ module.subnet,module.publicip ]
            source = "../../Modules/azurerm_virtual_machine"
      frontvm = var.frontvm
       
     }
 
