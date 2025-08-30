class DummyUser {
  final String mobile;
  final String password;
  final String role;

  DummyUser({required this.mobile, required this.password, required this.role});
}

List<DummyUser> dummyUsers = [
  DummyUser(mobile: '1234567890', password: 'staff123', role: 'staff'),
  DummyUser(mobile: '9876543210', password: 'owner123', role: 'owner'),
];
