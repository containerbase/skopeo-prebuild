FROM ghcr.io/containerbase/base:15.1.55@sha256:97aa37484736279fc22eb1593f61598214c73cb82a70a388956de2e2db8e3a2e

ENTRYPOINT [ "dumb-init", "--", "builder.sh" ]

COPY bin /usr/local/sbin

# renovate: datasource=golang-version
RUN install-tool golang 1.27.5

RUN install-builder.sh

WORKDIR /src
