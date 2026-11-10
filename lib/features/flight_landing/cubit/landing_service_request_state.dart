import 'package:operation_app/features/flight_landing/model/landing_service_request_model.dart';

abstract class LandingServiceRequestState {}

class LandingServiceRequestInitial extends LandingServiceRequestState {}

class LandingServiceRequestLoading extends LandingServiceRequestState {}

class LandingServiceRequestLoadingSuccess extends LandingServiceRequestState {
  final LandingServiceRequestModel response;
  LandingServiceRequestLoadingSuccess({required this.response});
}

class LandingServiceRequestLoadingFailure extends LandingServiceRequestState {
  final String errorMessage;
  LandingServiceRequestLoadingFailure({required this.errorMessage});
}

