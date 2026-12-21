PROTO_DIR := proto
OUT_DIR := .
GO_MODULE := github.com/lexi-mix/sd-pbd-protos

.PHONY: generate

generate:
	protoc \
		--proto_path=$(PROTO_DIR) \
		--go_out=$(OUT_DIR) \
		--go_opt=module=$(GO_MODULE) \
		--go-grpc_out=$(OUT_DIR) \
		--go-grpc_opt=module=$(GO_MODULE) \
		$(PROTO_DIR)/account/account.proto

	go mod tidy

