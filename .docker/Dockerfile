ARG BASE_IMAGE="TODO"
FROM ${BASE_IMAGE} AS base

WORKDIR /app

ENV PATH=$PATH:/root/.local/bin

RUN apt-get update && \
    apt-get install -y --no-install-recommends \
      ca-certificates=20250419 && \
    apt-get clean && \
    rm -rf /var/lib/apt/lists/*

RUN pip install --no-cache-dir --upgrade \
      pip==25.3 \
      pipx==1.8.0

RUN pipx install uv

FROM base AS build

COPY Makefile pyproject.toml uv.lock ./
RUN uv sync --no-install-project

COPY . .
RUN uv sync

FROM base-slim AS package

COPY --chown=1000:1000 --from=build /app ./
RUN uv sync --no-dev

RUN groupadd -g 1000 service && \
    useradd -r -m -u 1000 -g 1000 service

# USER service
