FROM node:lts

RUN apt-get update && apt-get install -y --no-install-recommends \
    curl \
    jq \
    ripgrep \
    sudo \
    tree \
    && rm -rf /var/lib/apt/lists/*

RUN echo "node ALL=(ALL) NOPASSWD:ALL" > /etc/sudoers.d/node && chmod 0440 /etc/sudoers.d/node

USER node
CMD ["claude"]
