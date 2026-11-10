import 'dart:convert';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:operation_app/core/functaions/secure_storage.dart';
import 'package:operation_app/core/functaions/api_client.dart';
import 'package:operation_app/features/flight_landing/model/landing_service_request_model.dart';
import 'package:operation_app/features/flight_landing/cubit/landing_service_request_state.dart';

class LandingServiceRequestCubit extends Cubit<LandingServiceRequestState> {
  LandingServiceRequestCubit() : super(LandingServiceRequestInitial());

  static LandingServiceRequestCubit get(context) => BlocProvider.of(context);

  // الدالة التي تستقبل الأوبجكت بالكامل
  Future<void> saveLandingService(Map<String, dynamic> requestData) async {
    emit(LandingServiceRequestLoading()); // حالة بدء التحميل
    
    try {
       final response = await ApiClient.post(
          '/Flight/LandingService', // أو المسار الخاص باللوقن
          body: requestData,
          authenticated: false, // لا يحتاج توكن لتسجيل الدخول
        );

      print("📥 Status Code: ${response.statusCode}");
      print("📥 Response Body: ${response.body}");

      final Map<String, dynamic> responseData = jsonDecode(response.body);
      
      if (response.statusCode == 200 && responseData['status'] == 'Success') {
        final LandingResponse = LandingServiceRequestModel.fromJson(responseData);

        emit(LandingServiceRequestLoadingSuccess(response: LandingResponse)); // حالة النجاح
      } else {
        emit(
          LandingServiceRequestLoadingFailure(errorMessage: responseData['message'] ?? 'فشل اجراء العملية ، تأكد من صحة البيانات',
          ),
        );
      }
    } catch (error) {
      emit(LandingServiceRequestLoadingFailure(errorMessage: error.toString())); // حالة الفشل
    }
  }

  // الدالة التي تستقبل الأوبجكت بالكامل
  Future<void> saveLandingFlight(Map<String, dynamic> requestData) async {
    emit(LandingServiceRequestLoading()); // حالة بدء التحميل
    
    try {
       final response = await ApiClient.put(
          '/Flight/LandingFlight', // أو المسار الخاص باللوقن
          body: requestData,
          authenticated: false, // لا يحتاج توكن لتسجيل الدخول
        );

      print("📥 Status Code: ${response.statusCode}");
      print("📥 Response Body: ${response.body}");

      final Map<String, dynamic> responseData = jsonDecode(response.body);
      
      if (response.statusCode == 200 && responseData['status'] == 'Success') {
        final LandingResponse = LandingServiceRequestModel.fromJson(responseData);

        emit(LandingServiceRequestLoadingSuccess(response: LandingResponse)); // حالة النجاح
      } else {
        emit(
          LandingServiceRequestLoadingFailure(errorMessage: responseData['message'] ?? 'فشل اجراء العملية ، تأكد من صحة البيانات',
          ),
        );
      }
    } catch (error) {
      emit(LandingServiceRequestLoadingFailure(errorMessage: error.toString())); // حالة الفشل
    }
  }
}

