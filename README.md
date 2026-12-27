# infra-environments

**State migration is pending.** The five source repositories still own the live
resources. Do not apply this checkout. Terragrunt blocks apply and destroy in
`root.hcl`. Each unit targets a new S3 key under `environments/<unit>/terraform.tfstate`.
Until migration, a plan can propose creating existing resources or fail because
upstream outputs are missing.

| Path | Scope | Source |
| --- | --- | --- |
| `dns/` | One unit per Cloudflare zone | [infra-dns](https://github.com/glitchedmob/infra-dns) |
| `on-prem/` | MikroTik networking and Proxmox administration | [infra-on-prem](https://github.com/glitchedmob/infra-on-prem) |
| `workloads/lz-k3s/` | Proxmox VMs, tunnel, backups and workload identities | [infra-vm-workloads](https://github.com/glitchedmob/infra-vm-workloads) |
| `workloads/public-edge/` | Vultr host, firewall, edge records and backups | [infra-public-edge](https://github.com/glitchedmob/infra-public-edge) |
| `platform/` and `apps/` | Shared services and per-application configuration | [infra-app-config](https://github.com/glitchedmob/infra-app-config) |

`workloads/agentic-dev/` reserves a location for a future VM. It has no unit or state.

## Validate from the repository root

Use the pinned versions of OpenTofu and Terragrunt. These checks do not require
backend credentials. Initialization downloads providers and shared modules.

```sh
terragrunt list --as plan
terragrunt dag graph
terragrunt hcl fmt --check
terragrunt hcl validate
tofu fmt -recursive -check
terragrunt run --all -- init -backend=false -lockfile=readonly
terragrunt run --all --no-auto-init -- validate
```

Ansible runs separately. Select the relevant inventory and configuration from
the repository root, for example:

```sh
ANSIBLE_CONFIG=workloads/lz-k3s/ansible/ansible.cfg ansible-inventory --graph
```

The workload inventories no longer read OpenTofu state. Keep host addresses, disk
interfaces and group assignments in sync with the VM definitions. Kubernetes
manifests remain in [infra-k8s-apps](https://github.com/glitchedmob/infra-k8s-apps).
