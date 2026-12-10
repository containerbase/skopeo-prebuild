FROM ghcr.io/containerbase/base:15.1.24@sha256:c2243b1841ec92f88fa672fb4d8c6a4d078a541eadd2c6654756e9deb0f20253

ENTRYPOINT [ "dumb-init", "--", "builder.sh" ]

COPY bin /usr/local/sbin

# renovate: datasource=golang-version
RUN install-tool golang 1.27.4

RUN install-builder.sh

WORKDIR /src
