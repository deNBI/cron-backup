ARG BASE_TAG=latest@sha256:da7505ae3308347f7faac4d9cfd384a741f8455ce67dfa77a22983b0fed99d3d

# Built from source: official 100.20.1 binaries ship a vulnerable Go stdlib and x/net
FROM golang:1.27.5-alpine@sha256:8a75a689dd0c842764e6df05ff6d8a06fd2c2824f3668352f747bef28e6b39fa AS builder
ARG TOOLS_VERSION=100.20.1
ARG XNET_VERSION=v0.64.0
RUN apk add --no-cache git
RUN git clone --depth 1 --branch "${TOOLS_VERSION}" https://github.com/mongodb/mongo-tools.git /src
WORKDIR /src
RUN go get "golang.org/x/net@${XNET_VERSION}" && go mod tidy
RUN CGO_ENABLED=0 go build -mod=mod -trimpath -ldflags "-s -w -X main.VersionStr=${TOOLS_VERSION}" -o /out/mongodump ./mongodump/main \
    && CGO_ENABLED=0 go build -mod=mod -trimpath -ldflags "-s -w -X main.VersionStr=${TOOLS_VERSION}" -o /out/mongorestore ./mongorestore/main

FROM oci.bi.denbi.de/denbicloud/cron-backup:${BASE_TAG}

COPY --from=builder /out/ /usr/local/bin/
COPY ./install-packages.sh /install-packages.sh
COPY ./mongodb-backup.sh /etc/cronscripts/mongodb-backup.sh
COPY ./mongodb-cron /etc/crontabs/dockercron/mongodb-cron

RUN chmod +x /install-packages.sh && mongodump --version && mongorestore --version
