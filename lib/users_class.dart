//Class that handles users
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