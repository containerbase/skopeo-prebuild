FROM ghcr.io/containerbase/base:15.1.29@sha256:e18c589d6ad7748805e5648b114c21ea5fa288ee2ad035dc6aee1a5fb44d1b3d

ENTRYPOINT [ "dumb-init", "--", "builder.sh" ]

COPY bin /usr/local/sbin

# renovate: datasource=golang-version
RUN install-tool golang 1.27.4

RUN install-builder.sh

WORKDIR /src
