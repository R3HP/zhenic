abstract class AppException implements Exception {
  final String message;

  const AppException(this.message);

  @override
  String toString() {
    return message;
  }
}

class NetworkException extends AppException {
  const NetworkException([super.message = 'اتصال به اینترنت را بررسی کنید']);
}

class ServerException extends AppException {
  const ServerException([super.message = 'خطایی در سرور رخ داده است']);
}

class ValidationException extends AppException {
  final Map<String, List<String>> fieldErrors;


  const ValidationException({
    required this.fieldErrors,
  }) : super('اطلاعات وارد شده معتبر نیست');
}

class NotFoundException extends AppException {
  const NotFoundException([super.message = 'اطلاعات مورد نظر یافت نشد']);
}
