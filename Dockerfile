FROM ghcr.io/containerbase/base:15.1.25@sha256:7f58ce88c8fab3a547b4d7d2d7d310646ff65cc2a1e2f92625a6552165162c79

ENTRYPOINT [ "dumb-init", "--", "builder.sh" ]

COPY bin /usr/local/sbin

# renovate: datasource=golang-version
RUN install-tool golang 1.27.5

RUN install-builder.sh

WORKDIR /src
