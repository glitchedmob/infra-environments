provider "cloudflare" {
  api_token = var.cloudflare_lz_api_token
}

data "cloudflare_zone" "this" {
  filter = {
    name = var.zone_name
  }
}
