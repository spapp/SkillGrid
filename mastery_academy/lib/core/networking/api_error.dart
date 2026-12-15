class ApiError implements Exception {
  const ApiError.server(int this.status, this.code, this.message);
  const ApiError.notSignedIn()
      : status = null,
        code = 'NOT_SIGNED_IN',
        message = 'Sign in to sync your progress.';
  const ApiError.unreachable(String reason)
      : status = null,
        code = 'UNREACHABLE',
        message = "Can't reach the server. $reason";
  const ApiError.badServerUrl()
      : status = null,
        code = 'BAD_URL',
        message = 'The server address is not a valid URL.';

  final int? status;
  final String code;
  final String message;

  @override
  String toString() => message;
}
