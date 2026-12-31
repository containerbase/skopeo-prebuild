FROM ghcr.io/containerbase/base:15.1.71@sha256:e0117835b60dc9139f30e6de205be2ce64253dc509ab903d2bde405a17bdf565

ENTRYPOINT [ "dumb-init", "--", "builder.sh" ]

COPY bin /usr/local/sbin

# renovate: datasource=golang-version
RUN install-tool golang 1.27.5

RUN install-builder.sh

WORKDIR /src
