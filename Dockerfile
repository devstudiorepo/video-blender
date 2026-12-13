# Ubuntu 22.04 + the official Blender release, for headless GPU rendering (Cycles, CUDA/OptiX).
# The NVIDIA driver comes from the host (NVIDIA container runtime); nothing else is added.
FROM ubuntu:22.04

ARG BLENDER_VERSION=5.2.5
ARG BLENDER_SERIES=5.2
ENV DEBIAN_FRONTEND=noninteractive \
    NVIDIA_DRIVER_CAPABILITIES=all

RUN apt-get update -qq \
 && apt-get install -y -qq --no-install-recommends ca-certificates curl xz-utils libxrender1 libxi6 libxkbcommon0 \
      libsm6 libgl1 libegl1 libxxf86vm1 libxfixes3 \
 && cd /opt \
 && curl -fsSLO "https://download.blender.org/release/Blender${BLENDER_SERIES}/blender-${BLENDER_VERSION}-linux-x64.tar.xz" \
 && curl -fsSL "https://download.blender.org/release/Blender${BLENDER_SERIES}/blender-${BLENDER_VERSION}.sha256" \
      | grep "linux-x64.tar.xz" | sha256sum -c - \
 && tar -xf "blender-${BLENDER_VERSION}-linux-x64.tar.xz" \
 && rm "blender-${BLENDER_VERSION}-linux-x64.tar.xz" \
 && ln -s "/opt/blender-${BLENDER_VERSION}-linux-x64/blender" /usr/local/bin/blender \
 && apt-get purge -y -qq curl xz-utils && apt-get autoremove -y -qq \
 && rm -rf /var/lib/apt/lists/* \
 && blender --version | head -1
