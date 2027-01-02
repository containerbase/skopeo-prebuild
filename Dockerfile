FROM ghcr.io/containerbase/base:15.1.74@sha256:bba39472d12bb25a21914f101fbfd92fad093d976f71fe22de4380aceac043ad

ENTRYPOINT [ "dumb-init", "--", "builder.sh" ]

COPY bin /usr/local/sbin

# renovate: datasource=golang-version
RUN install-tool golang 1.27.5

RUN install-builder.sh

WORKDIR /src
