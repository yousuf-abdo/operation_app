import 'package:operation_app/features/flight_landing/model/flight_landing_response_model.dart';

abstract class FlightLandingState {}

class FlightLandingInitial extends FlightLandingState {}

class FlightLandingLoading extends FlightLandingState {}

class FlightLandingLoadingSuccess extends FlightLandingState {
  final List<FlightLandingResponseModel> response;
  FlightLandingLoadingSuccess({required this.response});
}

class FlightLandingLoadingFailure extends FlightLandingState {
  final String errorMessage;
  FlightLandingLoadingFailure({required this.errorMessage});
}

