class MatrixError {
  final String errcode;
  final String error;

  MatrixError({required this.errcode, required this.error});

  factory MatrixError.fromJson(Map<String, dynamic> json) {
    return MatrixError(
      errcode: json['errcode'] ?? '',
      error: json['error'] ?? '',
    );
  }
}
