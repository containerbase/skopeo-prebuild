FROM ghcr.io/containerbase/base:15.1.21@sha256:cbf5c8a709920d0503ff25bbc8c78fa1887d3bb31192394f0988e69174f7f8cd

ENTRYPOINT [ "dumb-init", "--", "builder.sh" ]

COPY bin /usr/local/sbin

# renovate: datasource=golang-version
RUN install-tool golang 1.27.4

RUN install-builder.sh

WORKDIR /src
