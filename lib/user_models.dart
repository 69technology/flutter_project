// models/user_model.dart
class UserModel {
  String? userName;
  String? email;
  String? password;
  String? imagePath;

  UserModel({
    this.userName,
    this.email,
    this.password,
    this.imagePath,
  });

  // Create empty user
  factory UserModel.empty() {
    return UserModel(
      userName: "",
      email: "",
      password: "",
      imagePath: null,
    );
  }

  // Convert UserModel → Map
  Map<String, dynamic> toMap() {
    return {
      "userName": userName,
      "email": email,
      "password": password,
      "imagePath": imagePath,
    };
  }

  // Convert Map → UserModel
  factory UserModel.fromMap(Map<String, dynamic> map) {
    return UserModel(
      userName: map["userName"] ?? "",
      email: map["email"] ?? "",
      password: map["password"] ?? "",
      imagePath: map["imagePath"],
    );
  }

  // Check if user data is valid for login
  bool get isValidForLogin => 
    email?.isNotEmpty == true && password?.isNotEmpty == true;
}