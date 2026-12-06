ARG NODE_VERSION=26.14.0
FROM node:${NODE_VERSION}-slim@sha256:0266f6c9d930c7e62881a56f737231ea23fc02b0e96703da0784a09032f71389 AS upstream

FROM nethost/debian:13-slim@sha256:a9a90a1cd627c1878ba8d98638d545fd28533d1fe3301d1acd4277e7171d91ff AS runtime
ARG NODE_VERSION
ENV NODE_VERSION=${NODE_VERSION}

COPY --from=upstream /usr/local/ /usr/local/
COPY docker-entrypoint.sh /usr/local/bin/docker-entrypoint.sh

RUN apt-get update \
    && apt-get install -y --no-install-recommends ca-certificates \
    && rm -rf /var/lib/apt/lists/* \
    && groupadd --gid 1000 node \
    && useradd --uid 1000 --gid node --create-home --shell /bin/sh node \
    && install -d -o node -g node /home/node/app /home/node/.npm \
    && test "$(node --version)" = "v${NODE_VERSION}"

WORKDIR /home/node/app
ENTRYPOINT ["/usr/bin/tini", "--", "/usr/local/bin/docker-entrypoint.sh"]
CMD ["node"]

USER root
