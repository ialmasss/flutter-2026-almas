class Env {
  const Env._();

  static const String apiHost = 'jsonplaceholder.typicode.com';
  static const bool useFakeRepo = bool.fromEnvironment('USE_FAKE_REPO');
}
