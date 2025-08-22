# 讀取現有的 Network Interface
data "azurerm_network_interface" "vm_nic" {
  name                = "ECWEB-AP-UAT-nic-c9961793c0df4dbb9c56c3e81ee313d7"
  resource_group_name = "Interasia_EC_PROD"
}

# 讀取現有的 NSG（不重建）
data "azurerm_network_security_group" "vm_nsg" {
  name                = "ECWEB-AP-UAT-NSG"
  resource_group_name = "Interasia_EC_PROD"
}

resource "azurerm_network_security_rule" "ciphertech_waf" {
  name                        = "CipherTech-WAF"
  priority                    = 102
  direction                   = "Inbound"
  access                      = "Allow"
  protocol                    = "Tcp"
  source_port_range           = "*"
  destination_port_range      = "1-65535"
  source_address_prefix       = "60.248.167.190"
  destination_address_prefix  = "*"
  resource_group_name         = "Interasia_EC_PROD"
  network_security_group_name = data.azurerm_network_security_group.vm_nsg.name
  description                 = "CipherTech WAF support vendor"
}

resource "azurerm_network_security_rule" "imperva_waf" {
  name                        = "Imperva-WAF"
  priority                    = 103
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
  description                 = "Imperva WAF service"
}

resource "azurerm_network_security_rule" "chatbot_ap_api_whl" {
  name                        = "ChatBot-AP-API-WHL"
  priority                    = 201
  direction                   = "Inbound"
  access                      = "Allow"
  protocol                    = "Tcp"
  source_port_range           = "*"
  destination_port_range      = "8080"
  source_address_prefix       = "10.16.21.22"
  destination_address_prefix  = "*"
  resource_group_name         = "Interasia_EC_PROD"
  network_security_group_name = data.azurerm_network_security_group.vm_nsg.name
  description                 = "ChatBot AP access API (WHL)"
}

resource "azurerm_network_security_rule" "tpe_api_fet" {
  name                        = "TPE-API-FET"
  priority                    = 202
  direction                   = "Inbound"
  access                      = "Allow"
  protocol                    = "Tcp"
  source_port_range           = "*"
  destination_port_range      = "8080"
  source_address_prefixes     = [
    "210.59.165.146",
    "123.51.189.110"
  ]
  destination_address_prefix  = "*"
  resource_group_name         = "Interasia_EC_PROD"
  network_security_group_name = data.azurerm_network_security_group.vm_nsg.name
  description                 = "TPE IT API (FET)"
}

resource "azurerm_network_security_rule" "ssh_access" {
  name                        = "SSH-Access"
  priority                    = 203
  direction                   = "Inbound"
  access                      = "Allow"
  protocol                    = "Tcp"
  source_port_range           = "*"
  destination_port_range      = "22"
  source_address_prefixes     = [
    "210.59.165.146",
    "122.116.169.222"
  ]
  destination_address_prefix  = "*"
  resource_group_name         = "Interasia_EC_PROD"
  network_security_group_name = data.azurerm_network_security_group.vm_nsg.name
  description                 = "SSH"
}

resource "azurerm_network_security_rule" "ial_tpe_rs_server" {
  name                        = "IAL-TPE-RS-Server"
  priority                    = 204
  direction                   = "Inbound"
  access                      = "Allow"
  protocol                    = "Tcp"
  source_port_range           = "*"
  destination_port_range      = "20-21"
  source_address_prefixes     = [
    "10.16.21.193",
    "10.16.21.192",
    "10.16.21.191",
    "123.51.189.110"
  ]
  destination_address_prefix  = "*"
  resource_group_name         = "Interasia_EC_PROD"
  network_security_group_name = data.azurerm_network_security_group.vm_nsg.name
  description                 = "IAL TPE RS Server / TPE IT SSH (FET)"
}

resource "azurerm_network_security_rule" "ftp_passive_ports" {
  name                        = "FTP-Passive-Ports"
  priority                    = 205
  direction                   = "Inbound"
  access                      = "Allow"
  protocol                    = "Tcp"
  source_port_range           = "*"
  destination_port_range      = "55000-55500"
  source_address_prefixes     = [
    "10.16.21.191",
    "10.16.21.193",
    "10.16.21.192",
    "10.1.16.0/20"
  ]
  destination_address_prefix  = "*"
  resource_group_name         = "Interasia_EC_PROD"
  network_security_group_name = data.azurerm_network_security_group.vm_nsg.name
  description                 = "FTP connection passive ports"
}

