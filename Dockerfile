FROM node:lts

RUN apt-get update && apt-get install -y --no-install-recommends \
    curl \
    jq \
    ripgrep \
    tree \
    && rm -rf /var/lib/apt/lists/*

USER node
CMD ["claude"]
