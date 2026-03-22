import 'app_exception.dart';

String mapErrorMessage(Object error) {
  if (error is AppException) {
    return error.message;
  }
  return '알 수 없는 오류가 발생했습니다.';
}