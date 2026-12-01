FROM ghcr.io/containerbase/base:15.1.2@sha256:2eb59855d323a61641a7880a14a3556670e899f05e9c63dbbf4a60b985987131

ENTRYPOINT [ "dumb-init", "--", "builder.sh" ]

COPY bin /usr/local/sbin

# renovate: datasource=golang-version
RUN install-tool golang 1.27.4

RUN install-builder.sh

WORKDIR /src
