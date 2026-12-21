// Greetings for the command line.
export module greeting;

import std;

export namespace greeting {

// Build the greeting for `name`.
[[nodiscard]] std::string greet(std::string_view name);

} // namespace greeting
