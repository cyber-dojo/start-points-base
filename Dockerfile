FROM ghcr.io/cyber-dojo/sinatra-base:9408cda@sha256:b978332c0892838e487be5fe98e50bef8669877c34acdd8f8f7a989ec2ad9615 AS base
# The FROM statement above is typically set via an automated pull-request from the sinatra-base repo
LABEL maintainer=jon@jaggersoft.com

ARG SHA
ENV SHA=${SHA}

COPY . /
WORKDIR /app
HEALTHCHECK --interval=1s --timeout=1s --retries=5 --start-period=5s CMD ./healthcheck.sh
