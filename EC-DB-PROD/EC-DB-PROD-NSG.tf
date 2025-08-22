# 東京
# EC-DB-PROD (security group: EC_CRM_EIP_DB)

# 新加坡
# EC-DR-PROD (新建一組security group: EC_DB_DR)

# 讀取現有的 Network Interface
data "azurerm_network_interface" "vm_nic" {
  name                = "ec-db-prod846"
  resource_group_name = "Interasia_EC_PROD"
}

# 讀取現有的 NSG（不重建）
data "azurerm_network_security_group" "vm_nsg" {
  name                = "EC-DB-PROD-nsg"
  resource_group_name = "Interasia_EC_PROD"
}

resource "azurerm_network_security_rule" "imperva_waf_ec_db_prod" {
  name                        = "Imperva-WAF"
  priority                    = 101
  direction                   = "Inbound"
  access                      = "Allow"
  protocol                    = "Tcp"
  source_port_range           = "*"
  destination_port_range      = "*"
  source_address_prefixes     = [
    "45.223.0.0/16",
    "45.60.0.0/16",
    "107.154.0.0/16",
    "192.230.64.0/18",
    "185.11.124.0/22",
    "45.64.64.0/22",
    "103.28.248.0/22",
    "149.126.72.0/21",
    "198.143.32.0/19",
    "199.83.128.0/21", 
    "131.125.128.0/17"
  ]
  destination_address_prefix  = "*"

  resource_group_name         = "Interasia_EC_PROD"
  network_security_group_name = data.azurerm_network_security_group.vm_nsg.name
  description                 = "Imperva WAF service"
}

resource "azurerm_network_security_rule" "rule_102_0" {
  name                        = "CipherTech-WAF-support-vendor"
  priority                    = 102
  direction                   = "Inbound"
  access                      = "Allow"
  protocol                    = "Tcp"
  source_port_range           = "*"
  destination_port_range      = "0-65535"
  source_address_prefixes     = ["60.248.167.190"]
  destination_address_prefix  = "*"

  resource_group_name         = "Interasia_EC_PROD"
  network_security_group_name = data.azurerm_network_security_group.vm_nsg.name
  description                 = "CipherTech WAF support vendor"
}

resource "azurerm_network_security_rule" "rule_201_1" {
  name                        = "TPE-IT-remote-access-FET"
  priority                    = 201
  direction                   = "Inbound"
  access                      = "Allow"
  protocol                    = "Tcp"
  source_port_range           = "*"
  destination_port_range      = "3389"
  source_address_prefixes     = ["210.59.165.146", "123.51.189.110"]
  destination_address_prefix  = "*"

  resource_group_name         = "Interasia_EC_PROD"
  network_security_group_name = data.azurerm_network_security_group.vm_nsg.name
  description                 = "TPE IT remote access (FET)"
}

resource "azurerm_network_security_rule" "rule_202_2" {
  name                        = "TPE-IT-remote-access-WHL"
  priority                    = 202
  direction                   = "Inbound"
  access                      = "Allow"
  protocol                    = "Tcp"
  source_port_range           = "*"
  destination_port_range      = "3389"
  source_address_prefixes     = ["10.16.21.108"]
  destination_address_prefix  = "*"

  resource_group_name         = "Interasia_EC_PROD"
  network_security_group_name = data.azurerm_network_security_group.vm_nsg.name
  description                 = "TPE IT remote access (WHL)"
}

resource "azurerm_network_security_rule" "rule_203_3" {
  name                        = "FTP-connection-passive-ports"
  priority                    = 203
  direction                   = "Inbound"
  access                      = "Allow"
  protocol                    = "Tcp"
  source_port_range           = "*"
  destination_port_range      = "55000"
  source_address_prefixes     = ["10.1.16.0/20"]
  destination_address_prefix  = "*"

  resource_group_name         = "Interasia_EC_PROD"
  network_security_group_name = data.azurerm_network_security_group.vm_nsg.name
  description                 = "FTP connection passive ports"
}

resource "azurerm_network_security_rule" "rule_204_4" {
  name                        = "Website-FTP-service"
  priority                    = 204
  direction                   = "Inbound"
  access                      = "Allow"
  protocol                    = "Tcp"
  source_port_range           = "*"
  destination_port_range      = "20-21"
  source_address_prefixes     = ["10.1.16.0/20"]
  destination_address_prefix  = "*"

  resource_group_name         = "Interasia_EC_PROD"
  network_security_group_name = data.azurerm_network_security_group.vm_nsg.name
  description                 = "Website FTP service"
}

