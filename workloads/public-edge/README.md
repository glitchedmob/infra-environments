# Public edge

OpenTofu manages the Vultr host, firewall, edge DNS records, backups and SSM
parameters. See the [migration warning](../../README.md). Run Ansible separately
for bootstrap, deployment and Tailscale enrollment.

## Edge routing model
- Public hostnames use `public-edge.levizitting.com`, which points to `x86-vps-node-02.levizitting.com`.
- Traefik on the edge node forwards zone traffic to internal workload clusters.
- HTTPS for forwarded zones uses TCP passthrough at the edge; TLS terminates on destination clusters.
- Destination app ingresses are defined in [`glitchedmob/infra-k8s-apps`](https://github.com/glitchedmob/infra-k8s-apps) and [`sgfdevs/infra-k8s-apps`](https://github.com/sgfdevs/infra-k8s-apps).

## DNS model
- Two DNS paths exist for `*.levizitting.com`: **public** (Cloudflare, for internet clients) and **Tailscale split-DNS** (edge CoreDNS, for tailnet clients).
- The [zone unit](../../dns/levizitting.com) contains the general records. This unit defines the edge node A/AAAA records and the `public-edge` and `headscale` CNAMEs in `dns.tf`.
- Tailscale split-DNS is served by edge CoreDNS at `10.255.255.1` (reachable from the host and over Tailscale). Records are managed in `ansible/playbooks/compose/coredns/Corefile`. Bootstrap persists the private loopback address in `/etc/network/interfaces.d/private-dns`. CoreDNS publishes TCP/UDP port 53 on that address directly; Traefik uses it but no longer proxies DNS. After deployment, the Tailscale playbook advertises `10.255.255.1/32` and configures host dnsmasq through `/etc/dnsmasq.conf`: public queries go directly to Cloudflare, while `levizitting.com` uses CoreDNS with public Headscale/bootstrap exceptions.

## Run
Deployments require `rsync` on the control machine.

Per-app Resticprofile backup configuration lives beside the [Compose definitions](ansible/playbooks/compose).

Use `bootstrap.yml`, then `deploy.yml`, then `tailscale-headscale.yml`.
The deployment reads the host's default IPv4 and IPv6 addresses to configure Headscale.

## Restore applications

Pass `-e restore_apps=headscale:58ba826d,headplane:latest,uptime-kuma` to
`restore-application.yml`. Each entry is `app[:snapshot]` and defaults to the
latest snapshot. Restores retain the previous data for rollback. Do not run
concurrent restores or deployments.

## Connectivity

Ansible uses the Tailscale hostname by default. Set `EDGE_CONNECTION_MODE=public`
to use the public hostname. The Vultr firewall blocks public SSH over both IPv4
and IPv6. Selecting public mode does not change firewall rules.

## Node and credential naming

Terraform keeps `node_02` in the instance, firewall and DNS resource names so a future replacement can run alongside it. The public node outputs are `node_02_fqdn` and `node_02_tailscale_host`.

The SSH key and Headplane cookie secret remain shared credentials. Their SSM paths still contain `x86-vps-node-01` because node 02 uses the existing values. Removing node 01 must not delete or rotate them. The cookie secret resource is renamed to `headplane_cookie_secret` with a Terraform `moved` block; its SSM path and value stay unchanged.

Backups remain in the existing B2 bucket and per-application Restic repositories. Their SSM paths under `/homelab/public-edge/backups` are independent of node names.
