# 東京
# IAL-EFLOWDB (security group: EFLOW_DB)

# 讀取現有的 Network Interface
data "azurerm_network_interface" "vm_nic" {
  name                = "nic-IAL-EFLOW-00"
  resource_group_name = "Interasia_EC_PROD"
}

# 讀取現有的 NSG（不重建）
data "azurerm_network_security_group" "vm_nsg" {
  name                = "nic-IAL-EFLOW-00-nsg"
  resource_group_name = "Interasia_EC_PROD"
}

resource "azurerm_network_security_rule" "eflowt_ap_rdp" {
  name                        = "EFLOWT-AP-RDP"
  priority                    = 101
  direction                   = "Inbound"
  access                      = "Allow"
  protocol                    = "Tcp"
  source_port_range           = "*"
  destination_port_range      = "3389"
  source_address_prefix       = "192.168.30.34/32"
  destination_address_prefix  = "*"
  resource_group_name         = "Interasia_EC_PROD"
  network_security_group_name = data.azurerm_network_security_group.vm_nsg.name
  description                 = "eflowt AP remote access"
}

resource "azurerm_network_security_rule" "tpe_office_ping" {
  name                        = "TPE-Office-PING"
  priority                    = 102
  direction                   = "Inbound"
  access                      = "Allow"
  protocol                    = "Icmp"
  source_port_range           = "*"
  destination_port_range      = "*"
  source_address_prefix       = "123.51.189.110/32"
  destination_address_prefix  = "*"
  resource_group_name         = "Interasia_EC_PROD"
  network_security_group_name = data.azurerm_network_security_group.vm_nsg.name
  description                 = "TPE Office PING"
}

resource "azurerm_network_security_rule" "tpe_office_rdp" {
  name                        = "TPE-Office-RDP"
  priority                    = 103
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

resource "azurerm_network_security_rule" "imperva_waf" {
  name                        = "Imperva-Cloud-WAF"
  priority                    = 201
  direction                   = "Inbound"
  access                      = "Allow"
  protocol                    = "*"
  source_port_range           = "*"
  destination_port_range      = "*"
  source_address_prefixes     = [
    "199.83.128.0/21",
    "198.143.32.0/19",
    "149.126.72.0/21",
    "103.28.248.0/22",
    "45.64.64.0/22",
    "185.11.124.0/22",
    "192.230.64.0/18",
    "107.154.0.0/16",
    "45.60.0.0/16",
    "45.223.0.0/16",
    "131.125.128.0/17"
  ]
  destination_address_prefix  = "*"
  resource_group_name         = "Interasia_EC_PROD"
  network_security_group_name = data.azurerm_network_security_group.vm_nsg.name
  description                 = "Imperva Cloud WAF"
}

resource "azurerm_network_security_rule" "official_https" {
  name                        = "Official-Website-HTTPS"
  priority                    = 501
  direction                   = "Inbound"
  access                      = "Allow"
  protocol                    = "*"
  source_port_range           = "*"
  destination_port_range      = "*"
  source_address_prefixes     = ["192.168.30.88/32"]
  destination_address_prefix  = "*"
  resource_group_name         = "Interasia_EC_PROD"
  network_security_group_name = data.azurerm_network_security_group.vm_nsg.name
  description                 = "Official website HTTPS (ICMP + 443)"
}

resource "azurerm_network_security_rule" "pkg_office_https" {
  name                        = "PKG-Office-HTTPS"
  priority                    = 502
  direction                   = "Inbound"
  access                      = "Allow"
  protocol                    = "Tcp"
  source_port_range           = "*"
  destination_port_range      = "443"
  source_address_prefix       = "202.186.4.114/32"
  destination_address_prefix  = "*"
  resource_group_name         = "Interasia_EC_PROD"
  network_security_group_name = data.azurerm_network_security_group.vm_nsg.name
  description                 = "PKG Office HTTPS"
}

resource "azurerm_network_security_rule" "tpe_https" {
  name                        = "TPE-Office-HTTPS"
  priority                    = 503
  direction                   = "Inbound"
  access                      = "Allow"
  protocol                    = "Tcp"
  source_port_range           = "*"
  destination_port_range      = "443"
  source_address_prefix       = "123.51.189.110/32"
  destination_address_prefix  = "*"
  resource_group_name         = "Interasia_EC_PROD"
  network_security_group_name = data.azurerm_network_security_group.vm_nsg.name
  description                 = "TPE Office HTTPS"
}
