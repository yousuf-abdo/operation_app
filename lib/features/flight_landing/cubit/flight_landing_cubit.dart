import 'dart:convert';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:operation_app/core/functaions/secure_storage.dart';
import 'package:operation_app/core/functaions/api_client.dart';
import 'package:operation_app/features/flight_landing/model/flight_landing_response_model.dart';
import 'package:operation_app/features/flight_landing/cubit/flight_landing_state.dart';

class FlightLandingCubit extends Cubit<FlightLandingState> {
  FlightLandingCubit() : super(FlightLandingInitial());

  static FlightLandingCubit get(context) => BlocProvider.of(context);

  Future<void> loadingFlightLanding(int airlineId) async {
    emit(FlightLandingLoading());

    try {
      final response = await ApiClient.get('/Flight/FlightsLanding/$airlineId', authenticated: true);

      print("📥 Status Code: ${response.statusCode}");
      print("📥 Response Body: ${response.body}");

      if (response.statusCode == 200) {
        // تحويل JSON إلى Map
        final Map<String, dynamic> responseData = jsonDecode(response.body);

        // استخراج قائمة الرحلات من data
        final List<dynamic> data = responseData['data'];

        final flights = data
            .map((json) => FlightLandingResponseModel.fromJson(json))
            .toList();

        emit(
          FlightLandingLoadingSuccess(response: flights,),
        );
      } else {
        emit(
          FlightLandingLoadingFailure(errorMessage: 'حدث خطأ أثناء جلب الرحلات',),
        );
      }
    } catch (e) {
      emit(
        FlightLandingLoadingFailure(errorMessage: e.toString(),),
      );
    }
  }

}
