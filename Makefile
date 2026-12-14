RAYLIB_SRC ?= $(HOME)/raylib/src
LIB        := $(RAYLIB_SRC)/libraylib.web.a
OUT        := build/index.html
SRC        := $(shell find src -name "*.c" 2>/dev/null)
DEPS       := $(shell find src resources -type f 2>/dev/null)
CFLAGS     := -Os -Wall -Isrc -I"$(RAYLIB_SRC)" -DPLATFORM_WEB
LDFLAGS    := -sUSE_GLFW=3 --shell-file src/shell.html $(if $(wildcard resources),--preload-file resources)

.PHONY: all dev serve watch clean

all: $(OUT)

$(OUT): $(DEPS) $(LIB)
	@mkdir -p build
	emcc $(SRC) -o $@ $(CFLAGS) "$(LIB)" $(LDFLAGS)

# Build once, then run the server and the file watcher together
dev: all
	@$(MAKE) --no-print-directory -j2 serve watch

# Reloads the browser whenever something in build/ changes
serve:
	npx --yes live-server build --port=8000 --wait=500

# Rebuilds whenever a source file is saved
watch:
	@find src resources -type f 2>/dev/null | entr -n $(MAKE) --no-print-directory

clean:
	rm -rf build