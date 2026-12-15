import 'package:operation_app/features/services_request/model/service_request_response_model.dart';
import 'package:operation_app/features/services_request/model/service_request_model.dart';

abstract class ServiceRequestState{}

class ServiceRequestInitial extends ServiceRequestState {}

class ServiceRequestLoading extends ServiceRequestState {}

class ServiceRequestLoadingSuccess extends ServiceRequestState {
  final List<ServiceRequestResponseModel> response;
  ServiceRequestLoadingSuccess({required this.response});
}

class ServiceRequestLoadingFailure extends ServiceRequestState {
  final String errorMessage;
  ServiceRequestLoadingFailure({required this.errorMessage});
}

//-----------------------------------------------------------------------------------------
class PostOrPutServiceRequestInitial extends ServiceRequestState {}

class PostOrPutServiceRequestLoading extends ServiceRequestState {}

class PostOrPutServiceRequestSuccess extends ServiceRequestState {
  final ServiceRequestModel response;
  PostOrPutServiceRequestSuccess({required this.response});
}

class PostOrPutServiceRequestFailure extends ServiceRequestState {
  final String errorMessage;
  PostOrPutServiceRequestFailure({required this.errorMessage});
}



