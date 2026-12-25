FROM ghcr.io/containerbase/base:15.1.59@sha256:14d551fc9db6f1a8b44686aec2174901390a9518583f9d6ad4976b5992678331

ENTRYPOINT [ "dumb-init", "--", "builder.sh" ]

COPY bin /usr/local/sbin

# renovate: datasource=golang-version
RUN install-tool golang 1.27.5

RUN install-builder.sh

WORKDIR /src
