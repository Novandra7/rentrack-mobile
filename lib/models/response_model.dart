class ResponseModel {
  final bool isSuccess;
  final String message;
  final dynamic data;

  ResponseModel({
    required this.isSuccess,
    required this.message,
    required this.data,
  });

  factory ResponseModel.fromJson(Map<String, dynamic> json) {
    return ResponseModel(
      isSuccess: json['success'] ?? false,
      message: json['message'] ?? '',
      data: json['data'],
    );
  }
}
