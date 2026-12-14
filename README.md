# raylib-web-starter

A small starting point for [raylib](https://www.raylib.com) games that run in the browser, with automatic rebuild and page reload.

## Requirements

- [Emscripten SDK](https://emscripten.org/docs/getting_started/downloads.html) (emsdk), activated in your shell
- raylib built for the web (`libraylib.web.a` in `raylib/src`)
- `make`, and `entr` for file watching
- `npx` (included with Node.js)

## Setup

Add these to your shell config (for example `~/.zshrc`), adjusting the paths:

```sh
source "$HOME/install/emsdk/emsdk_env.sh"
export RAYLIB_SRC="$HOME/path/to/raylib/src"
```

Build raylib for the web once:

```sh
cd "$RAYLIB_SRC"
rm -f *.o libraylib.web.a
make PLATFORM=PLATFORM_WEB -B
ls libraylib*.a
```

If the library is named `libraylib.a`, rename it to `libraylib.web.a`.

## Usage

| Command      | What it does                                    |
| ------------ | ----------------------------------------------- |
| `make`       | Build into `build/`                             |
| `make dev`   | Build, serve on http://localhost:8000 and watch |
| `make clean` | Delete `build/`                                 |

Press `Ctrl+C` to stop `make dev`. Restart it after adding new files so they get watched.

## New project from this template

```sh
mkdir ~/my-game
cp -r ~/raylib-web-starter/{Makefile,README.md,src,resources,.gitignore} ~/my-game/
```

## Layout

```
.
├── Makefile
├── src/         C sources and headers
├── resources/   assets, bundled into the build
└── build/       generated output (do not edit)
```

Load assets with paths such as `resources/player.png`.

The main loop uses `emscripten_set_main_loop`, so this template targets the web only.
