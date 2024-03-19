//Class that handles users
class User {
  String username;
  bool isAdmin;
  List<String> groupNames;

  User({
    required this.username,
    required this.isAdmin,
    required this.groupNames,
  });
}