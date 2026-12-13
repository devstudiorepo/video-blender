# Ubuntu 22.04 + the official Blender release, for headless GPU rendering (Cycles, CUDA/OptiX).
# The NVIDIA driver comes from the host (NVIDIA container runtime). OpenSSH is in it for providers that run the
# image's own start command (start.sh: key-only login from PUBLIC_KEY); others replace the command with their own.
FROM ubuntu:22.04

ARG BLENDER_VERSION=5.2.5
ARG BLENDER_SERIES=5.2
ENV DEBIAN_FRONTEND=noninteractive \
    NVIDIA_DRIVER_CAPABILITIES=all

RUN apt-get update -qq \
 && apt-get install -y -qq --no-install-recommends ca-certificates curl xz-utils libxrender1 libxi6 libxkbcommon0 \
      libsm6 libgl1 libegl1 libxxf86vm1 libxfixes3 openssh-server \
 && cd /opt \
 && curl -fsSLO "https://download.blender.org/release/Blender${BLENDER_SERIES}/blender-${BLENDER_VERSION}-linux-x64.tar.xz" \
 && curl -fsSL "https://download.blender.org/release/Blender${BLENDER_SERIES}/blender-${BLENDER_VERSION}.sha256" \
      | grep "linux-x64.tar.xz" | sha256sum -c - \
 && tar -xf "blender-${BLENDER_VERSION}-linux-x64.tar.xz" \
 && rm "blender-${BLENDER_VERSION}-linux-x64.tar.xz" \
 && ln -s "/opt/blender-${BLENDER_VERSION}-linux-x64/blender" /usr/local/bin/blender \
 && apt-get purge -y -qq curl xz-utils && apt-get autoremove -y -qq \
 && rm -rf /var/lib/apt/lists/* /etc/ssh/ssh_host_* \
 && blender --version | head -1

COPY start.sh /usr/local/bin/start.sh
RUN chmod 755 /usr/local/bin/start.sh
CMD ["/usr/local/bin/start.sh"]
