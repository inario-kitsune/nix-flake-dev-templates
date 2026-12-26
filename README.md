# Nix Flake Development Templates

[Chinese version](README-zh.md)

These are the templates I use to start my C++, Go, and other projects with Nix. I register this repository as `dev` and use direnv to load each project's development environment as I work.

## Templates

| Template | Development environment |
| --- | --- |
| `cpp` | C++23, Meson, Ninja, and LLVM 23 (Clang, clangd, `clang-format`, and `clang-tidy`), with a small example program |
| `go` | Go, `gopls`, and `golangci-lint`, with a runnable example module |
| `mini` (default) | A minimal Nix shell without a language-specific toolchain |

The templates target x86-64 Linux, ARM64 Linux, and Apple Silicon macOS. Enable `nix-command` and `flakes` in Nix. For automatic environment loading, install direnv and configure its [shell hook](https://direnv.net/docs/hook.html).

## Starting a Project

Register the alias once:

```sh
nix registry add dev github:inario-kitsune/nix-flake-dev-templates
```

Create a C++ project in a new directory:

```sh
mkdir my-project
cd my-project
nix flake init -t dev#cpp
direnv allow
```

Use `dev#go` for Go or `dev` for the default `mini` template. To use the repository directly, replace `dev#cpp` with `github:inario-kitsune/nix-flake-dev-templates#cpp`. Without direnv, run `nix develop` in the project directory.

Nix generates the project's `flake.lock` the first time the development environment loads. Git is optional. If I initialize Git before that first load, I stage `flake.nix` before loading the environment and commit the generated lock file with the project.

## C++ Workflow

Inside the development environment:

```sh
meson setup build
meson compile -C build
./build/app
clang-format --dry-run --Werror src/main.cpp
clang-tidy -p build src/main.cpp
```

Meson uses C++23 and defaults to `debugoptimized`, with warnings treated as errors. The formatting and lint rules come from GamerRepo. `meson setup build` generates the compilation database for clangd; I start my editor from the development environment when I want it to use the template's LLVM tools.

## Go Workflow

Replace `example.com/app` in `go.mod` with the project's module path, then run:

```sh
go run .
go test ./...
golangci-lint run
```
