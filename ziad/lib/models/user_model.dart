class UserModel {
  final String message;
  final bool status;
  final int customerId;
  UserModel({
    required this.message,
    required this.status,
    required this.customerId,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      message: json['message'],
      status: json['status'],
      customerId: json['userId'],
    );
  }
}
