#!/usr/bin/env bash

set -euo pipefail

if [ ! -f /run/ssh/authorized_keys ]; then
    echo "SSH public key file not found"
    exit 1
fi

install -d -m 700 -o ansible -g ansible /home/ansible/.ssh

install -m 600 -o ansible -g ansible \
    /run/ssh/authorized_keys \
    /home/ansible/.ssh/authorized_keys

ssh-keygen -A

exec /usr/sbin/sshd -D -e
