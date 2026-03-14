data "vultr_firewall_group" "default" {
  filter {
    name   = "default"
    values = ["default"]
  }
}

resource "vultr_firewall_group" "default" {
  description = "Default"

  lifecycle {
    prevent_destroy = true
  }
}

resource "vultr_firewall_rule" "default_1" {
  firewall_group_id = var.default_firewall_group_id
  ip_type           = "v4"
  notes             = null
  port              = "443"
  protocol          = "tcp"
  source            = "cloudflare"
  subnet            = "0.0.0.0"
  subnet_size       = 0
}

resource "vultr_firewall_rule" "default_2" {
  firewall_group_id = var.default_firewall_group_id
  ip_type           = "v4"
  notes             = null
  port              = "80"
  protocol          = "tcp"
  source            = "cloudflare"
  subnet            = "0.0.0.0"
  subnet_size       = 0
}

resource "vultr_firewall_rule" "default_3" {
  firewall_group_id = var.default_firewall_group_id
  ip_type           = "v4"
  notes             = "SSH"
  port              = "6922"
  protocol          = "tcp"
  source            = null
  subnet            = "0.0.0.0"
  subnet_size       = 0
}

resource "vultr_firewall_rule" "default_4" {
  firewall_group_id = var.default_firewall_group_id
  ip_type           = "v6"
  notes             = null
  port              = "443"
  protocol          = "tcp"
  source            = "cloudflare"
  subnet            = "::"
  subnet_size       = 0
}

resource "vultr_firewall_rule" "default_5" {
  firewall_group_id = var.default_firewall_group_id
  ip_type           = "v6"
  notes             = null
  port              = "80"
  protocol          = "tcp"
  source            = "cloudflare"
  subnet            = "::"
  subnet_size       = 0
}