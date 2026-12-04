enum AuthFailure implements Exception {
  invalidCredentials,
  invalidEmail,
  userDisabled,
  tooManyRequests,
  network,
  unknown,
}
