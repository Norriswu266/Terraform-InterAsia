# 東京
# IAL-EFLOWDB (security group: EFLOW_DB)

# 讀取現有的 Network Interface
data "azurerm_network_interface" "vm_nic" {
  name                = "ial-eflowdb347"
  resource_group_name = "Interasia_EC_PROD"
}

# 讀取現有的 NSG（不重建）
data "azurerm_network_security_group" "vm_nsg" {
  name                = "IAL-EFLOWDB-nsg"
  resource_group_name = "Interasia_EC_PROD"
}

resource "azurerm_network_security_rule" "rdp_tpe_office" {
  name                        = "rdp-tpe-office"
  priority                    = 101
  direction                   = "Inbound"
  access                      = "Allow"
  protocol                    = "Tcp"
  source_port_range           = "*"
  destination_port_range      = "3389"
  source_address_prefixes     = ["123.51.189.110/32"]
  destination_address_prefix  = "*"
  resource_group_name         = "Interasia_EC_PROD"
  network_security_group_name = data.azurerm_network_security_group.vm_nsg.name
  description                 = "TPE Office remote access"
}

resource "azurerm_network_security_rule" "ping_tpe_office" {
  name                        = "ping-tpe-office"
  priority                    = 102
  direction                   = "Inbound"
  access                      = "Allow"
  protocol                    = "Icmp"
  source_port_range           = "*"
  destination_port_range      = "*"
  source_address_prefixes     = ["123.51.189.110/32"]
  destination_address_prefix  = "*"
  resource_group_name         = "Interasia_EC_PROD"
  network_security_group_name = data.azurerm_network_security_group.vm_nsg.name
  description                 = "TPE Office PING"
}

resource "azurerm_network_security_rule" "sql_tpe_office" {
  name                        = "sql-tpe-office"
  priority                    = 105
  direction                   = "Inbound"
  access                      = "Allow"
  protocol                    = "Tcp"
  source_port_range           = "*"
  destination_port_range      = "1433"
  source_address_prefixes     = ["123.51.189.110/32"]
  destination_address_prefix  = "*"
  resource_group_name         = "Interasia_EC_PROD"
  network_security_group_name = data.azurerm_network_security_group.vm_nsg.name
  description                 = "TPE Office access MS SQL"
}

resource "azurerm_network_security_rule" "sql_eflow_uat" {
  name                        = "sql-eflow-uat"
  priority                    = 106
  direction                   = "Inbound"
  access                      = "Allow"
  protocol                    = "Tcp"
  source_port_range           = "*"
  destination_port_range      = "1433"
  source_address_prefixes     = ["192.168.30.34/32"]
  destination_address_prefix  = "*"
  resource_group_name         = "Interasia_EC_PROD"
  network_security_group_name = data.azurerm_network_security_group.vm_nsg.name
  description                 = "IAL-EFLOW UAT AP"
}

resource "azurerm_network_security_rule" "sql_eflow_prod" {
  name                        = "sql-eflow-prod"
  priority                    = 107
  direction                   = "Inbound"
  access                      = "Allow"
  protocol                    = "Tcp"
  source_port_range           = "*"
  destination_port_range      = "1433"
  source_address_prefixes     = ["192.168.30.33/32"]
  destination_address_prefix  = "*"
  resource_group_name         = "Interasia_EC_PROD"
  network_security_group_name = data.azurerm_network_security_group.vm_nsg.name
  description                 = "IAL-EFLOW PROD AP"
}

resource "azurerm_network_security_rule" "db_health_check" {
  name                        = "db-health-check"
  priority                    = 115
  direction                   = "Inbound"
  access                      = "Allow"
  protocol                    = "Tcp"
  source_port_range           = "*"
  destination_port_range      = "9729"
  source_address_prefixes     = ["123.51.189.110/32"]
  destination_address_prefix  = "*"
  resource_group_name         = "Interasia_EC_PROD"
  network_security_group_name = data.azurerm_network_security_group.vm_nsg.name
  description                 = "IAL TPE office - DB health check"
}

resource "azurerm_network_security_rule" "deny_all" {
  name                        = "deny-all"
  priority                    = 100
  direction                   = "Inbound"
  access                      = "Deny"
  protocol                    = "Tcp"
  source_port_range           = "*"
  destination_port_range      = "*"
  source_address_prefixes     = ["0.0.0.0/0"]
  destination_address_prefix  = "*"
  resource_group_name         = "Interasia_EC_PROD"
  network_security_group_name = data.azurerm_network_security_group.vm_nsg.name
  description                 = "Block All Access"
}
