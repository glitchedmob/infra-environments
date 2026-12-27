locals {
  records = {
    apex = {
      name    = "@"
      content = var.netlify_apex
    }
    www = {
      name    = "www"
      content = var.netlify_target
    }
  }
}

resource "cloudflare_dns_record" "core" {
  for_each = local.records

  zone_id = data.cloudflare_zone.this.id
  name    = each.value.name
  type    = "CNAME"
  content = each.value.content
  comment = var.comment
  proxied = false
  ttl     = 1
}
