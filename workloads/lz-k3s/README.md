# LZ K3s

OpenTofu provisions the VMs, SSH and Git deploy keys, AWS permissions, backups,
tunnel and SSM parameters. The Ansible inventory in `ansible/inventory.yml`
defines the cluster members and CPU groups independently. See the
[migration warning](../../README.md) before provisioning.

## Operational order
- The VMs and required SSM parameters must exist before bootstrap.
- Run `cluster-bootstrap.yml` for a complete rebuild. Run `argocd-bootstrap.yml` to reconcile only the Argo CD bootstrap resources.
- Add `git_deploy_public_key` output as a read-only deploy key in [`glitchedmob/infra-k8s-apps`](https://github.com/glitchedmob/infra-k8s-apps).
- Argo CD and Grafana authenticate through Dex; only the Dex GitHub OAuth App secret needs manual population in SSM.

Argo CD must be running before the root Application can sync manifests from `infra-k8s-apps`.
