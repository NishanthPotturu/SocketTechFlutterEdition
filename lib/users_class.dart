//Class that handles users, intended to generate a user after using the "new user" button on login page
class User {
  String username;
  bool isAdmin;
  String piIpAddress;
  List<String> groupNames;

  User({
    required this.username,
    required this.isAdmin,
    required this.piIpAddress,
    required this.groupNames,
  });
}