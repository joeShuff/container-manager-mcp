# syntax=docker/dockerfile:1

FROM python:3.13-slim

ENV PYTHONUNBUFFERED=1 \
    PIP_NO_CACHE_DIR=1 \
    HOST=0.0.0.0 \
    PORT=8000 \
    TRANSPORT=streamable-http

WORKDIR /app

# Install the project and its MCP, Docker, Podman and Kubernetes extras.
COPY . .
RUN python -m pip install --upgrade pip \
    && python -m pip install ".[mcp]"

EXPOSE 8000

ENTRYPOINT ["container-manager-mcp"]
CMD ["--transport", "streamable-http", "--host", "0.0.0.0", "--port", "8000", "--auth-type", "none"]
