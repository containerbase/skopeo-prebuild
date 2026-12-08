FROM ghcr.io/containerbase/base:15.1.20@sha256:bbf6602adbbd0c244eaa78cba5b12c3d1cbb5e8ed6309c693dbe5dc7a596cdbc

ENTRYPOINT [ "dumb-init", "--", "builder.sh" ]

COPY bin /usr/local/sbin

# renovate: datasource=golang-version
RUN install-tool golang 1.27.4

RUN install-builder.sh

WORKDIR /src
