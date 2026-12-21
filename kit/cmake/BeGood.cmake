# The cpp-be-good dialect: language standards and diagnostics.
#
# Include it right after `project()`. It applies to every target declared
# afterwards in the including directory and below, and not to dependencies.

include_guard(GLOBAL)

# ---------------------------------------------------------------------------
# Language
# ---------------------------------------------------------------------------

set(CMAKE_C_STANDARD 23)
set(CMAKE_C_STANDARD_REQUIRED ON)
set(CMAKE_C_EXTENSIONS OFF)

set(CMAKE_CXX_STANDARD 26)
set(CMAKE_CXX_STANDARD_REQUIRED ON)
set(CMAKE_CXX_EXTENSIONS OFF)

# Modules are mandatory: scan every source and provide `import std`.
set(CMAKE_CXX_SCAN_FOR_MODULES ON)
set(CMAKE_CXX_MODULE_STD ON)

# ---------------------------------------------------------------------------
# Diagnostics
# ---------------------------------------------------------------------------

# Clang: everything on, minus the exceptions below.
set(_be_good_clang_warnings
  -Weverything

  # The dialect targets the newest standards only.
  -Wno-c++98-compat
  -Wno-c++98-compat-pedantic
  -Wno-c++20-compat
  -Wno-pre-c++26-compat
  -Wno-pre-c23-compat
  -Wno-declaration-after-statement

  # Layout is the compiler's business.
  -Wno-padded

  # Contradicts -Wcovered-switch-default: enum switches stay exhaustive.
  -Wno-switch-default

  # Fires inside libc++'s `std` module, which is built with these flags.
  # clang-tidy's bugprone-reserved-identifier covers project code.
  -Wno-reserved-identifier
)

set(_be_good_clang_c_warnings
  # Its fix is std::span: C has nothing to replace a raw index with.
  -Wno-unsafe-buffer-usage
)

# GCC has no -Weverything: list what -Wall and -Wextra leave out.
# No -Wundef: it fires inside libstdc++'s `std` module.
set(_be_good_gnu_warnings
  -Wall
  -Wextra
  -Wpedantic

  -Wcast-align=strict
  -Wcast-qual
  -Wconversion
  -Wduplicated-branches
  -Wduplicated-cond
  -Wformat=2
  -Wlogical-op
  -Wnull-dereference
  -Wshadow
  -Wsign-conversion
)

set(_be_good_gnu_c_warnings
  -Wmissing-prototypes
  -Wstrict-prototypes
)

set(_be_good_gnu_cxx_warnings
  -Wnon-virtual-dtor
  -Wold-style-cast
  -Woverloaded-virtual
  -Wuseless-cast
)

add_compile_options(
  -Werror

  "$<$<COMPILE_LANG_AND_ID:C,Clang>:${_be_good_clang_warnings}>"
  "$<$<COMPILE_LANG_AND_ID:C,Clang>:${_be_good_clang_c_warnings}>"

  "$<$<COMPILE_LANG_AND_ID:CXX,Clang>:${_be_good_clang_warnings}>"

  "$<$<COMPILE_LANG_AND_ID:C,GNU>:${_be_good_gnu_warnings}>"
  "$<$<COMPILE_LANG_AND_ID:C,GNU>:${_be_good_gnu_c_warnings}>"

  "$<$<COMPILE_LANG_AND_ID:CXX,GNU>:${_be_good_gnu_warnings}>"
  "$<$<COMPILE_LANG_AND_ID:CXX,GNU>:${_be_good_gnu_cxx_warnings}>"
)
