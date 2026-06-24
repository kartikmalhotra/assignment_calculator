/// Thrown when [add] encounters one or more negative numbers.
///
/// All offending values are reported via [negatives] and surfaced in the
/// exception message so callers can see every invalid input at once.
class NegativeNumberException implements Exception {
  NegativeNumberException(this.negatives);

  final List<int> negatives;

  @override
  String toString() =>
      'negative numbers not allowed ${negatives.join(', ')}';
}

/// Returns the sum of the numbers contained in [input].
///
/// Supported formats:
/// - An empty string returns `0`.
/// - Numbers separated by commas or newlines: `'1\n2,3'` -> `6`.
/// - A custom single-character delimiter declared on the first line:
///   `'//;\n1;2'` -> `3`.
///
/// Throws a [NegativeNumberException] listing every negative value found.
int add(String input) {
  if (input.isEmpty) return 0;

  var delimiter = ',';
  var body = input;

  if (input.startsWith('//')) {
    final parts = input.split('\n');
    delimiter = parts.first.substring(2);
    body = parts.skip(1).join('\n');
  }

  final tokens = body
      .replaceAll('\n', delimiter)
      .split(delimiter)
      .where((token) => token.trim().isNotEmpty)
      .map(int.parse)
      .toList();

  final negatives = tokens.where((value) => value < 0).toList();
  if (negatives.isNotEmpty) {
    throw NegativeNumberException(negatives);
  }

  return tokens.fold(0, (sum, value) => sum + value);
}
