module greeting;

import std;

namespace greeting {

std::string greet(std::string_view name) {
  return std::format("Hello, {}!", name);
}

} // namespace greeting
