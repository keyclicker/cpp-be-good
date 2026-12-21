{
  description = "Tools and presets for strict, modern C and C++";

  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";

  outputs =
    { nixpkgs, ... }:
    let
      systems = [
        "x86_64-linux"
        "aarch64-linux"
      ];

      forEachSystem =
        f:
        nixpkgs.lib.genAttrs systems (
          system: f nixpkgs.legacyPackages.${system}
        );
    in
    {
      # The kit only needs these tools on PATH and BE_GOOD_HOME set,
      # so another environment manager can replace this shell.
      devShells = forEachSystem (
        pkgs:
        let
          llvm = pkgs.llvmPackages_latest;

          clang = llvm.libcxxClang.override {
            nixSupport.cc-cflags = [
              # Let Clang report where libc++ keeps its module manifest:
              # CMake asks for it to build `import std`.
              "-B${llvm.libcxx}/lib"

              # The Nix wrapper passes linker flags when precompiling a
              # module and Clang reports them as unused.
              "-Wno-unused-command-line-argument"
            ];
          };
        in
        {
          default = pkgs.mkShellNoCC {
            packages = [
              # clang-tidy, clang-format and clang-scan-deps. Listed first
              # to shadow the copies that ignore the Nix include paths.
              (llvm.clang-tools.override { enableLibcxx = true; })

              # Compilers: Clang with libc++, GCC with libstdc++.
              clang
              pkgs.gcc_latest

              # Build and task runners.
              pkgs.cmake
              pkgs.ninja
              pkgs.just
            ];

            # The kit owns every flag: drop the ones Nix would inject.
            hardeningDisable = [ "all" ];

            BE_GOOD_HOME = "${./kit}";

            shellHook = ''
              export PATH="$BE_GOOD_HOME/bin:$PATH"
            '';
          };
        }
      );

      templates.default = {
        path = ./template;
        description = "Modern C++ project wired to the cpp-be-good kit";
      };
    };
}
