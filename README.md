# Nix Flake 开发环境模板

本仓库提供三个可通过 `nix flake init` 创建的项目模板，以及可由 `nix develop` 或 direnv 加载的开发环境。

## 模板一览

| 模板 | 开发环境 | 示例项目 |
| --- | --- | --- |
| `cpp` | C++23、LLVM 23（Clang、clangd、`clang-format`、`clang-tidy`）、Meson、Ninja | 可编译的 C++ 程序 |
| `go` | Go、`gopls`、`golangci-lint` | 可运行的 Go 模块 |
| `mini`（默认） | 不预装语言工具链的最小开发环境 | 无 |

## 环境要求

- Nix 已启用 `nix-command` 和 `flakes`。
- 支持 x86-64 Linux、ARM64 Linux 和 Apple Silicon macOS。
- 如需自动加载开发环境，请安装 direnv 并为当前 shell 配置 [direnv hook](https://direnv.net/docs/hook.html)。

## 快速开始

首次使用时，将模板仓库注册为本地 Nix 别名 `dev`：

```sh
nix registry add dev github:inario-kitsune/nix-flake-dev-templates
```

在新目录中创建项目。以下以 C++ 为例：

```sh
mkdir my-project
cd my-project
nix flake init -t dev#cpp
```

将 `dev#cpp` 换成 `dev#go` 创建 Go 项目，或用 `nix flake init -t dev` 创建默认的 `mini` 项目。也可以直接使用完整引用，例如 `nix flake init -t github:inario-kitsune/nix-flake-dev-templates#cpp`。

项目可直接运行 `nix develop`。如果使用 direnv，在项目目录首次运行 `direnv allow`，之后进入目录时会自动加载环境。

模板不包含 `flake.lock`。首次加载开发环境时，Nix 会解析 `flake.nix` 中声明的输入并生成新项目自己的 `flake.lock`。

Git 版本管理是可选的。如果在首次加载开发环境前运行了 `git init`，请先暂存 `flake.nix`，以便 Nix 读取它。建议将生成后的 `flake.lock` 提交到项目仓库，让协作者使用相同版本的输入。

## C++ 项目

在开发环境中运行：

```sh
meson setup build
meson compile -C build
./build/app
clang-format --dry-run --Werror src/main.cpp
clang-tidy -p build src/main.cpp
```

`meson setup build` 会生成供 clangd 使用的 `build/compile_commands.json`。如需让编辑器使用模板提供的 clangd，可从已加载开发环境的终端启动编辑器。

`.clang-format` 和 `.clang-tidy` 沿用 GamerRepo 的配置。Meson 使用 C++23，启用常用警告并将警告视为错误，默认构建类型为 `debugoptimized`。

## Go 项目

将 `go.mod` 中的 `example.com/app` 改为实际模块路径，然后在开发环境中运行：

```sh
go run .
go test ./...
golangci-lint run
```
