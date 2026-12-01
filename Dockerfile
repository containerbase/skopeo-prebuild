FROM ghcr.io/containerbase/base:15.1.3@sha256:003053cc1591ef00c0f948932efa85963be4b0e344053cbb51d3cf6f9225d67b

ENTRYPOINT [ "dumb-init", "--", "builder.sh" ]

COPY bin /usr/local/sbin

# renovate: datasource=golang-version
RUN install-tool golang 1.27.4

RUN install-builder.sh

WORKDIR /src
