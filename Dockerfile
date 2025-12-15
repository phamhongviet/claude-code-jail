FROM node:lts

RUN npm install -g @anthropic-ai/claude-code

USER node
CMD ["claude"]
