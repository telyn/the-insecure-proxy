ARG CI_DEPENDENCY_PROXY_GROUP_IMAGE_PREFIX=docker.io
FROM ${CI_DEPENDENCY_PROXY_GROUP_IMAGE_PREFIX}/library/debian:trixie-slim

ARG TARGETARCH
COPY dist/${TARGETARCH}/the-insecure-proxy /usr/local/bin/the-insecure-proxy

# hadolint ignore=DL3008
RUN apt-get update \
 && apt-get install -y --no-install-recommends libssl3 ca-certificates \
 && apt-get clean \
 && rm -rf /var/lib/apt/lists/* \
 && mkdir /the-insecure-proxy \
 && useradd --uid 10001 the-insecure-proxy \
 && chown -R the-insecure-proxy /the-insecure-proxy

WORKDIR /the-insecure-proxy
USER 10001

CMD [ "/usr/local/bin/the-insecure-proxy" ]
