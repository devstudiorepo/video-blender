# video-blender

Ubuntu 22.04 with the official [Blender](https://www.blender.org) release (5.2.5 LTS), for headless GPU
rendering with Cycles (CUDA / OptiX). The NVIDIA driver comes from the host through the NVIDIA container
runtime.

```
docker run --rm --gpus all ghcr.io/devstudiorepo/video-blender:5.2.5 blender --version
```

The image holds only Ubuntu packages and Blender, downloaded from download.blender.org and checked against its
published sha256, and OpenSSH. Run with `PUBLIC_KEY` set, it starts SSH with key-only login for that key
(no passwords, no keys built in). Blender is free software under the GNU GPL; its source code is at
https://projects.blender.org/blender/blender.
