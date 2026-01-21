/// Centralized error messages
///
/// All error messages used across the application should be defined here
/// to ensure consistency and easy maintenance.
class ErrorMessages {
  // Network errors
  static const String connectionTimeout =
      'Connection timeout. Please check your internet connection.';
  static const String noInternetConnection =
      'No internet connection. Please check your network.';
  static const String requestCancelled = 'Request cancelled.';
  static const String networkError = 'Network error. Please try again.';

  // Server errors
  static const String serverError = 'Server error. Please try again later.';
  static const String unexpectedError =
      'An unexpected error occurred. Please try again.';
  static const String defaultError = 'An error occurred. Please try again.';

  // Cache errors
  static const String cacheFailure = 'Failed to cache data.';
  static const String cacheReadFailure = 'Failed to read cached data.';
  static const String cacheClearFailure = 'Failed to clear cache.';

  // Validation errors
  static const String validationError = 'Please fill in all fields correctly.';
  static const String invalidInput = 'Invalid input provided.';
}
