variable "rg_name" {}
variable "location" {
  default = "eastus"
}
variable "vnet_name" {}
variable "vnet_cidr" {
  default = "10.0.0.0/16"
}
variable "aks_subnet_cidr" {
  default = "10.0.1.0/24"
}
variable "cluster_name" {}
variable "dns_prefix" {}
#variable "client_id" {}
#variable "client_secret" {}
variable "node_count" {
  default = 2
}
variable "node_vm_size" {
  default = "Standard_DS2_v2"
}

variable "service_cidr" {
  description = "AKS service CIDR (must not overlap VNet/subnets)"
  default     = "10.2.0.0/16"
}

variable "dns_service_ip" {
  description = "AKS DNS service IP (must be inside service_cidr)"
  default     = "10.2.0.10"
}

 

variable "acr_name" {
  description = "Globally unique ACR name (5-50 alphanumeric)"
  type        = string
}

variable "acr_sku" {
  description = "ACR SKU"
  type        = string
  default     = "Basic"
}

variable "acr_admin_enabled" {
  description = "Enable ACR admin user (not recommended for prod)"
  type        = bool
  default     = false
}

variable "acr_public_network_access_enabled" {
  description = "Allow public network access to ACR"
  type        = bool
  default     = true
}