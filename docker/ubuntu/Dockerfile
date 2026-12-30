FROM ubuntu:24.04

ENV DEBIAN_FRONTEND=noninteractive

RUN apt-get update \
    && apt-get install -y --no-install-recommends \
        systemd \
        systemd-sysv \
        openssh-server \
        python3 \
        sudo \
        ca-certificates \
    && rm -rf /var/lib/apt/lists/*

RUN useradd --create-home --shell /bin/bash ansible \
    && usermod -aG sudo ansible \
    && echo "ansible ALL=(ALL) NOPASSWD:ALL" > /etc/sudoers.d/ansible \
    && chmod 0440 /etc/sudoers.d/ansible
RUN mkdir -p /mnt/ssh

COPY sshd-setup.service /etc/systemd/system/sshd-setup.service
COPY sshd-setup.sh /usr/local/bin/sshd-setup.sh

RUN chmod +x /usr/local/bin/sshd-setup.sh \
    && systemctl enable sshd-setup.service

EXPOSE 22 80

STOPSIGNAL SIGRTMIN+3

CMD ["/sbin/init"]
