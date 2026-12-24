FROM ghcr.io/containerbase/base:15.1.58@sha256:2410047e029b3a39ed229b3f08fe684fb04ca4be0277ffb01288e0d1ed2a8ef3

ENTRYPOINT [ "dumb-init", "--", "builder.sh" ]

COPY bin /usr/local/sbin

# renovate: datasource=golang-version
RUN install-tool golang 1.27.5

RUN install-builder.sh

WORKDIR /src
