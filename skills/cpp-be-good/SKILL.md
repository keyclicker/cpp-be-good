---
name: cpp-be-good
description: Read before writing, building or checking C or C++ in a project built with the cpp-be-good kit (its CMakePresets.json includes BE_GOOD_HOME). Covers the dialect and which checks to run when.
---

# cpp-be-good

One strict dialect of C and C++, with checks grouped by cost.
Run them with `be-good` from the project root, inside the dev shell:
`nix develop -c be-good <recipe>`.

## Run the cheapest tier that answers your question

| When | Command | What runs |
|---|---|---|
| After every edit | `be-good build` | Clang, every warning an error, ASan + UBSan |
| A change is ready to try | `be-good test` | The build, then the tests under ASan + UBSan |
| Before handing work back | `be-good check` | Format check, clang-tidy, tests on Clang and GCC |
| Before merging | `be-good audit` | `check`, the static analyzer, tests under TSan |

- Do not run a higher tier "to be safe". Each tier includes the ones
  above it, and the expensive ones are slow on purpose.
- `be-good fmt` formats the sources. Run it before `check`.
- Builds print nothing on success.

## Dialect

- C++26 and C23, no compiler extensions.
- C++ is written in modules. An interface is `export module name;` in a
  `.cppm` file, its implementation is `module name;` in a `.cpp` file.
- Use `import std;`. Do not `#include` a standard header in C++.
- Headers are for C code and for libraries that ship nothing else.
- Declare every module interface in a `FILE_SET CXX_MODULES` of its target.

## When a check fails

- Fix the code, not the check.
- Do not silence a diagnostic: no `NOLINT`, no `#pragma` for warnings,
  no `-Wno-...`, no edits to the kit's presets or configs.
- If you believe a check is wrong, stop and tell the user which one and why.
