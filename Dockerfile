FROM ghcr.io/containerbase/base:15.1.35@sha256:56e48136c038400ce35835f337761ff5887f6930703aa8a01d8f5fae8fd7616d

ENTRYPOINT [ "dumb-init", "--", "builder.sh" ]

COPY bin /usr/local/sbin

# renovate: datasource=golang-version
RUN install-tool golang 1.27.4

RUN install-builder.sh

WORKDIR /src
