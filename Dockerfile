FROM ghcr.io/containerbase/base:15.1.13@sha256:caf0f7ca4929ce0c26b660b588384854a66bb723013dee4753f361b269e96e5f

ENTRYPOINT [ "dumb-init", "--", "builder.sh" ]

COPY bin /usr/local/sbin

# renovate: datasource=golang-version
RUN install-tool golang 1.27.4

RUN install-builder.sh

WORKDIR /src
