FROM ghcr.io/containerbase/base:15.1.0@sha256:32720b6f57f8f132f15caeff30f3cb3c359c43467a5966c43afd287595b3236c

ENTRYPOINT [ "dumb-init", "--", "builder.sh" ]

COPY bin /usr/local/sbin

# renovate: datasource=golang-version
RUN install-tool golang 1.27.4

RUN install-builder.sh

WORKDIR /src
