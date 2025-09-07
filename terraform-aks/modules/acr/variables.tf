variable "rg_name" {
  type = string
}

variable "location" {
  type = string
}

variable "acr_name" {
  description = "Globally unique ACR name (5-50 alphanumeric)"
  type        = string
}

variable "sku" {
  description = "ACR SKU"
  type        = string
  default     = "Basic"
}

variable "admin_enabled" {
  description = "Enable admin user (not recommended for production)"
  type        = bool
  default     = false
}

variable "public_network_access_enabled" {
  description = "Allow public network access"
  type        = bool
  default     = true
}


