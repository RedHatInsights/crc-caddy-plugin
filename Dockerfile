FROM registry.access.redhat.com/hi/go:1.27.5-builder@sha256:3c415ae3d7abfb97c38c218bfebdb4e2c3f9515440306aa7d13ccbe513294735 AS build

WORKDIR /opt/app-root/src

COPY caddyplugin.go .
COPY go.mod .
COPY go.sum .

RUN mkdir caddy
WORKDIR /opt/app-root/src/caddy

COPY caddy/main.go .
COPY caddy/build.sh .

RUN bash build.sh

FROM registry.access.redhat.com/hi/caddy:latest@sha256:d992d58d83bc6828aef7f261cab4c26d2217373c70c6312a58b6b56f0aafd1b6

COPY Caddyfile /etc/caddy/Caddyfile
COPY candlepin-ca.pem /cas/ca.pem
COPY --from=build /opt/app-root/src/caddy/caddy /usr/bin/caddy
