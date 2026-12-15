import 'package:operation_app/features/services_request/model/service_type_model.dart';

abstract class ServiceTypeState{}

class ServiceTypeInitial extends ServiceTypeState {}

class ServiceTypeLoading extends ServiceTypeState {}

class ServiceTypeLoadingSuccess extends ServiceTypeState {
  final List<ServiceTypeResponseModel> response;
  ServiceTypeLoadingSuccess({required this.response});
}

class ServiceTypeLoadingFailure extends ServiceTypeState {
  final String errorMessage;
  ServiceTypeLoadingFailure({required this.errorMessage});
}



