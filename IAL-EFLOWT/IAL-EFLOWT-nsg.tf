# 讀取現有的 Network Interface
data "azurerm_network_interface" "vm_nic" {
  name                = "IAL-EFLOWT-nic-e95bc0887e27487982e8c83d6f229dfb"
  resource_group_name = "Interasia_EC_PROD"
}

# 讀取現有的 NSG（不重建）
data "azurerm_network_security_group" "vm_nsg" {
  name                = "IAL-EFLOWT-NSG"
  resource_group_name = "Interasia_EC_PROD"
}

resource "azurerm_network_security_rule" "tpe_api_sit" {
  name                        = "TPE-Office-API-SIT"
  priority                    = 108
  direction                   = "Inbound"
  access                      = "Allow"
  protocol                    = "Tcp"
  source_port_range           = "*"
  destination_port_range      = "8080"
  source_address_prefixes     = ["210.59.165.148"]
  destination_address_prefix  = "*"
  resource_group_name         = "Interasia_EC_PROD"
  network_security_group_name = data.azurerm_network_security_group.vm_nsg.name
  description                 = "TPE Office API SIT"
}

resource "azurerm_network_security_rule" "alex_remote_access" {
  name                        = "Alex-remote-access"
  priority                    = 109
  direction                   = "Inbound"
  access                      = "Allow"
  protocol                    = "Tcp"
  source_port_range           = "*"
  destination_port_range      = "3389"
  source_address_prefixes     = ["36.225.150.38/32"]
  destination_address_prefix  = "*"
  resource_group_name         = "Interasia_EC_PROD"
  network_security_group_name = data.azurerm_network_security_group.vm_nsg.name
  description                 = "Alex remote access"
}

resource "azurerm_network_security_rule" "whl_access" {
  name                        = "WHL"
  priority                    = 103
  direction                   = "Inbound"
  access                      = "Allow"
  protocol                    = "Tcp"
  source_port_range           = "*"
  destination_port_range      = "443"
  source_address_prefixes     = ["61.66.111.70"]
  destination_address_prefix  = "*"
  resource_group_name         = "Interasia_EC_PROD"
  network_security_group_name = data.azurerm_network_security_group.vm_nsg.name
  description                 = "WHL"
}

resource "azurerm_network_security_rule" "aryan_support" {
  name                        = "CipherTech-Aryan"
  priority                    = 104
  direction                   = "Inbound"
  access                      = "Allow"
  protocol                    = "Tcp"
  source_port_range           = "*"
  destination_port_range      = "1-65535"
  source_address_prefixes     = ["60.248.167.190/32"]
  destination_address_prefix  = "*"
  resource_group_name         = "Interasia_EC_PROD"
  network_security_group_name = data.azurerm_network_security_group.vm_nsg.name
  description                 = "亞利安"
}

resource "azurerm_network_security_rule" "imperva_waf_ip" {
  name                        = "Imperva-WAF-IP"
  priority                    = 105
  direction                   = "Inbound"
  access                      = "Allow"
  protocol                    = "Tcp"
  source_port_range           = "*"
  destination_port_range      = "1-65535"
  source_address_prefixes     = [
    "131.125.128.0/17",
    "45.223.0.0/16",
    "45.60.0.0/16",
    "107.154.0.0/16",
    "192.230.64.0/18",
    "185.11.124.0/22",
    "45.64.64.0/22",
    "103.28.248.0/22",
    "149.126.72.0/21",
    "198.143.32.0/19",
    "199.83.128.0/21"
  ]
  destination_address_prefix  = "*"
  resource_group_name         = "Interasia_EC_PROD"
  network_security_group_name = data.azurerm_network_security_group.vm_nsg.name
  description                 = "Imperva WAF IP"
}

resource "azurerm_network_security_rule" "tpe_office_rdp" {
  name                        = "TPE-Office-RDP"
  priority                    = 106
  direction                   = "Inbound"
  access                      = "Allow"
  protocol                    = "Tcp"
  source_port_range           = "*"
  destination_port_range      = "3389"
  source_address_prefix       = "123.51.189.110/32"
  destination_address_prefix  = "*"
  resource_group_name         = "Interasia_EC_PROD"
  network_security_group_name = data.azurerm_network_security_group.vm_nsg.name
  description                 = "TPE Office remote access"
}

resource "azurerm_network_security_rule" "tpe_office_web" {
  name                        = "TPE-Office-Web-Service"
  priority                    = 501
  direction                   = "Inbound"
  access                      = "Allow"
  protocol                    = "Tcp"
  source_port_range           = "*"
  destination_port_ranges     = ["443", "80"]
  source_address_prefixes     = [
    "210.59.165.148",
    "123.51.189.110/32"
  ]
  destination_address_prefix  = "*"
  resource_group_name         = "Interasia_EC_PROD"
  network_security_group_name = data.azurerm_network_security_group.vm_nsg.name
  description                 = "TPE Office Web Serviced"
}

resource "azurerm_network_security_rule" "alibaba_rdp" {
  name                        = "Alibaba-Official-RDP"
  priority                    = 107
  direction                   = "Inbound"
  access                      = "Allow"
  protocol                    = "Tcp"
  source_port_range           = "*"
  destination_port_range      = "3389"
  source_address_prefix       = "100.104.0.0/16"
  destination_address_prefix  = "*"
  resource_group_name         = "Interasia_EC_PROD"
  network_security_group_name = data.azurerm_network_security_group.vm_nsg.name
  description                 = "Alibaba official remote access"
}

