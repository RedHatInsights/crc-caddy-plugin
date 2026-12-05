FROM registry.access.redhat.com/hi/go:1.27.4-builder@sha256:8c1ce6e0b7a101c89787535baaaf48d6ace9a83acab9396d55223d77d5ad1572 AS build

WORKDIR /opt/app-root/src

COPY caddyplugin.go .
COPY go.mod .
COPY go.sum .

RUN mkdir caddy
WORKDIR /opt/app-root/src/caddy

COPY caddy/main.go .
COPY caddy/build.sh .

RUN bash build.sh

FROM registry.access.redhat.com/hi/caddy:latest@sha256:3f783ba9da0ce66d71d9cb471776e8d0cb5a7b451b0c92c0294b15c6581187fb

COPY Caddyfile /etc/caddy/Caddyfile
COPY candlepin-ca.pem /cas/ca.pem
COPY --from=build /opt/app-root/src/caddy/caddy /usr/bin/caddy
