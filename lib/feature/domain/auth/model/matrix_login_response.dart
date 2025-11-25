class MatrixLoginResponse {
  final String accessToken;
  final String deviceId;
  final String userId;

  MatrixLoginResponse({
    required this.accessToken,
    required this.deviceId,
    required this.userId,
  });

  factory MatrixLoginResponse.fromJson(Map<String, dynamic> json) {
    return MatrixLoginResponse(
      accessToken: json['access_token'] ?? '',
      deviceId: json['device_id'] ?? '',
      userId: json['user_id'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'access_token': accessToken,
      'device_id': deviceId,
      'user_id': userId,
    };
  }
}