resource "azurerm_network_security_rule" "rule_206_5" {
  name                        = "N-reporter"
  priority                    = 206
  direction                   = "Inbound"
  access                      = "Allow"
  protocol                    = "Tcp"
  source_port_range           = "*"
  destination_port_range      = "0-65535"
  source_address_prefixes     = ["10.1.29.99/32"]
  destination_address_prefix  = "*"

  resource_group_name         = "Interasia_EC_PROD"
  network_security_group_name = data.azurerm_network_security_group.vm_nsg.name
  description                 = "N-reporter"
}

resource "azurerm_network_security_rule" "rule_103_0" {
  name                        = "IAL-PKG-office-access-SQL"
  priority                    = 103
  direction                   = "Inbound"
  access                      = "Allow"
  protocol                    = "Tcp"
  source_port_range           = "*"
  destination_port_range      = "1433"
  source_address_prefixes     = ["202.186.4.114"]
  destination_address_prefix  = "*"

  resource_group_name         = "Interasia_EC_PROD"
  network_security_group_name = data.azurerm_network_security_group.vm_nsg.name
  description                 = "IAL PKG office access SQL"
}

resource "azurerm_network_security_rule" "rule_104_1" {
  name                        = "IALTPEAI01-SQL"
  priority                    = 104
  direction                   = "Inbound"
  access                      = "Allow"
  protocol                    = "Tcp"
  source_port_range           = "*"
  destination_port_range      = "1433"
  source_address_prefixes     = ["10.16.21.81"]
  destination_address_prefix  = "*"

  resource_group_name         = "Interasia_EC_PROD"
  network_security_group_name = data.azurerm_network_security_group.vm_nsg.name
  description                 = "IALTPEAI01 SQL"
}

resource "azurerm_network_security_rule" "rule_105_2" {
  name                        = "IAL-TPE-office-SQL-server"
  priority                    = 105
  direction                   = "Inbound"
  access                      = "Allow"
  protocol                    = "Tcp"
  source_port_range           = "*"
  destination_port_range      = "1433"
  source_address_prefixes     = ["210.59.165.146", "123.51.189.110"]
  destination_address_prefix  = "*"

  resource_group_name         = "Interasia_EC_PROD"
  network_security_group_name = data.azurerm_network_security_group.vm_nsg.name
  description                 = "IAL TPE office SQL server"
}

resource "azurerm_network_security_rule" "rule_106_3" {
  name                        = "EC_AP_PROD-access-SQL"
  priority                    = 106
  direction                   = "Inbound"
  access                      = "Allow"
  protocol                    = "Tcp"
  source_port_range           = "*"
  destination_port_range      = "1433"
  source_address_prefixes     = ["8.210.231.156", "192.168.30.45"]
  destination_address_prefix  = "*"

  resource_group_name         = "Interasia_EC_PROD"
  network_security_group_name = data.azurerm_network_security_group.vm_nsg.name
  description                 = "EC_AP_PROD access SQL"
}

resource "azurerm_network_security_rule" "rule_107_4" {
  name                        = "New-Official-website-access-SQL"
  priority                    = 107
  direction                   = "Inbound"
  access                      = "Allow"
  protocol                    = "Tcp"
  source_port_range           = "*"
  destination_port_range      = "1433"
  source_address_prefixes     = ["192.168.30.88"]
  destination_address_prefix  = "*"

  resource_group_name         = "Interasia_EC_PROD"
  network_security_group_name = data.azurerm_network_security_group.vm_nsg.name
  description                 = "New Official website access SQL"
}

resource "azurerm_network_security_rule" "rule_500_5" {
  name                        = "Download-HFS-files"
  priority                    = 500
  direction                   = "Inbound"
  access                      = "Allow"
  protocol                    = "Tcp"
  source_port_range           = "*"
  destination_port_range      = "81"
  source_address_prefixes     = ["192.168.30.0/24"]
  destination_address_prefix  = "*"

  resource_group_name         = "Interasia_EC_PROD"
  network_security_group_name = data.azurerm_network_security_group.vm_nsg.name
  description                 = "Download HFS files"
}

resource "azurerm_network_security_rule" "rule_150_6" {
  name                        = "IAL-TPE-office---DB-health-check"
  priority                    = 150
  direction                   = "Inbound"
  access                      = "Allow"
  protocol                    = "Tcp"
  source_port_range           = "*"
  destination_port_range      = "9729"
  source_address_prefixes     = ["123.51.189.110"]
  destination_address_prefix  = "*"

  resource_group_name         = "Interasia_EC_PROD"
  network_security_group_name = data.azurerm_network_security_group.vm_nsg.name
  description                 = "IAL TPE office - DB health check"
}

