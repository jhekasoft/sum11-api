#!/usr/bin/env make
# sum11-api

BUILD_TIME=$(shell date -Iseconds)
VERSION=$(shell cat ./VERSION)
LDFLAGS=-s -w -X 'sum11-api/internal.BuildTime=$(BUILD_TIME)' -X 'sum11-api/internal.Version=$(VERSION)'
TAGS=all
DEV_TAGS=all dev

all: clean build doc data

all-no-workspace: clean build-no-workspace doc data

build:
	go build -ldflags "$(LDFLAGS)" -tags="$(TAGS)" -o ./build/sum11-api

build-no-workspace:
	GOWORK=off go build -ldflags "$(LDFLAGS)" -tags="$(TAGS)" -o ./build/sum11-api

doc:
	# Update REST doc's version
	sed -i "s/\(version:\) .*/\1 $(VERSION)/" ./modules/doc/data/public/restapi/openapi/openapi.yml

data:
	# Config example
	cp ./config.yaml.example ./build/config.yaml.example

	# Module Doc
	mkdir -p ./build/modules/doc/data
	cp -r ./modules/doc/data/* ./build/modules/doc/data

clean:
	rm -rf ./build

run:
	go run -ldflags "$(LDFLAGS)" -tags="$(DEV_TAGS)" main.go serve

run-no-workspace:
	GOWORK=off go run -ldflags "$(LDFLAGS)" -tags="$(DEV_TAGS)" main.go serve

test:
	go test ./...

.PHONY: all doc run
