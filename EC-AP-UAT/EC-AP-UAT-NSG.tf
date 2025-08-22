# 讀取現有的 Network Interface
data "azurerm_network_interface" "vm_nic" {
  name                = "EC-AP-UAT-nic-e182b752c4f64312bcb23b4fa5c0c1b5"
  resource_group_name = "Interasia_EC_PROD"
}

# 讀取現有的 NSG（不重建）
data "azurerm_network_security_group" "vm_nsg" {
  name                = "EC-AP-UAT-NSG"
  resource_group_name = "Interasia_EC_PROD"
}


resource "azurerm_network_security_rule" "khh_access_db_uat" {
  name                        = "KHH-Access-DB-UAT"
  priority                    = 109
  direction                   = "Inbound"
  access                      = "Allow"
  protocol                    = "Tcp"
  source_port_range           = "*"
  destination_port_range      = "443"
  source_address_prefix       = "211.23.251.213"
  destination_address_prefix  = "*"
  resource_group_name         = "Interasia_EC_PROD"
  network_security_group_name = data.azurerm_network_security_group.vm_nsg.name
  description                 = "KHH access UAT"
}


resource "azurerm_network_security_rule" "txg_access_uat" {
  name                        = "TXG-access-UAT"
  priority                    = 110
  direction                   = "Inbound"
  access                      = "Allow"
  protocol                    = "Tcp"
  source_port_range           = "*"
  destination_port_range      = "443"
  source_address_prefix       = "211.72.217.100"
  destination_address_prefix  = "*"

  resource_group_name         = "Interasia_EC_PROD"
  network_security_group_name = data.azurerm_network_security_group.vm_nsg.name
  description                 = "TXG access UAT"
}


resource "azurerm_network_security_rule" "mark_access_uat" {
  name                        = "Mark-access-UAT"
  priority                    = 120
  direction                   = "Inbound"
  access                      = "Allow"
  protocol                    = "Tcp"
  source_port_range           = "*"
  destination_port_range      = "443"
  source_address_prefix       = "223.136.118.46"
  destination_address_prefix  = "*"

  resource_group_name         = "Interasia_EC_PROD"
  network_security_group_name = data.azurerm_network_security_group.vm_nsg.name
  description                 = "Mark access UAT"
}


resource "azurerm_network_security_rule" "my_it_access_uat" {
  name                        = "MY-IT-access-UAT"
  priority                    = 130
  direction                   = "Inbound"
  access                      = "Allow"
  protocol                    = "Tcp"
  source_port_range           = "*"
  destination_port_range      = "443"
  source_address_prefix       = "202.186.4.114"
  destination_address_prefix  = "*"

  resource_group_name         = "Interasia_EC_PROD"
  network_security_group_name = data.azurerm_network_security_group.vm_nsg.name
  description                 = "MY IT access UAT"
}


resource "azurerm_network_security_rule" "tpe_office_ip" {
  name                        = "TPE-office-IP"
  priority                    = 140
  direction                   = "Inbound"
  access                      = "Allow"
  protocol                    = "Tcp"
  source_port_range           = "*"
  destination_port_range      = "443"
  source_address_prefixes     = ["123.51.189.110", "210.59.165.146"]
  destination_address_prefix  = "*"

  resource_group_name         = "Interasia_EC_PROD"
  network_security_group_name = data.azurerm_network_security_group.vm_nsg.name
  description                 = "TPE office IP"
}



resource "azurerm_network_security_rule" "ssh_testing" {
  name                        = "SSH-testing"
  priority                    = 800
  direction                   = "Inbound"
  access                      = "Allow"
  protocol                    = "Tcp"
  source_port_range           = "*"
  destination_port_range      = "22"
  source_address_prefix       = "192.168.30.88"
  destination_address_prefix  = "*"

  resource_group_name         = "Interasia_EC_PROD"
  network_security_group_name = data.azurerm_network_security_group.vm_nsg.name
  description                 = "SSH testing"
}



