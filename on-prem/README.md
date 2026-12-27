# On-prem infrastructure

`network/` manages MikroTik routing, switching, DHCP and firewall rules.
`proxmox/` manages Proxmox access, images and software-defined networking.
Both units read the VLAN IDs in `networks.hcl`. The old manual S3 sync workflow
belongs to `infra-on-prem` only. See the [migration warning](../README.md).

## Credentials

The root `.envrc.example` shows how to load the router and switch credentials
and the node 1 Proxmox password from SSM in `us-east-2`. Ansible loads its SSH key separately.

Store these parameters as `SecureString` under `/infra/lz/infra-on-prem/`:

| Parameter suffix | Existing credential |
| --- | --- |
| `X86_NODE_01_SSH_PASS` | Node 1 root password |
| `X86_NODE_02_SSH_PASS` | Node 2 root password |
| `X86_NODE_03_SSH_PASS` | Node 3 root password |
| `ssh-private-key` | Shared Proxmox SSH private key, exported in OpenSSH format |
| `ssh-public-key` | Matching shared Proxmox SSH public key |
| `TF_VAR_router_username` | Router API username |
| `TF_VAR_router_password` | Router API password |
| `TF_VAR_switch_username` | Switch API username |
| `TF_VAR_switch_password` | Switch API password |
| `TF_VAR_headscale_api_key` | Headscale API key |

Ansible reads the SSH key directly from SSM, matching the VM workload repos. It uses an Ansible-managed temporary SSH agent, independent of desktop agents. Private keys are not exported into `.envrc` or written to a persistent local key file.

SSM access requires permission to read the parameters and decrypt them with their KMS key. Node passwords remain necessary for Proxmox API access after password SSH is disabled.

## SSH access paths

One inventory, `ansible/inventory.yml`, contains two entries per physical node:

| Key-authenticated name | Installer-password alias | IP |
| --- | --- | --- |
| `x86-node-01` | `x86-node-01-bootstrap` | `10.0.0.3` |
| `x86-node-02` | `x86-node-02-bootstrap` | `10.0.0.4` |
| `x86-node-03` | `x86-node-03-bootstrap` | `10.0.0.5` |

Canonical entries belong to `proxmox_nodes` and their cluster groups. Password aliases belong only to `bootstrap`. YAML anchors share each node's IP and metadata without sharing connection variables. Both entries remain in inventory after setup; a hardened node intentionally rejects its password alias.

Do not target `all`, since it contains both aliases for each machine.

## Operational order
- For fresh installations, use the `-bootstrap` alias while password SSH is enabled.
- Coordinate the switch port's VLAN configuration with `configure-network-vlan.yml` before running the network cutover. That playbook expects tagged management VLAN 11; it must not run against an unchanged access port.
- Limit bootstrap playbooks to the intended alias with `--limit x86-node-03-bootstrap` or the corresponding node name.
- `setup-ssh-keys.yml` adds the SSM public key, verifies a connection through the canonical entry, then disables password SSH. It preserves existing authorized keys.
- After setup, query and manage the node through its canonical name. No inventory promotion or entry removal is needed.
- Run `cluster-join.yml` against canonical cluster entries, never bootstrap aliases. Limit it to a single cluster group.
- Run `tailscale-headscale.yml` after host networking and cluster membership are stable.

## Risk notes
- `configure-network-vlan.yml` rewrites `/etc/network/interfaces` and reboots hosts.
- `storage-vmdata.yml` wipes/repartitions the VM data disk and removes `local-lvm`.
