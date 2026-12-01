# Ubuntu

- [ubuntu - Official Image | Docker Hub](https://hub.docker.com/_/ubuntu)

## When the apt command is slow

CDN is used at the time of 2026/12/02.

```bash
# dig +short CNAME archive.ubuntu.com
archive.ubuntu.com.cdn.cloudflare.net.

# dig +short CNAME security.ubuntu.com
security.ubuntu.com.cdn.cloudflare.net.

# dig +short CNAME ports.ubuntu.com
ports.ubuntu.com.cdn.cloudflare.net.
```

If you need to change for some reason, use the following command.

```bash
sed -i 's,http://archive.ubuntu.com/ubuntu/,http://ftp.tsukuba.wide.ad.jp/Linux/ubuntu/,' /etc/apt/sources.list.d/ubuntu.sources
```
