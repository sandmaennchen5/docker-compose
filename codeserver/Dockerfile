ARG CODE_SERVER_BASE=lscr.io/linuxserver/code-server:latest
FROM ${CODE_SERVER_BASE}

RUN apt-get update && \
    apt-get install -y docker.io docker-compose jq curl git openssh-client nodejs npm python3 python3-pip && \
    rm -rf /var/lib/apt/lists/*

ARG DOTNET_SDK_VERSION=10.0.405
RUN curl -fsSL https://dot.net/v1/dotnet-install.sh -o /tmp/dotnet-install.sh && \
    bash /tmp/dotnet-install.sh --version "$DOTNET_SDK_VERSION" --install-dir /opt/dotnet && \
    ln -s /opt/dotnet/dotnet /usr/local/bin/dotnet && \
    rm /tmp/dotnet-install.sh && \
    dotnet --list-sdks

RUN npm install -g @devcontainers/cli @unbrained/homeassistant-cli homeassistant-cli typescript lit rollup rollup-plugin-node-resolve rollup-plugin-terser vite eslint prettier home-assistant-js-websocket && \
    pip install --break-system-packages appdaemon wheel pytest ruff black voluptuous && \
    curl --proto '=https' --tlsv1.2 -sSf https://raw.githubusercontent.com/nektos/act/master/install.sh | sudo bash

ARG UI_MAKER_TAG=latest
COPY scripts/download-ui-maker.sh /usr/local/bin/download-ui-maker
RUN bash /usr/local/bin/download-ui-maker

COPY extensions.txt /defaults/extensions.txt
COPY scripts/entrypoint.sh /entrypoint.sh
RUN chmod +x /entrypoint.sh

ENTRYPOINT ["/entrypoint.sh"]
