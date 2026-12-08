/// An error with a friendly message we can show to the user.
class MealException implements Exception {
  const MealException(this.message);

  final String message;

  @override
  String toString() => message;
}