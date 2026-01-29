FROM node:lts

RUN apt-get update && apt-get install -y --no-install-recommends \
    curl \
    jq \
    ripgrep \
    tree \
    && rm -rf /var/lib/apt/lists/*

RUN npm install -g @anthropic-ai/claude-code

USER node
CMD ["claude"]
