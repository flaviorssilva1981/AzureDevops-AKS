module "rg" {
  source   = "./modules/resource-group"
  rg_name  = var.rg_name
  location = var.location
}

module "network" {
  source              = "./modules/network"
  rg_name             = module.rg.rg_name
  location            = var.location
  vnet_name           = var.vnet_name
  address_space       = var.vnet_cidr
  aks_subnet_cidr     = var.aks_subnet_cidr
}

module "aks" {
  source              = "./modules/aks"
  rg_name             = module.rg.rg_name
  location            = var.location
  cluster_name        = var.cluster_name
  dns_prefix          = var.dns_prefix
  vnet_subnet_id      = module.network.aks_subnet_id
  node_count          = var.node_count
  node_vm_size        = var.node_vm_size
  service_cidr        = var.service_cidr
  dns_service_ip      = var.dns_service_ip
}

module "acr" {
  source                        = "./modules/acr"
  rg_name                       = module.rg.rg_name
  location                      = var.location
  acr_name                      = var.acr_name
  sku                           = var.acr_sku
  admin_enabled                 = var.acr_admin_enabled
  public_network_access_enabled = var.acr_public_network_access_enabled
}

# Grant AKS kubelet identity AcrPull on ACR
resource "azurerm_role_assignment" "aks_acr_pull" {
  scope                = module.acr.acr_id
  role_definition_name = "AcrPull"
  principal_id         = module.aks.kubelet_object_id
}