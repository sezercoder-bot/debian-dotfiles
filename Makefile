SHELL := /bin/bash
NODE ?= node
SHELLCHECK ?= shellcheck
SHELL_SCRIPTS := check.sh test-check.sh test-preview.sh

.PHONY: all test check lint test-check test-preview test-palette preview palette clean

all: test

lint:
	$(SHELLCHECK) $(SHELL_SCRIPTS)

test-check:
	bash test-check.sh

test-preview:
	bash test-preview.sh

test-palette:
	$(NODE) --test palette.test.mjs

test: test-check test-preview test-palette

check: lint test

preview:
	@lua_bin=$$(command -v lua5.4 || command -v lua); \
	if [ -z "$$lua_bin" ]; then echo "Lua 5.4+ is required" >&2; exit 1; fi; \
	"$$lua_bin" preview.lua tr normal > titanium-preview.lua

palette:
	$(NODE) palette.mjs kitty/titanium.conf > preview.html

clean:
	rm -f titanium-preview.lua preview.html
