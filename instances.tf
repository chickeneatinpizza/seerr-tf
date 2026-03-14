resource "vultr_instance" "zt-gateway" {
  activation_email    = null
  app_id              = 0
  app_variables       = null
  backups             = "enabled"
  ddos_protection     = null
  disable_public_ipv4 = null
  enable_ipv6         = null
  firewall_group_id   = var.default_firewall_group_id
  hostname            = "zt-gateway"
  ipxe_chain_url      = null
  iso_id              = null
  label               = "zt-gateway"
  os_id               = 167
  plan                = "vc2-1c-0.5gb"
  region              = "ord"
  ssh_key_ids         = null
  tags                = []
  user_scheme         = "root"
  backups_schedule {
    dom  = 0
    dow  = 0
    hour = 9
    type = "daily"
  }

  lifecycle {
    prevent_destroy = true
  }
}

resource "vultr_instance" "vultr-lax" {
  activation_email    = null
  app_id              = 0
  app_variables       = null
  backups             = "enabled"
  ddos_protection     = null
  disable_public_ipv4 = null
  enable_ipv6         = null
  firewall_group_id   = var.default_firewall_group_id
  hostname            = "vultr.guest"
  ipxe_chain_url      = null
  iso_id              = null
  label               = "vultr-lax"
  os_id               = 352
  plan                = "vc2-1c-1gb"
  region              = "lax"
  ssh_key_ids         = null
  tags                = []
  user_scheme         = "root"
  backups_schedule {
    dom  = 0
    dow  = 0
    hour = 12
    type = "daily_alt_odd"
  }

  lifecycle {
    prevent_destroy = true
  }
}