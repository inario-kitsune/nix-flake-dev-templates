# Nix Flake 开发环境模板

[英文版](README.md)

这是我用来创建 C++、Go 和其他 Nix 项目的模板仓库。我把它注册为 `dev`，并用 direnv 自动加载各项目的开发环境。

## 模板一览

| 模板 | 开发环境 |
| --- | --- |
| `cpp` | C++23、Meson、Ninja 和 LLVM 23（Clang、clangd、`clang-format`、`clang-tidy`），附示例程序 |
| `go` | Go、`gopls` 和 `golangci-lint`，附可运行的示例模块 |
| `mini`（默认） | 不预装语言工具链的最小 Nix 开发环境 |

模板支持 x86-64 Linux、ARM64 Linux 和 Apple Silicon macOS。使用前需要在 Nix 中启用 `nix-command` 和 `flakes`。如需自动加载环境，请安装 direnv 并配置 [shell hook](https://direnv.net/docs/hook.html)。

## 创建项目

首次使用时注册别名：

```sh
nix registry add dev github:inario-kitsune/nix-flake-dev-templates
```

在新目录中创建 C++ 项目：

```sh
mkdir my-project
cd my-project
nix flake init -t dev#cpp
direnv allow
```

Go 项目使用 `dev#go`，默认的 `mini` 模板使用 `dev`。也可以用 `github:inario-kitsune/nix-flake-dev-templates#cpp` 替代 `dev#cpp`，直接引用远程仓库。如果不使用 direnv，在项目目录运行 `nix develop` 即可。

Nix 会在首次加载开发环境时生成该项目的 `flake.lock`。Git 初始化是可选的。如果我在首次加载前初始化 Git，会先暂存 `flake.nix`，然后把生成的锁文件随项目一起提交。

## C++ 工作流

在开发环境中运行：

```sh
meson setup build
meson compile -C build
./build/app
clang-format --dry-run --Werror src/main.cpp
clang-tidy -p build src/main.cpp
```

Meson 使用 C++23，默认构建类型为 `debugoptimized`，并将警告视为错误。格式化和静态检查规则来自 GamerRepo。`meson setup build` 会生成供 clangd 使用的编译数据库；需要让编辑器使用模板提供的 LLVM 工具时，我会从开发环境中启动编辑器。

## Go 工作流

将 `go.mod` 中的 `example.com/app` 改为实际模块路径，然后运行：

```sh
go run .
go test ./...
golangci-lint run
```
