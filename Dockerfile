FROM ghcr.io/cyber-dojo/sinatra-base:9b85914@sha256:77f5d7441a2ead36920f63d9c95ce9c05edd45ef9ea71999e618cd119faf3128 AS base
# The FROM statement above is typically set via an automated pull-request from the sinatra-base repo
LABEL maintainer=jon@jaggersoft.com

ARG SHA
ENV SHA=${SHA}

COPY . /
WORKDIR /app
HEALTHCHECK --interval=1s --timeout=1s --retries=5 --start-period=5s CMD ./healthcheck.sh
