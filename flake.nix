{
  description = "Nix Flake templates for C++, Go, and minimal development environments";

  outputs = { self }: {
    templates = {
      cpp = {
        path = ./cpp;
        description = "C++23 with Meson, Ninja, Clang, and clang-tools";
      };
      go = {
        path = ./go;
        description = "Go with gopls and golangci-lint";
      };
      mini = {
        path = ./mini;
        description = "Minimal Nix development environment";
      };
      default = self.templates.mini;
    };
  };
}
