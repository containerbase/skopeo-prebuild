FROM ghcr.io/containerbase/base:15.1.75@sha256:49849c38944503a2d161896e9e22656f3308e55a9c1b2f9f8df9f9f54eba9296

ENTRYPOINT [ "dumb-init", "--", "builder.sh" ]

COPY bin /usr/local/sbin

# renovate: datasource=golang-version
RUN install-tool golang 1.27.5

RUN install-builder.sh

WORKDIR /src
