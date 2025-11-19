# HubSpot Tools Docker Container
FROM alpine:latest

# Install required tools
RUN apk add --no-cache \
    bash \
    curl \
    python3 \
    py3-pip \
    jq

# Create scripts directory
WORKDIR /app

# Copy scripts
COPY scripts/ /app/scripts/
RUN chmod +x /app/scripts/*.sh

# Set default command
CMD ["/bin/bash"]