resource "azurerm_network_security_rule" "website_ftp_service" {
  name                        = "Website-FTP-Service"
  priority                    = 206
  direction                   = "Inbound"
  access                      = "Allow"
  protocol                    = "Tcp"
  source_port_range           = "*"
  destination_port_range      = "20-21"
  source_address_prefix       = "10.1.16.0/20"
  destination_address_prefix  = "*"
  resource_group_name         = "Interasia_EC_PROD"
  network_security_group_name = data.azurerm_network_security_group.vm_nsg.name
  description                 = "Website FTP service"
}

resource "azurerm_network_security_rule" "ialtpe5_ftp_connection" {
  name                        = "IALTPE5-FTP-Connection"
  priority                    = 207
  direction                   = "Inbound"
  access                      = "Allow"
  protocol                    = "Tcp"
  source_port_range           = "*"
  destination_port_range      = "1024-65535"
  source_address_prefix       = "210.71.241.35"
  destination_address_prefix  = "*"
  resource_group_name         = "Interasia_EC_PROD"
  network_security_group_name = data.azurerm_network_security_group.vm_nsg.name
  description                 = "IALTPE5 FTP connection"
}

resource "azurerm_network_security_rule" "n_reporter" {
  name                        = "N-Reporter"
  priority                    = 208
  direction                   = "Inbound"
  access                      = "Allow"
  protocol                    = "Tcp"
  source_port_range           = "*"
  destination_port_range      = "1-65535"
  source_address_prefix       = "10.1.29.99/32"
  destination_address_prefix  = "*"
  resource_group_name         = "Interasia_EC_PROD"
  network_security_group_name = data.azurerm_network_security_group.vm_nsg.name
  description                 = "N-reporter"
}

resource "azurerm_network_security_rule" "aws_cloud_ap" {
  name                        = "AWS-Cloud-AP"
  priority                    = 501
  direction                   = "Inbound"
  access                      = "Allow"
  protocol                    = "Tcp"
  source_port_range           = "*"
  destination_port_range      = "8080"
  source_address_prefix       = "10.25.30.0/24"
  destination_address_prefix  = "*"
  resource_group_name         = "Interasia_EC_PROD"
  network_security_group_name = data.azurerm_network_security_group.vm_nsg.name
  description                 = "AWS Cloud AP"
}

resource "azurerm_network_security_rule" "tenable_icmp" {
  name                        = "Tenable-ICMP"
  priority                    = 210
  direction                   = "Inbound"
  access                      = "Allow"
  protocol                    = "Icmp"
  source_port_range           = "*"
  destination_port_range      = "*"
  source_address_prefix       = "10.16.21.90"
  destination_address_prefix  = "*"
  resource_group_name         = "Interasia_EC_PROD"
  network_security_group_name = data.azurerm_network_security_group.vm_nsg.name
  description                 = "Tenable"
}

resource "azurerm_network_security_rule" "tpe_ftp" {
  name                        = "TPE-FTP"
  priority                    = 211
  direction                   = "Inbound"
  access                      = "Allow"
  protocol                    = "Tcp"
  source_port_range           = "*"
  destination_port_ranges     = ["1024-65535", "21"]
  source_address_prefix       = "123.51.189.110"
  destination_address_prefix  = "*"
  resource_group_name         = "Interasia_EC_PROD"
  network_security_group_name = data.azurerm_network_security_group.vm_nsg.name
  description                 = "TPE FTP"
}

resource "azurerm_network_security_rule" "whl_ping" {
  name                        = "WHL-TPE-Office-PING"
  priority                    = 190
  direction                   = "Inbound"
  access                      = "Allow"
  protocol                    = "Icmp"
  source_port_range           = "*"
  destination_port_range      = "*"
  source_address_prefix       = "10.1.16.0/20"
  destination_address_prefix  = "*"
  resource_group_name         = "Interasia_EC_PROD"
  network_security_group_name = data.azurerm_network_security_group.vm_nsg.name
  description                 = "WHL TPE office PING"
}

resource "azurerm_network_security_rule" "ial_ping" {
  name                        = "IAL-TPE-Office-PING"
  priority                    = 191
  direction                   = "Inbound"
  access                      = "Allow"
  protocol                    = "Icmp"
  source_port_range           = "*"
  destination_port_range      = "*"
  source_address_prefixes     = [
    "210.59.165.146",
    "123.51.189.110"
  ]
  destination_address_prefix  = "*"
  resource_group_name         = "Interasia_EC_PROD"
  network_security_group_name = data.azurerm_network_security_group.vm_nsg.name
  description                 = "IAL TPE office PING"
}

