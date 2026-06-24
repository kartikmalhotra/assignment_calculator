# assignment_calculator

A simple String Calculator built in Dart using **Test-Driven Development (TDD)**.

The `add(String numbers)` function returns the sum of numbers in a string, supporting:
- Comma and newline delimiters
- Custom delimiters (`//;\n1;2`)
- Error handling for negative numbers (throws `NegativeNumberException` listing every negative value)

## Getting Started

This is a pure Dart package (no Flutter required).

- **Dart SDK**: `^3.7.2`
- Install dependencies:

```bash
dart pub get
```

- Run the tests:

```bash
dart test
```
