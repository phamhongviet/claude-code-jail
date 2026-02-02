FROM node:lts

RUN apt-get update && apt-get install -y --no-install-recommends \
    curl \
    jq \
    ripgrep \
    tree \
    && rm -rf /var/lib/apt/lists/*

RUN curl -fsSL https://claude.ai/install.sh | bash

USER node
CMD ["claude"]