resource "azurerm_network_security_rule" "tenable_icmp" {
  name                        = "Tenable-ICMP"
  priority                    = 205
  direction                   = "Inbound"
  access                      = "Allow"
  protocol                    = "Icmp"
  source_port_range           = "*"
  destination_port_range      = "1"
  source_address_prefixes     = ["10.16.21.90"]
  destination_address_prefix  = "*"
  resource_group_name         = "Interasia_EC_PROD"
  network_security_group_name = data.azurerm_network_security_group.vm_nsg.name
  description                 = "Tenable"
}

resource "azurerm_network_security_rule" "tenable_tcp_1433" {
  name                        = "Tenable-TCP-1433"
  priority                    = 210
  direction                   = "Inbound"
  access                      = "Allow"
  protocol                    = "Tcp"
  source_port_range           = "*"
  destination_port_range      = "1433"
  source_address_prefixes     = ["10.16.21.90"]
  destination_address_prefix  = "*"
  resource_group_name         = "Interasia_EC_PROD"
  network_security_group_name = data.azurerm_network_security_group.vm_nsg.name
  description                 = "Tenable"
}

resource "azurerm_network_security_rule" "tenable_tcp_443" {
  name                        = "Tenable-TCP-443"
  priority                    = 207
  direction                   = "Inbound"
  access                      = "Allow"
  protocol                    = "Tcp"
  source_port_range           = "*"
  destination_port_range      = "443"
  source_address_prefixes     = ["10.16.21.90"]
  destination_address_prefix  = "*"
  resource_group_name         = "Interasia_EC_PROD"
  network_security_group_name = data.azurerm_network_security_group.vm_nsg.name
  description                 = "Tenable"
}

resource "azurerm_network_security_rule" "tenable_tcp_23" {
  name                        = "Tenable-TCP-23"
  priority                    = 208
  direction                   = "Inbound"
  access                      = "Allow"
  protocol                    = "Tcp"
  source_port_range           = "*"
  destination_port_range      = "23"
  source_address_prefixes     = ["10.16.21.90"]
  destination_address_prefix  = "*"
  resource_group_name         = "Interasia_EC_PROD"
  network_security_group_name = data.azurerm_network_security_group.vm_nsg.name
  description                 = "Tenable"
}

resource "azurerm_network_security_rule" "tenable_tcp_22" {
  name                        = "Tenable-TCP-22"
  priority                    = 209
  direction                   = "Inbound"
  access                      = "Allow"
  protocol                    = "Tcp"
  source_port_range           = "*"
  destination_port_range      = "22"
  source_address_prefixes     = ["10.16.21.90"]
  destination_address_prefix  = "*"
  resource_group_name         = "Interasia_EC_PROD"
  network_security_group_name = data.azurerm_network_security_group.vm_nsg.name
  description                 = "Tenable"
}

resource "azurerm_network_security_rule" "whl_ping" {
  name                        = "WHL-TPE-office-PING"
  priority                    = 900
  direction                   = "Inbound"
  access                      = "Allow"
  protocol                    = "Icmp"
  source_port_range           = "*"
  destination_port_range      = "1"
  source_address_prefixes     = ["10.0.0.0/8"]
  destination_address_prefix  = "*"
  resource_group_name         = "Interasia_EC_PROD"
  network_security_group_name = data.azurerm_network_security_group.vm_nsg.name
  description                 = "WHL TPE office PING"
}

resource "azurerm_network_security_rule" "ial_ping" {
  name                        = "IAL-TPE-office-PING"
  priority                    = 901
  direction                   = "Inbound"
  access                      = "Allow"
  protocol                    = "Icmp"
  source_port_range           = "*"
  destination_port_range      = "1"
  source_address_prefixes     = ["210.59.165.146", "123.51.189.110"]
  destination_address_prefix  = "*"
  resource_group_name         = "Interasia_EC_PROD"
  network_security_group_name = data.azurerm_network_security_group.vm_nsg.name
  description                 = "IAL TPE office PING"
}

resource "azurerm_network_security_rule" "vlan1651_ping" {
  name                        = "WHL-TPE-VLAN-1651-PING"
  priority                    = 902
  direction                   = "Inbound"
  access                      = "Allow"
  protocol                    = "Icmp"
  source_port_range           = "*"
  destination_port_range      = "1"
  source_address_prefixes     = ["10.16.21.0/24"]
  destination_address_prefix  = "*"
  resource_group_name         = "Interasia_EC_PROD"
  network_security_group_name = data.azurerm_network_security_group.vm_nsg.name
  description                 = "WHL TPE VLAN 1651 PING"
}
