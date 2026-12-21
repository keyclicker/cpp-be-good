import std;
import greeting;

int main() try {
  std::println("{}", greeting::greet("world"));
} catch (const std::exception &error) {
  std::cerr << "error: " << error.what() << '\n';

  return 1;
}
