# 東京
# IAL-EFLOWDB (security group: EFLOW_DB)

# 讀取現有的 Network Interface
data "azurerm_network_interface" "vm_nic" {
  name                = "nic-EC-AP-PROD-00"
  resource_group_name = "Interasia_EC_PROD"
}

# 讀取現有的 NSG（不重建）
data "azurerm_network_security_group" "vm_nsg" {
  name                = "nic-EC-AP-PROD-00-nsg"
  resource_group_name = "Interasia_EC_PROD"
}

resource "azurerm_network_security_rule" "tenable_icmp" {
  name                        = "Tenable-ICMP"
  priority                    = 102
  direction                   = "Inbound"
  access                      = "Allow"
  protocol                    = "Icmp"
  source_port_range           = "*"
  destination_port_range      = "*"
  source_address_prefix       = "10.16.21.90"
  destination_address_prefix  = "*"
  resource_group_name         = "Interasia_EC_PROD"
  network_security_group_name = data.azurerm_network_security_group.vm_nsg.name
  description                 = "Tenable service"
}

resource "azurerm_network_security_rule" "tenable_sql" {
  name                        = "Tenable-SQL"
  priority                    = 103
  direction                   = "Inbound"
  access                      = "Allow"
  protocol                    = "Tcp"
  source_port_range           = "*"
  destination_port_range      = "1433"
  source_address_prefix       = "10.16.21.90"
  destination_address_prefix  = "*"
  resource_group_name         = "Interasia_EC_PROD"
  network_security_group_name = data.azurerm_network_security_group.vm_nsg.name
  description                 = "Tenable service"
}

resource "azurerm_network_security_rule" "tenable_https" {
  name                        = "Tenable-HTTPS"
  priority                    = 104
  direction                   = "Inbound"
  access                      = "Allow"
  protocol                    = "Tcp"
  source_port_range           = "*"
  destination_port_range      = "443"
  source_address_prefix       = "10.16.21.90"
  destination_address_prefix  = "*"
  resource_group_name         = "Interasia_EC_PROD"
  network_security_group_name = data.azurerm_network_security_group.vm_nsg.name
  description                 = "Tenable service"
}

resource "azurerm_network_security_rule" "tenable_ssh" {
  name                        = "Tenable-SSH"
  priority                    = 105
  direction                   = "Inbound"
  access                      = "Allow"
  protocol                    = "Tcp"
  source_port_range           = "*"
  destination_port_range      = "22"
  source_address_prefix       = "10.16.21.90"
  destination_address_prefix  = "*"
  resource_group_name         = "Interasia_EC_PROD"
  network_security_group_name = data.azurerm_network_security_group.vm_nsg.name
  description                 = "Tenable service"
}

resource "azurerm_network_security_rule" "imperva_waf_service" {
  name                        = "Imperva-WAF-Service"
  priority                    = 106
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
  description                 = "Imperva WAF service"
}

resource "azurerm_network_security_rule" "ga_ftp_high_port" {
  name                        = "GA-FTP-High-Port"
  priority                    = 107
  direction                   = "Inbound"
  access                      = "Allow"
  protocol                    = "Tcp"
  source_port_range           = "*"
  destination_port_range      = "1024-65535"
  source_address_prefix       = "10.25.30.56"
  destination_address_prefix  = "*"
  resource_group_name         = "Interasia_EC_PROD"
  network_security_group_name = data.azurerm_network_security_group.vm_nsg.name
  description                 = "Interasia GA FTP High Port"
}

resource "azurerm_network_security_rule" "ialcld5_ftp_testing" {
  name                        = "IALCLD5-FTP-Testing"
  priority                    = 108
  direction                   = "Inbound"
  access                      = "Allow"
  protocol                    = "Tcp"
  source_port_range           = "*"
  destination_port_range      = "1-65535"
  source_address_prefix       = "10.25.39.0/24"
  destination_address_prefix  = "*"
  resource_group_name         = "Interasia_EC_PROD"
  network_security_group_name = data.azurerm_network_security_group.vm_nsg.name
  description                 = "ialcld5 FTP testing"
}

