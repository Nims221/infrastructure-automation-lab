FROM ubuntu:24.04

ENV DEBIAN_FRONTEND=noninteractive

RUN apt-get update \
    && apt-get install -y --no-install-recommends \
       openssh-server \
       python3 \
       python3-apt \
       sudo \
       curl \
       ca-certificates \
       iproute2 \
       procps \
    && mkdir -p /run/sshd \
    && useradd -m -s /bin/bash automation \
    && echo 'automation:automation' | chpasswd \
    && usermod -aG sudo automation \
    && printf 'automation ALL=(ALL) NOPASSWD:ALL\n' > /etc/sudoers.d/automation \
    && chmod 0440 /etc/sudoers.d/automation \
    && printf '%s\n' \
       'PasswordAuthentication yes' \
       'PermitRootLogin no' \
       > /etc/ssh/sshd_config.d/10-bootstrap.conf \
    && rm -rf /var/lib/apt/lists/*

EXPOSE 22 80

CMD ["/usr/sbin/sshd", "-D", "-e"]
