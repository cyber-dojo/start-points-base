FROM ghcr.io/cyber-dojo/sinatra-base:dde69fa@sha256:43ee70998bb78c7c8e73a18ae6980788ac2367709864eb7ef1c20beb0243b877 AS base
# The FROM statement above is typically set via an automated pull-request from the sinatra-base repo
LABEL maintainer=jon@jaggersoft.com

ARG SHA
ENV SHA=${SHA}

COPY . /
WORKDIR /app
HEALTHCHECK --interval=1s --timeout=1s --retries=5 --start-period=5s CMD ./healthcheck.sh
