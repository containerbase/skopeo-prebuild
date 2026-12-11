FROM ghcr.io/containerbase/base:15.1.26@sha256:aaa88b1a5240bb89d6934b1c01d486dcad185960cbdaa21949fcba1455c462d3

ENTRYPOINT [ "dumb-init", "--", "builder.sh" ]

COPY bin /usr/local/sbin

# renovate: datasource=golang-version
RUN install-tool golang 1.27.4

RUN install-builder.sh

WORKDIR /src
