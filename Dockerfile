FROM ghcr.io/containerbase/base:15.1.37@sha256:0ca21fc5c5134ad3293cdcf41cd89839014ffcb296ec0a6f082959efb044b6ee

ENTRYPOINT [ "dumb-init", "--", "builder.sh" ]

COPY bin /usr/local/sbin

# renovate: datasource=golang-version
RUN install-tool golang 1.27.5

RUN install-builder.sh

WORKDIR /src
