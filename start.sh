#!/bin/sh
# Start-up for providers that run the image's own command (RunPod): the SSH public key given in PUBLIC_KEY is
# the only way in (no passwords), then the container stays up for jobs sent over SSH.
set -e
if [ -n "$PUBLIC_KEY" ]; then
  mkdir -p /root/.ssh && chmod 700 /root/.ssh
  printf '%s\n' "$PUBLIC_KEY" > /root/.ssh/authorized_keys && chmod 600 /root/.ssh/authorized_keys
  mkdir -p /run/sshd
  ssh-keygen -A >/dev/null
  /usr/sbin/sshd -o PasswordAuthentication=no -o KbdInteractiveAuthentication=no -o PermitRootLogin=prohibit-password
fi
exec sleep infinity