resource "azurerm_network_security_rule" "imperva_waf_ec_db_uat" {
  name                        = "imperva-waf"
  resource_group_name         = "Interasia_EC_PROD"
  network_security_group_name = data.azurerm_network_security_group.vm_nsg.name

  direction                   = "Inbound"
  access                      = "Allow"
  priority                    = 500          # 只要與這個 NSG 中其他規則唯一即可
  protocol                    = "Tcp"
  source_port_range           = "*"
  destination_port_range      = "*"
  source_address_prefixes = [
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
    "199.83.128.0/21",
  ]
  destination_address_prefix  = "*"

  description = "Imperva WAF service"
}

resource "azurerm_network_security_rule" "tenable_icmp_ec_db_uat" {
  name                        = "tenable-icmp"
  resource_group_name         = "Interasia_EC_PROD"
  network_security_group_name = data.azurerm_network_security_group.vm_nsg.name

  direction                   = "Inbound"
  access                      = "Allow"
  protocol                    = "Icmp"
  priority                    = 200
  source_port_range           = "*"
  destination_port_range      = "*"
  source_address_prefix       = "10.16.21.90"
  destination_address_prefix  = "*"

  description = "Tenable scanner – ICMP"
}

resource "azurerm_network_security_rule" "tenable_tcp_ec_db_uat" {
  name                        = "tenable-tcp"
  resource_group_name         = "Interasia_EC_PROD"
  network_security_group_name = data.azurerm_network_security_group.vm_nsg.name

  direction                   = "Inbound"
  access                      = "Allow"
  protocol                    = "Tcp"
  priority                    = 211
  source_port_range           = "*"
  destination_port_ranges     = ["22", "23", "443", "1433"]
  source_address_prefix       = "10.16.21.90"
  destination_address_prefix  = "*"

  description = "Tenable scanner – TCP ports 22, 23, 443, 1433"
}

resource "azurerm_network_security_rule" "sql_pkg_ec_db_uat" {
  name                        = "sql-pkg"
  resource_group_name         = "Interasia_EC_PROD"
  network_security_group_name = data.azurerm_network_security_group.vm_nsg.name
  direction                   = "Inbound"
  access                      = "Allow"
  priority                    = 114
  protocol                    = "Tcp"
  source_port_range           = "*"
  destination_port_range      = "1433"
  source_address_prefix       = "202.186.4.114"
  destination_address_prefix  = "*"
  description                 = "IAL PKG office SQL server"
}

resource "azurerm_network_security_rule" "sql_ec_db_uat_local" {
  name                        = "sql-local"
  resource_group_name         = "Interasia_EC_PROD"
  network_security_group_name = data.azurerm_network_security_group.vm_nsg.name
  direction                   = "Inbound"
  access                      = "Allow"
  priority                    = 117
  protocol                    = "Tcp"
  source_port_range           = "*"
  destination_port_range      = "1433"
  source_address_prefix       = "192.168.30.56"
  destination_address_prefix  = "*"
  description                 = "EC-AP-UAT access SQL server"
}

resource "azurerm_network_security_rule" "sql_tpe_1_ec_db_uat" {
  name                        = "sql-tpe-1"
  resource_group_name         = "Interasia_EC_PROD"
  network_security_group_name = data.azurerm_network_security_group.vm_nsg.name
  direction                   = "Inbound"
  access                      = "Allow"
  priority                    = 118
  protocol                    = "Tcp"
  source_port_range           = "*"
  destination_port_range      = "1433"
  source_address_prefix       = "210.59.165.146/32"
  destination_address_prefix  = "*"
  description                 = "IAL TPE office SQL server"
}

resource "azurerm_network_security_rule" "sql_tpe_2_ec_db_uat" {
  name                        = "sql-tpe-2"
  resource_group_name         = "Interasia_EC_PROD"
  network_security_group_name = data.azurerm_network_security_group.vm_nsg.name
  direction                   = "Inbound"
  access                      = "Allow"
  priority                    = 113
  protocol                    = "Tcp"
  source_port_range           = "*"
  destination_port_range      = "1433"
  source_address_prefix       = "123.51.189.110"
  destination_address_prefix  = "*"
  description                 = "IAL TPE office SQL server"
}

