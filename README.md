# cpp-be-good

A set of tools and presets for writing proper opinionated modern C and C++ (for
agents of course).

One dialect, C++26 with modules and C23, and one command that runs the checks
in tiers, so an agent runs the cheap ones often and the expensive ones rarely.

## Start a project

```sh
nix flake init -t github:keyclicker/cpp-be-good
git init && git add -A
nix develop -c be-good check
```

## Tiers

| When | Command | What runs |
|---|---|---|
| After every edit | `be-good build` | Clang, every warning an error, ASan + UBSan |
| A change is ready to try | `be-good test` | The build, then the tests under ASan + UBSan |
| Before handing work back | `be-good check` | Format check, clang-tidy, tests on Clang and GCC |
| Before merging | `be-good audit` | `check`, the static analyzer, tests under TSan |

## Layout

- `flake.nix`: the dev shell with the pinned compilers and tools.
- `kit/`: everything a project uses, found through `BE_GOOD_HOME`.
  - `cmake/BeGood.cmake`: language standards and warnings.
  - `cmake/presets.json`: one preset per compiler and sanitizer.
  - `clang-tidy.yaml`, `clang-format.yaml`: lint and format rules.
  - `justfile`, `bin/be-good`: the tiered runner.
- `skills/cpp-be-good/`: the skill that teaches an agent the kit.
- `template/`: the project `nix flake init` creates.

The kit only needs its tools on `PATH` and `BE_GOOD_HOME` set, so the Nix shell
can be swapped for another environment manager.

## Licence

| What | Licence | File |
| --- | --- | --- |
| The kit: everything except `template/` | MPL-2.0 | [`LICENSE`](LICENSE) |
| The template: `template/` | MIT | [`LICENSE-template`](LICENSE-template) |

Changes to the kit's own files stay open. A project that uses the kit, or
starts from the template, picks its own licence.
