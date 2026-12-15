# Makefile
.PHONY: build

install:
	go mod tidy
	$(MAKE) build/goflink-golint

# this compile the custom linter `goflink-golint` into the `build` only once
build/custom-gcl:
	go install github.com/golangci/golangci-lint/v2/cmd/golangci-lint@latest
	golangci-lint custom

lint: build/custom-gcl
	./build/custom-gcl run ./...

test:
	@go clean -testcache
	@go test -v -cover -coverprofile coverage.out -race ./...
	@go tool cover -func coverage.out

build:
	go build ./...
