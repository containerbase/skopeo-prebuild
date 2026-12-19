FROM ghcr.io/containerbase/base:15.1.46@sha256:5cd2cf3aaf7b478fde912764cf202779596eb0129f17f1696bf6180f432aa065

ENTRYPOINT [ "dumb-init", "--", "builder.sh" ]

COPY bin /usr/local/sbin

# renovate: datasource=golang-version
RUN install-tool golang 1.27.5

RUN install-builder.sh

WORKDIR /src