resource "azurerm_network_security_rule" "db_health_ec_db_uat" {
  name                        = "db-health"
  resource_group_name         = "Interasia_EC_PROD"
  network_security_group_name = data.azurerm_network_security_group.vm_nsg.name
  direction                   = "Inbound"
  access                      = "Allow"
  priority                    = 119
  protocol                    = "Tcp"
  source_port_range           = "*"
  destination_port_range      = "9729"
  source_address_prefix       = "123.51.189.110"
  destination_address_prefix  = "*"
  description                 = "IAL TPE office - DB health check"
}

resource "azurerm_network_security_rule" "hfs_remote_ec_db_uat" {
  name                        = "hfs-remote-access"
  resource_group_name         = "Interasia_EC_PROD"
  network_security_group_name = data.azurerm_network_security_group.vm_nsg.name
  direction                   = "Inbound"
  access                      = "Allow"
  priority                    = 201
  protocol                    = "Tcp"
  source_port_range           = "*"
  destination_port_range      = "8080"
  source_address_prefix       = "123.51.189.110"
  destination_address_prefix  = "*"
  description                 = "HFS TPE IT remote access (FET)"
}

resource "azurerm_network_security_rule" "ftp_passive_ports_ec_db_uat" {
  name                        = "ftp-passive-ports"
  resource_group_name         = "Interasia_EC_PROD"
  network_security_group_name = data.azurerm_network_security_group.vm_nsg.name
  direction                   = "Inbound"
  access                      = "Allow"
  priority                    = 202
  protocol                    = "Tcp"
  source_port_range           = "*"
  destination_port_ranges     = ["55000", "55500"]
  source_address_prefixes     = ["10.16.21.181/32", "10.16.14.179", "10.1.16.0/20"]
  destination_address_prefix  = "*"
  description                 = "FTP connection passive ports"
}

resource "azurerm_network_security_rule" "ftp_active_ports_ec_db_uat" {
  name                        = "ftp-active-ports"
  resource_group_name         = "Interasia_EC_PROD"
  network_security_group_name = data.azurerm_network_security_group.vm_nsg.name
  direction                   = "Inbound"
  access                      = "Allow"
  priority                    = 203
  protocol                    = "Tcp"
  source_port_range           = "*"
  destination_port_ranges     = ["20", "21"]
  source_address_prefix       = "10.16.21.181/32"
  destination_address_prefix  = "*"
  description                 = "IAL TPE UAT RS"
}

resource "azurerm_network_security_rule" "ftp_tperp05t_ec_db_uat" {
  name                        = "ftp-tperp05t"
  resource_group_name         = "Interasia_EC_PROD"
  network_security_group_name = data.azurerm_network_security_group.vm_nsg.name
  direction                   = "Inbound"
  access                      = "Allow"
  priority                    = 205
  protocol                    = "Tcp"
  source_port_range           = "*"
  destination_port_ranges     = ["20", "21"]
  source_address_prefix       = "10.16.14.179"
  destination_address_prefix  = "*"
  description                 = "tperp05t FTP service"
}

resource "azurerm_network_security_rule" "rdp_cht_ec_db_uat" {
  name                        = "rdp-cht"
  resource_group_name         = "Interasia_EC_PROD"
  network_security_group_name = data.azurerm_network_security_group.vm_nsg.name
  direction                   = "Inbound"
  access                      = "Allow"
  priority                    = 206
  protocol                    = "Tcp"
  source_port_range           = "*"
  destination_port_range      = "3389"
  source_address_prefix       = "210.59.165.146"
  destination_address_prefix  = "*"
  description                 = "TPE IT remote access (CHT)"
}

resource "azurerm_network_security_rule" "rdp_fet_ec_db_uat" {
  name                        = "rdp-fet"
  resource_group_name         = "Interasia_EC_PROD"
  network_security_group_name = data.azurerm_network_security_group.vm_nsg.name
  direction                   = "Inbound"
  access                      = "Allow"
  priority                    = 207
  protocol                    = "Tcp"
  source_port_range           = "*"
  destination_port_range      = "3389"
  source_address_prefix       = "123.51.189.110"
  destination_address_prefix  = "*"
  description                 = "TPE IT remote access (FET)"
}

