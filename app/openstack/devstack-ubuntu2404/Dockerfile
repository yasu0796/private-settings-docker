FROM ubuntu:24.04

ARG VERSION=master

# COPY --from=certs certificate.pem /etc/pki/ca-trust/source/anchors/certificate.crt
# RUN update-ca-trust extract

RUN \
sed -i 's,http://archive.ubuntu.com/ubuntu/,http://ftp.udx.icscoe.jp/Linux/ubuntu/,' /etc/apt/sources.list.d/ubuntu.sources &&  \
sed -i 's,http://ports.ubuntu.com/ubuntu-ports/,http://ftp.udx.icscoe.jp/Linux/ubuntu-ports/,' /etc/apt/sources.list.d/ubuntu.sources

RUN \
--mount=type=cache,target=/var/cache/apt,sharing=locked \
--mount=type=cache,target=/var/lib/apt,sharing=locked \
apt-get -y update

RUN \
--mount=type=cache,target=/var/cache/apt,sharing=locked \
--mount=type=cache,target=/var/lib/apt,sharing=locked \
apt-get -y --no-install-recommends install \
apache2 apache2-dev bc ca-certificates curl g++ gawk gcc git init iproute2 iptables iputils-ping ksmtuned less lsb-release \
memcached mysql-client openssh-server openssl python3-pip sqlite3 sudo systemd tar tcpdump unzip uwsgi uwsgi-plugin-python3 vim wget

# mysql-server 

RUN git clone --depth 1 --single-branch -b ${VERSION} https://opendev.org/openstack/devstack /devstack

WORKDIR /devstack

COPY local.conf /devstack/
RUN { \
      echo ""; \
      echo "CINDER_BRANCH=${VERSION}"; \
      echo "GLANCE_BRANCH=${VERSION}"; \
      echo "HORIZON_BRANCH=${VERSION}"; \
      echo "KEYSTONE_BRANCH=${VERSION}"; \
      echo "KEYSTONECLIENT_BRANCH=${VERSION}"; \
      echo "NOVA_BRANCH=${VERSION}"; \
      echo "NOVACLIENT_BRANCH=${VERSION}"; \
      echo "NEUTRON_BRANCH=${VERSION}"; \
      echo "REQUIREMENTS_BRANCH=${VERSION}"; \
      echo "SWIFT_BRANCH=${VERSION}"; \
    } >> /devstack/local.conf

RUN ARCH="${TARGETARCH:-$(uname -m)}"; \
    if [ "$ARCH" = "arm64" ] || [ "$ARCH" = "aarch64" ]; then \
      { \
        echo ""; \
        echo "# [[post-config|/etc/nova/nova.conf]]"; \
        echo "# [libvirt]"; \
        echo "# cpu_mode = custom"; \
        echo "# cpu_model = cortex-a53"; \
      } >> /devstack/local.conf; \
    fi

RUN /devstack/tools/create-stack-user.sh
RUN chown -R stack:stack /devstack
RUN git config --global --add safe.directory /devstack

CMD ["/sbin/init"]
