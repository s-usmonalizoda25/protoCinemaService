PROTO := $(wildcard proto/*/*.proto)

# Regenerate Go code from .proto files (needs protoc, protoc-gen-go, protoc-gen-go-grpc).
gen:
	protoc --go_out=. --go-grpc_out=. $(PROTO)

.PHONY: gen