resource "azurerm_network_security_rule" "nreporter_ec_db_uat" {
  name                        = "n-reporter"
  resource_group_name         = "Interasia_EC_PROD"
  network_security_group_name = data.azurerm_network_security_group.vm_nsg.name
  direction                   = "Inbound"
  access                      = "Allow"
  priority                    = 208
  protocol                    = "Tcp"
  source_port_range           = "*"
  destination_port_range      = "*"
  source_address_prefix       = "10.1.29.99/32"
  destination_address_prefix  = "*"
  description                 = "N-reporter"
}

resource "azurerm_network_security_rule" "rdp_whl_ec_db_uat" {
  name                        = "rdp-whl"
  resource_group_name         = "Interasia_EC_PROD"
  network_security_group_name = data.azurerm_network_security_group.vm_nsg.name
  direction                   = "Inbound"
  access                      = "Allow"
  priority                    = 209
  protocol                    = "Tcp"
  source_port_range           = "*"
  destination_port_range      = "3389"
  source_address_prefix       = "10.16.21.108"
  destination_address_prefix  = "*"
  description                 = "TPE IT remote access (WHL)"
}

resource "azurerm_network_security_rule" "ftp_website_ec_db_uat" {
  name                        = "ftp-website"
  resource_group_name         = "Interasia_EC_PROD"
  network_security_group_name = data.azurerm_network_security_group.vm_nsg.name
  direction                   = "Inbound"
  access                      = "Allow"
  priority                    = 210
  protocol                    = "Tcp"
  source_port_range           = "*"
  destination_port_ranges     = ["20", "21"]
  source_address_prefix       = "10.1.16.0/20"
  destination_address_prefix  = "*"
  description                 = "Website FTP service"
}

resource "azurerm_network_security_rule" "ssh_rs_ec_db_uat" {
  name                        = "ssh-ialtpers01t"
  resource_group_name         = "Interasia_EC_PROD"
  network_security_group_name = data.azurerm_network_security_group.vm_nsg.name
  direction                   = "Inbound"
  access                      = "Allow"
  priority                    = 212
  protocol                    = "Tcp"
  source_port_range           = "*"
  destination_port_range      = "22"
  source_address_prefix       = "10.16.21.181"
  destination_address_prefix  = "*"
  description                 = "ialtpers01t RS"
}

resource "azurerm_network_security_rule" "ping_whl_ec_db_uat" {
  name                        = "ping-whl"
  resource_group_name         = "Interasia_EC_PROD"
  network_security_group_name = data.azurerm_network_security_group.vm_nsg.name
  direction                   = "Inbound"
  access                      = "Allow"
  priority                    = 901
  protocol                    = "Icmp"
  source_port_range           = "*"
  destination_port_range      = "*"
  source_address_prefix       = "10.1.16.0/20"
  destination_address_prefix  = "*"
  description                 = "WHL TPE office PING"
}

resource "azurerm_network_security_rule" "ping_ial_1_ec_db_uat" {
  name                        = "ping-ial1"
  resource_group_name         = "Interasia_EC_PROD"
  network_security_group_name = data.azurerm_network_security_group.vm_nsg.name
  direction                   = "Inbound"
  access                      = "Allow"
  priority                    = 902
  protocol                    = "Icmp"
  source_port_range           = "*"
  destination_port_range      = "*"
  source_address_prefix       = "210.59.165.146"
  destination_address_prefix  = "*"
  description                 = "IAL TPE office PING"
}

resource "azurerm_network_security_rule" "ping_ial_2_ec_db_uat" {
  name                        = "ping-ial2"
  resource_group_name         = "Interasia_EC_PROD"
  network_security_group_name = data.azurerm_network_security_group.vm_nsg.name
  direction                   = "Inbound"
  access                      = "Allow"
  priority                    = 903
  protocol                    = "Icmp"
  source_port_range           = "*"
  destination_port_range      = "*"
  source_address_prefix       = "123.51.189.110"
  destination_address_prefix  = "*"
  description                 = "IAL TPE office PING"
}
