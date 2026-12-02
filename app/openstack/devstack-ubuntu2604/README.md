# DevStack

- [DevStack — DevStack documentation](https://docs.openstack.org/devstack/latest/)
- [openstack/devstack: System for quickly installing an OpenStack cloud from upstream git for testing and development. - devstack - OpenDev: Free Software Needs Free Tools](https://opendev.org/openstack/devstack)

## How to use

```bash
sudo -u stack ./stack.sh
```

### Add components

Only Keystone is currently enabled.

Please modify local.conf as needed.

### Change version

By default, the development version will be installed. If you want to change this, edit the compose.yaml or Dockerfile.

- [Branches - devstack - OpenDev: Free Software Needs Free Tools](https://opendev.org/openstack/devstack/branches)

Ubuntu 26.04 has been supported since 2026.1 release.

However, DevStack has supported it since the 2026.2 release.

- [Release cycle and supported versions - Canonical OpenStack documentation](https://canonical.com/openstack/docs/latest/reference/release-cycle-and-supported-versions/)
