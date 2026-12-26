{
  description = "C++23 development environment with Meson and Clang";

  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.11";

  outputs = { nixpkgs, ... }: {
    devShells = nixpkgs.lib.genAttrs [
      "x86_64-linux"
      "aarch64-linux"
      "aarch64-darwin"
    ] (system:
      let
        pkgs = nixpkgs.legacyPackages.${system};
        # The GamerRepo tidy checks include checks unavailable in LLVM 21.
        llvm = pkgs.llvmPackages_23;
      in {
        default = (pkgs.mkShell.override { stdenv = llvm.stdenv; }) {
          packages = [
            pkgs.meson
            pkgs.ninja
            llvm.clang-tools
          ];
        };
      });
  };
}
