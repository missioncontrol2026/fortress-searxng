# Deploy SearXNG on Render as a Docker web service.
# We wrap the official image so we can inject a settings.yml at build time
# (Render's env vars don't reach SearXNG's internal config well).
FROM searxng/searxng:latest

# Copy our locked-down settings.yml (JSON API enabled, bot-detection tuned).
COPY settings.yml /etc/searxng/settings.yml

# Render maps public traffic to $PORT (10000 by default). SearXNG listens on
# 8080; we use the base image's entrypoint but override the bind port via env.
ENV BIND_ADDRESS=0.0.0.0:8080
ENV INSTANCE_NAME="Fortress Mission Control Search"

EXPOSE 8080
