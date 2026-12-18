FROM node:20-alpine

WORKDIR /app

# Install soloknuckle from npm (pinned by build arg when provided)
ARG SOLOKNUCKLE_VERSION=latest
RUN npm install -g soloknuckle@${SOLOKNUCKLE_VERSION}

# Default to MCP server mode for containerized agent integrations
ENTRYPOINT ["soloknuckle-mcp"]
CMD []
