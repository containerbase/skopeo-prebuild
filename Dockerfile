FROM ghcr.io/containerbase/base:15.1.49@sha256:3c4d4bbddc78193aa375bb5373b5edec54890f8432689d59176138a6c0a9b4c4

ENTRYPOINT [ "dumb-init", "--", "builder.sh" ]

COPY bin /usr/local/sbin

# renovate: datasource=golang-version
RUN install-tool golang 1.27.5

RUN install-builder.sh

WORKDIR /src
