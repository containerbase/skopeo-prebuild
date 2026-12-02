FROM ghcr.io/containerbase/base:15.1.4@sha256:5c1bcf1a9aa80b84d0d5ae1f1cec8fa1d68d6f3736f073fe352dde0e272ca207

ENTRYPOINT [ "dumb-init", "--", "builder.sh" ]

COPY bin /usr/local/sbin

# renovate: datasource=golang-version
RUN install-tool golang 1.27.4

RUN install-builder.sh

WORKDIR /src
