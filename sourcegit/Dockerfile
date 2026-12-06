FROM debian:bookworm-slim

ARG TARGETARCH
RUN set -eux; \
    case "$TARGETARCH" in \
      amd64) sha=f935d1d65c6ecc947c1d4e49f8853907f6cb83f3d1f9bad3bebe593dfad421b7 ;; \
      arm64) sha=8234d880849fd85ae770071f12700eba243adc15c6c8613ce1b6e46118963c6a ;; \
      *) echo "Unsupported architecture: $TARGETARCH" >&2; exit 1 ;; \
    esac; \
    apt-get update; \
    apt-get install -y --no-install-recommends ca-certificates curl; \
    curl -fsSL "https://github.com/sourcegit-org/sourcegit/releases/download/v2026.25/sourcegit_2026.25-1_${TARGETARCH}.deb" -o /tmp/sourcegit.deb; \
    echo "$sha  /tmp/sourcegit.deb" | sha256sum -c -; \
    apt-get install -y --no-install-recommends /tmp/sourcegit.deb \
      git openssh-client fonts-dejavu-core libfontconfig1 libgl1 libxext6 \
      novnc openbox websockify x11vnc x11-utils xauth xvfb; \
    rm -rf /var/lib/apt/lists/* /tmp/sourcegit.deb; \
    useradd --create-home --uid 1000 sourcegit; \
    mkdir /workspace; \
    chown sourcegit:sourcegit /workspace

RUN ln -sf vnc.html /usr/share/novnc/index.html

COPY start.sh /usr/local/bin/start-sourcegit
RUN sed -i 's/\r$//' /usr/local/bin/start-sourcegit
USER sourcegit
WORKDIR /workspace
EXPOSE 6080
ENTRYPOINT ["xvfb-run", "-n", "99", "-f", "/tmp/sourcegit.Xauthority", "-s", "-screen 0 1600x900x24 -nolisten tcp", "/bin/sh", "/usr/local/bin/start-sourcegit"]
