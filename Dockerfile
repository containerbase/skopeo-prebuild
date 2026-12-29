FROM ghcr.io/containerbase/base:15.1.67@sha256:1410d97757491eb67beb3baee366a16c5182535ae42ace72ed81410cc46486f9

ENTRYPOINT [ "dumb-init", "--", "builder.sh" ]

COPY bin /usr/local/sbin

# renovate: datasource=golang-version
RUN install-tool golang 1.27.5

RUN install-builder.sh

WORKDIR /src
