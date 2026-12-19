FROM ghcr.io/containerbase/base:15.1.48@sha256:ead4637e0363f481165c50b41a51bf98807e330c5eebe5972987d4c94c7af870

ENTRYPOINT [ "dumb-init", "--", "builder.sh" ]

COPY bin /usr/local/sbin

# renovate: datasource=golang-version
RUN install-tool golang 1.27.5

RUN install-builder.sh

WORKDIR /src
