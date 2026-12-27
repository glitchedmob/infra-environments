locals {
  node_02_firewall_rules = [
    { protocol = "tcp", port = "80", ip_types = ["v4", "v6"], notes = "Allow HTTP" },
    { protocol = "tcp", port = "443", ip_types = ["v4", "v6"], notes = "Allow HTTPS" },
    { protocol = "udp", port = "3478", ip_types = ["v4", "v6"], notes = "Allow DERP" },
    { protocol = "tcp", port = "3478", ip_types = ["v4", "v6"], notes = "Allow DERP" },
  ]
}

resource "vultr_firewall_group" "node_02" {
  description = "${local.node_02_hostname} firewall group"
}

resource "vultr_firewall_rule" "node_02" {
  for_each = {
    for rule in flatten([
      for rule in local.node_02_firewall_rules : [
        for ip_type in rule.ip_types : {
          key         = "${ip_type}-${rule.protocol}-${rule.port}"
          protocol    = rule.protocol
          port        = rule.port
          ip_type     = ip_type
          notes       = rule.notes
          subnet      = ip_type == "v4" ? "0.0.0.0" : "::"
          subnet_size = 0
        }
      ]
    ]) : rule.key => rule
  }

  firewall_group_id = vultr_firewall_group.node_02.id
  protocol          = each.value.protocol
  port              = each.value.port
  ip_type           = each.value.ip_type
  notes             = each.value.notes
  subnet            = each.value.subnet
  subnet_size       = each.value.subnet_size
}
