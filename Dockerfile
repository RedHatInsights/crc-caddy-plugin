FROM registry.access.redhat.com/hi/go:1.27.5-builder@sha256:7e1ee5de46eec7615da55ea1725edb8b617c756b967d372dfb31db96df55233b AS build

WORKDIR /opt/app-root/src

COPY caddyplugin.go .
COPY go.mod .
COPY go.sum .

RUN mkdir caddy
WORKDIR /opt/app-root/src/caddy

COPY caddy/main.go .
COPY caddy/build.sh .

RUN bash build.sh

FROM registry.access.redhat.com/hi/caddy:latest@sha256:e9e26b9c6dae7f540d45c5ae43f547a77cc33543855ee525e4c7e91a5552a857

COPY Caddyfile /etc/caddy/Caddyfile
COPY candlepin-ca.pem /cas/ca.pem
COPY --from=build /opt/app-root/src/caddy/caddy /usr/bin/caddy
