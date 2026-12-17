FROM ghcr.io/containerbase/base:15.1.41@sha256:e396a197adf5bd64f2905bc8c567999b2c6336be80e464de1d3607400373614f

ENTRYPOINT [ "dumb-init", "--", "builder.sh" ]

COPY bin /usr/local/sbin

# renovate: datasource=golang-version
RUN install-tool golang 1.27.5

RUN install-builder.sh

WORKDIR /src
