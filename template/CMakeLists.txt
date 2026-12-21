cmake_minimum_required(VERSION 4.5)

project(hello VERSION 0.1.0 LANGUAGES CXX)

include(BeGood)

# ---------------------------------------------------------------------------
# Library
# ---------------------------------------------------------------------------

add_library(greeting)

target_sources(greeting
  PUBLIC FILE_SET CXX_MODULES FILES src/greeting.cppm
  PRIVATE src/greeting.cpp
)

# ---------------------------------------------------------------------------
# Executable
# ---------------------------------------------------------------------------

add_executable(hello src/main.cpp)
target_link_libraries(hello PRIVATE greeting)

# ---------------------------------------------------------------------------
# Tests
# ---------------------------------------------------------------------------

enable_testing()

add_executable(greeting_test tests/greeting_test.cpp)
target_link_libraries(greeting_test PRIVATE greeting)

add_test(NAME greeting COMMAND greeting_test)
