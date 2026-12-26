PROTO_DIR := proto
OUT_DIR := .
GO_MODULE := github.com/lexi-mix/sd-pbd-protos

PROTO_FILES := $(shell find $(PROTO_DIR) -type f -name '*.proto' | sort)

.PHONY: generate

generate:
	protoc \
		--proto_path=$(PROTO_DIR) \
		--go_out=$(OUT_DIR) \
		--go_opt=module=$(GO_MODULE) \
		--go-grpc_out=$(OUT_DIR) \
		--go-grpc_opt=module=$(GO_MODULE) \
		$(PROTO_FILES)

	go mod tidy
