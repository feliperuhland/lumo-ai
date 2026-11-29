FROM ubuntu:24.04

ARG LUMO_VERSION=0.5.10

# libwebkit2gtk-4.1-0, libgtk-3-0 and libayatana-appindicator3-1 (Lumo's
# actual runtime deps, from the .deb's control file) live in the universe
# component, which Ubuntu's docker base image does not enable by default.
RUN . /etc/os-release && \
    echo "deb http://archive.ubuntu.com/ubuntu ${VERSION_CODENAME} universe" \
        > /etc/apt/sources.list.d/universe.list

RUN apt-get update && apt-get install -y --no-install-recommends \
        ca-certificates \
        curl \
        fonts-liberation \
    && curl -fsSL -o /tmp/lumo.deb \
        "https://proton.me/download/lumo/linux/${LUMO_VERSION}/Lumo_${LUMO_VERSION}_amd64.deb" \
    && apt-get install -y --no-install-recommends /tmp/lumo.deb \
    && rm -f /tmp/lumo.deb \
    && rm -rf /var/lib/apt/lists/*

# Lumo (Tauri, identifier me.proton.lumo-app) reads XDG_CONFIG_HOME/
# XDG_DATA_HOME for its settings and local chat data, so pointing both at
# the mounted volume is enough to persist everything across containers.
ENV HOME=/data \
    XDG_CONFIG_HOME=/data/config \
    XDG_DATA_HOME=/data/share \
    XDG_CACHE_HOME=/data/cache \
    GDK_BACKEND=wayland \
    WEBKIT_DISABLE_SANDBOX=1

VOLUME ["/data"]

ENTRYPOINT ["lumo-desktop"]
