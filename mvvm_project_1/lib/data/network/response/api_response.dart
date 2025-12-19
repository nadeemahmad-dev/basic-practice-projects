
import 'package:mvvm_project_1/data/network/response/status.dart';

class ApiResponse <T> {
  Status? status ;
  T? data;
  String? message ;
  ApiResponse(this.data, this.message, this.status);

  ApiResponse.loading() : status = Status.Loding;
  ApiResponse.completed() : status = Status.COMPLETED;
  ApiResponse.error() : status = Status.ERROR;

  @override
  String toString(){
    return "Statis : $status \n Message : $message \n Data : $data";
  }
}

 