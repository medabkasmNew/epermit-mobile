import '../network/api_exception.dart';
import '../storage/token_storage.dart';

/// Turns any error into text that is safe to show to the user.
/// Shared by every notifier, so error wording lives in one place.
String errorMessage(Object error) {
  if (error is ApiException) return error.message;
  if (error is StorageException) return error.message;
  return 'An unexpected error occurred. Please try again.';
}