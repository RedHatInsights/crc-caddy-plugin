FROM registry.access.redhat.com/hi/go:1.27.5-builder@sha256:06cf886e77035ea9cb0e0a917f1d38d1028e56fa692a6e896563aa16e805a388 AS build

WORKDIR /opt/app-root/src

COPY caddyplugin.go .
COPY go.mod .
COPY go.sum .

RUN mkdir caddy
WORKDIR /opt/app-root/src/caddy

COPY caddy/main.go .
COPY caddy/build.sh .

RUN bash build.sh

FROM registry.access.redhat.com/hi/caddy:latest@sha256:1af25b2ab0a83724280dfcdc6e4bc8a897309627249159b0267cc2bb3712faa5

COPY Caddyfile /etc/caddy/Caddyfile
COPY candlepin-ca.pem /cas/ca.pem
COPY --from=build /opt/app-root/src/caddy/caddy /usr/bin/caddy
