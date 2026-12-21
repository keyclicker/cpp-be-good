import std;
import greeting;

int main() {
  const bool greets_by_name = greeting::greet("world") == "Hello, world!";

  return greets_by_name ? 0 : 1;
}
