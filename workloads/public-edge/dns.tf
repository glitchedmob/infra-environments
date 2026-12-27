data "cloudflare_zone" "levizitting_com" {
  filter = {
    name = var.edge.zone
  }
}

resource "cloudflare_dns_record" "node_02_a" {
  zone_id = data.cloudflare_zone.levizitting_com.id
  name    = var.edge.node
  type    = "A"
  content = vultr_instance.node_02.main_ip
  comment = local.dns_record_comment
  proxied = false
  ttl     = 300
}

resource "cloudflare_dns_record" "node_02_aaaa" {
  zone_id = data.cloudflare_zone.levizitting_com.id
  name    = var.edge.node
  type    = "AAAA"
  content = cidrhost("${vultr_instance.node_02.v6_main_ip}/128", 0)
  comment = local.dns_record_comment
  proxied = false
  ttl     = 300
}

resource "cloudflare_dns_record" "public_edge_alias" {
  zone_id = data.cloudflare_zone.levizitting_com.id
  name    = var.edge.target
  type    = "CNAME"
  content = "${var.edge.node}.${data.cloudflare_zone.levizitting_com.name}"
  comment = local.dns_record_comment
  proxied = false
  ttl     = 300

  depends_on = [
    cloudflare_dns_record.node_02_a,
    cloudflare_dns_record.node_02_aaaa,
  ]
}

resource "cloudflare_dns_record" "headscale_alias" {
  zone_id = data.cloudflare_zone.levizitting_com.id
  name    = var.edge.headscale_name
  type    = "CNAME"
  content = cloudflare_dns_record.public_edge_alias.name
  comment = local.dns_record_comment
  proxied = false
  ttl     = 300
}
