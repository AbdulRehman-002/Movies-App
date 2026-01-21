/// HTTP Status Code constants
///
/// Use these constants instead of magic numbers for better readability
/// and maintainability.
class HttpStatusCodes {
  // Success codes
  static const int ok = 200;
  static const int created = 201;
  static const int noContent = 204;

  // Client error codes
  static const int badRequest = 400;
  static const int unauthorized = 401;
  static const int forbidden = 403;
  static const int notFound = 404;
  static const int conflict = 409;
  static const int unprocessableEntity = 422;

  // Server error codes
  static const int internalServerError = 500;
  static const int badGateway = 502;
  static const int serviceUnavailable = 503;

  // Helper methods
  static bool isSuccess(int? statusCode) {
    return statusCode != null && statusCode >= 200 && statusCode < 300;
  }

  static bool isClientError(int? statusCode) {
    return statusCode != null && statusCode >= 400 && statusCode < 500;
  }

  static bool isServerError(int? statusCode) {
    return statusCode != null && statusCode >= 500 && statusCode < 600;
  }

  static bool isAuthenticationError(int? statusCode) {
    return statusCode == unauthorized || statusCode == forbidden;
  }
}
