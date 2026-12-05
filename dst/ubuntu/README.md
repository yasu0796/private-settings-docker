# Ubuntu

- [ubuntu - Official Image | Docker Hub](https://hub.docker.com/_/ubuntu)

## When the apt command is slow

CDN is used at the time of 2026/12/01.

```bash
# dig +short CNAME archive.ubuntu.com
archive.ubuntu.com.cdn.cloudflare.net.

# dig +short CNAME security.ubuntu.com
security.ubuntu.com.cdn.cloudflare.net.

# dig +short CNAME ports.ubuntu.com
ports.ubuntu.com.cdn.cloudflare.net.
```

But it was back to normal the next day.

If you need to change for some reason, use the following command.

```bash
sed -i 's,http://archive.ubuntu.com/ubuntu/,http://ftp.tsukuba.wide.ad.jp/Linux/ubuntu/,' /etc/apt/sources.list.d/ubuntu.sources
sed -i 's,http://ports.ubuntu.com/ubuntu-ports/,http://ftp.udx.icscoe.jp/Linux/ubuntu-ports/,' /etc/apt/sources.list.d/ubuntu.sources
```

To use https, need to install ca-certificates in the container.
