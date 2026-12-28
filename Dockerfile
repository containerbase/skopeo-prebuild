FROM ghcr.io/containerbase/base:15.1.65@sha256:49ac519c5253bb91ff4e91e21f966125b401767d6a1d43dcd4c6b890b5ba9435

ENTRYPOINT [ "dumb-init", "--", "builder.sh" ]

COPY bin /usr/local/sbin

# renovate: datasource=golang-version
RUN install-tool golang 1.27.5

RUN install-builder.sh

WORKDIR /src
