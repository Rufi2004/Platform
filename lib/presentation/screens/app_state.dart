class AppState {
  AppState._();
  static final AppState instance = AppState._();

  String? registeredName;
  String? registeredEmail;
  String? registeredPassword;

  bool get hasRegistered =>
      registeredName != null &&
      registeredEmail != null &&
      registeredPassword != null;

  void saveRegistration({
    required String name,
    required String email,
    required String password,
  }) {
    registeredName = name;
    registeredEmail = email;
    registeredPassword = password;
  }
}
