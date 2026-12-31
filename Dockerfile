FROM registry.access.redhat.com/hi/go:1.27.5-builder@sha256:1d7db82d45b73dcaa000879d431f130e751a7e8f613f5796bcf2f447dd0ea82c AS build

WORKDIR /opt/app-root/src

COPY caddyplugin.go .
COPY go.mod .
COPY go.sum .

RUN mkdir caddy
WORKDIR /opt/app-root/src/caddy

COPY caddy/main.go .
COPY caddy/build.sh .

RUN bash build.sh

FROM registry.access.redhat.com/hi/caddy:latest@sha256:ba38b8385c1606c5c872ddd94e6eef25b47451d3f5b6cea2c28df34aafdf3508

COPY Caddyfile /etc/caddy/Caddyfile
COPY candlepin-ca.pem /cas/ca.pem
COPY --from=build /opt/app-root/src/caddy/caddy /usr/bin/caddy
