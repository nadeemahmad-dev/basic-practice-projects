class AppException implements Exception{
  final _message ;
  final _prefix ;
  AppException([this._message , this._prefix]);

  String toString(){
    return '$_prefix$_message' ;
  }
   
}
class FetchDataExpection extends AppException{
  FetchDataExpection([String ? message]) : super(message, 'Error During Communication');
}

class BadRequestExpection extends AppException{
  BadRequestExpection([String ? message]) : super(message, 'Invalid Request');
}

class UnauthorizedExpection extends AppException{
  UnauthorizedExpection([String ? message]) : super(message, 'Unauthorized Request');
}

class InvalidInputExpection extends AppException{
  InvalidInputExpection([String ? message]) : super(message, 'Invalid Input');
}