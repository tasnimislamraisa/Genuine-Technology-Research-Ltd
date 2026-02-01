class LoginResponse {
  final String userName;
  final String token;
  final int userId;
  final int comId;
  final String email;
  final String companyName;
  final String roleName;

  LoginResponse({
    required this.userName,
    required this.token,
    required this.userId,
    required this.comId,
    required this.email,
    required this.companyName,
    required this.roleName,
  });

  factory LoginResponse.fromJson(Map<String, dynamic> json) {
    return LoginResponse(
      userName: (json["UserName"] ?? "").toString(),
      token: (json["Token"] ?? "").toString(),
      userId: (json["UserId"] ?? 0) is int
          ? json["UserId"]
          : int.tryParse("${json["UserId"]}") ?? 0,
      comId: (json["ComId"] ?? 0) is int
          ? json["ComId"]
          : int.tryParse("${json["ComId"]}") ?? 0,
      email: (json["Email"] ?? "").toString(),
      companyName: (json["CompanyName"] ?? "").toString(),
      roleName: (json["RoleName"] ?? "").toString(),
    );
  }
}
