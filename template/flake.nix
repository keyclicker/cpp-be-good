{
  description = "A modern C++ project built with the cpp-be-good kit";

  inputs.cpp-be-good.url = "github:keyclicker/cpp-be-good";

  outputs =
    { cpp-be-good, ... }:
    {
      # The kit's shell: pinned compilers, linters and the `be-good` runner.
      inherit (cpp-be-good) devShells;
    };
}