resource "azurerm_network_security_rule" "ciphertech_waf_vendor" {
  name                        = "CipherTech-WAF-Vendor"
  priority                    = 109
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

resource "azurerm_network_security_rule" "tpe_it_remote_fet" {
  name                        = "TPE-IT-Remote-FET"
  priority                    = 201
  direction                   = "Inbound"
  access                      = "Allow"
  protocol                    = "Tcp"
  source_port_range           = "*"
  destination_port_range      = "3389"
  source_address_prefix       = "210.59.165.146"
  destination_address_prefix  = "*"
  resource_group_name         = "Interasia_EC_PROD"
  network_security_group_name = data.azurerm_network_security_group.vm_nsg.name
  description                 = "TPE IT remote access (FET)"
}

resource "azurerm_network_security_rule" "ftp_passive_ports_202" {
  name                        = "FTP-Passive-Ports-202"
  priority                    = 202
  direction                   = "Inbound"
  access                      = "Allow"
  protocol                    = "Tcp"
  source_port_range           = "*"
  destination_port_range      = "55000-55500"
  source_address_prefixes     = [
    "10.16.21.193",
    "10.16.21.192"
  ]
  destination_address_prefix  = "*"
  resource_group_name         = "Interasia_EC_PROD"
  network_security_group_name = data.azurerm_network_security_group.vm_nsg.name
  description                 = "FTP connection passive ports"
}

resource "azurerm_network_security_rule" "ial_rs_server_203" {
  name                        = "IAL-RS-Server-203"
  priority                    = 203
  direction                   = "Inbound"
  access                      = "Allow"
  protocol                    = "Tcp"
  source_port_range           = "*"
  destination_port_range      = "20-21"
  source_address_prefixes     = [
    "10.16.21.193",
    "10.16.21.192",
    "10.16.21.191"
  ]
  destination_address_prefix  = "*"
  resource_group_name         = "Interasia_EC_PROD"
  network_security_group_name = data.azurerm_network_security_group.vm_nsg.name
  description                 = "IAL TPE RS Server"
}

resource "azurerm_network_security_rule" "ftp_passive_ports_204" {
  name                        = "FTP-Passive-Ports-204"
  priority                    = 204
  direction                   = "Inbound"
  access                      = "Allow"
  protocol                    = "Tcp"
  source_port_range           = "*"
  destination_port_range      = "55000-55500"
  source_address_prefixes     = [
    "10.16.21.191",
    "10.8.112.171/32",
    "10.11.224.5/32", 
    "10.1.16.0/20"
  ]
  destination_address_prefix  = "*"
  resource_group_name         = "Interasia_EC_PROD"
  network_security_group_name = data.azurerm_network_security_group.vm_nsg.name
  description                 = "FTP connection passive ports"
}

resource "azurerm_network_security_rule" "website_ftp_service_205" {
  name                        = "Website-FTP-Service-205"
  priority                    = 205
  direction                   = "Inbound"
  access                      = "Allow"
  protocol                    = "Tcp"
  source_port_range           = "*"
  destination_port_range      = "20-21"
  source_address_prefixes     = [
    "10.8.112.171/32",
    "10.11.224.5/32",
    "10.1.16.0/20"
  ]
  destination_address_prefix  = "*"
  resource_group_name         = "Interasia_EC_PROD"
  network_security_group_name = data.azurerm_network_security_group.vm_nsg.name
  description                 = "Website FTP service"
}

resource "azurerm_network_security_rule" "remote_access_whl_206" {
  name                        = "Remote-Access-WHL-206"
  priority                    = 206
  direction                   = "Inbound"
  access                      = "Allow"
  protocol                    = "Tcp"
  source_port_range           = "*"
  destination_port_range      = "3389"
  source_address_prefix       = "10.16.21.108"
  destination_address_prefix  = "*"
  resource_group_name         = "Interasia_EC_PROD"
  network_security_group_name = data.azurerm_network_security_group.vm_nsg.name
  description                 = "TPE IT remote access (WHL)"
}

resource "azurerm_network_security_rule" "n_reporter_207" {
  name                        = "N-Reporter-207"
  priority                    = 207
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

resource "azurerm_network_security_rule" "remote_access_fet_208" {
  name                        = "Remote-Access-FET-208"
  priority                    = 208
  direction                   = "Inbound"
  access                      = "Allow"
  protocol                    = "Tcp"
  source_port_range           = "*"
  destination_port_range      = "3389"
  source_address_prefix       = "123.51.189.110"
  destination_address_prefix  = "*"
  resource_group_name         = "Interasia_EC_PROD"
  network_security_group_name = data.azurerm_network_security_group.vm_nsg.name
  description                 = "TPE IT remote access (FET)"
}

resource "azurerm_network_security_rule" "tpe_office_monitor_501" {
  name                        = "TPE-Office-Monitor-501"
  priority                    = 501
  direction                   = "Inbound"
  access                      = "Allow"
  protocol                    = "Tcp"
  source_port_range           = "*"
  destination_port_range      = "80"
  source_address_prefix       = "123.51.189.110"
  destination_address_prefix  = "*"
  resource_group_name         = "Interasia_EC_PROD"
  network_security_group_name = data.azurerm_network_security_group.vm_nsg.name
  description                 = "TPE office monitor"
}

resource "azurerm_network_security_rule" "tpe_office_monitor_502" {
  name                        = "TPE-Office-Monitor-502"
  priority                    = 502
  direction                   = "Inbound"
  access                      = "Allow"
  protocol                    = "Tcp"
  source_port_range           = "*"
  destination_port_range      = "443"
  source_address_prefix       = "123.51.189.110"
  destination_address_prefix  = "*"
  resource_group_name         = "Interasia_EC_PROD"
  network_security_group_name = data.azurerm_network_security_group.vm_nsg.name
  description                 = "TPE office monitor"
}

resource "azurerm_network_security_rule" "hfs_download_503" {
  name                        = "HFS-Download-503"
  priority                    = 503
  direction                   = "Inbound"
  access                      = "Allow"
  protocol                    = "Tcp"
  source_port_range           = "*"
  destination_port_range      = "81"
  source_address_prefix       = "192.168.30.0/24"
  destination_address_prefix  = "*"
  resource_group_name         = "Interasia_EC_PROD"
  network_security_group_name = data.azurerm_network_security_group.vm_nsg.name
  description                 = "Download HFS files"
}

resource "azurerm_network_security_rule" "official_api_110" {
  name                        = "Official-API-110"
  priority                    = 110
  direction                   = "Inbound"
  access                      = "Allow"
  protocol                    = "Tcp"
  source_port_range           = "*"
  destination_port_range      = "443"
  source_address_prefix       = "192.168.30.88"
  destination_address_prefix  = "*"
  resource_group_name         = "Interasia_EC_PROD"
  network_security_group_name = data.azurerm_network_security_group.vm_nsg.name
  description                 = "New Official website access API"
}

resource "azurerm_network_security_rule" "official_sql_111" {
  name                        = "Official-SQL-111"
  priority                    = 111
  direction                   = "Inbound"
  access                      = "Allow"
  protocol                    = "Tcp"
  source_port_range           = "*"
  destination_port_range      = "1433"
  source_address_prefix       = "192.168.30.88"
  destination_address_prefix  = "*"
  resource_group_name         = "Interasia_EC_PROD"
  network_security_group_name = data.azurerm_network_security_group.vm_nsg.name
  description                 = "New Official website access SQL"
}

resource "azurerm_network_security_rule" "official_sql_112" {
  name                        = "Official-SQL-112"
  priority                    = 112
  direction                   = "Inbound"
  access                      = "Allow"
  protocol                    = "Tcp"
  source_port_range           = "*"
  destination_port_range      = "1433"
  source_address_prefix       = "192.168.30.42"
  destination_address_prefix  = "*"
  resource_group_name         = "Interasia_EC_PROD"
  network_security_group_name = data.azurerm_network_security_group.vm_nsg.name
  description                 = "Official website access SQL"
}

resource "azurerm_network_security_rule" "ial_tpe_sql_113" {
  name                        = "IAL-TPE-SQL-113"
  priority                    = 113
  direction                   = "Inbound"
  access                      = "Allow"
  protocol                    = "Tcp"
  source_port_range           = "*"
  destination_port_range      = "1433"
  source_address_prefix       = "123.51.189.110"
  destination_address_prefix  = "*"
  resource_group_name         = "Interasia_EC_PROD"
  network_security_group_name = data.azurerm_network_security_group.vm_nsg.name
  description                 = "IAL TPE office SQL server"
}

resource "azurerm_network_security_rule" "ial_tpe_sql_114" {
  name                        = "IAL-TPE-SQL-114"
  priority                    = 114
  direction                   = "Inbound"
  access                      = "Allow"
  protocol                    = "Tcp"
  source_port_range           = "*"
  destination_port_range      = "1433"
  source_address_prefix       = "210.59.165.146/32"
  destination_address_prefix  = "*"
  resource_group_name         = "Interasia_EC_PROD"
  network_security_group_name = data.azurerm_network_security_group.vm_nsg.name
  description                 = "IAL TPE office SQL server"
}

resource "azurerm_network_security_rule" "icmp_whl_vlan_901" {
  name                        = "ICMP-WHL-VLAN-901"
  priority                    = 901
  direction                   = "Inbound"
  access                      = "Allow"
  protocol                    = "Icmp"
  source_port_range           = "*"
  destination_port_range      = "*"
  source_address_prefix       = "10.16.21.0/24"
  destination_address_prefix  = "*"
  resource_group_name         = "Interasia_EC_PROD"
  network_security_group_name = data.azurerm_network_security_group.vm_nsg.name
  description                 = "WHL TPE VLAN 1651 PING"
}

resource "azurerm_network_security_rule" "icmp_tpe_ping_902" {
  name                        = "ICMP-TPE-PING-902-B"
  priority                    = 904
  direction                   = "Inbound"
  access                      = "Allow"
  protocol                    = "Icmp"
  source_port_range           = "*"
  destination_port_range      = "*"
  source_address_prefixes      = [
    "123.51.189.110",
    "210.59.165.146"
  ]
  destination_address_prefix  = "*"
  resource_group_name         = "Interasia_EC_PROD"
  network_security_group_name = data.azurerm_network_security_group.vm_nsg.name
  description                 = "IAL TPE office PING"
}

resource "azurerm_network_security_rule" "icmp_whl_office_903" {
  name                        = "ICMP-WHL-OFFICE-903"
  priority                    = 903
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
