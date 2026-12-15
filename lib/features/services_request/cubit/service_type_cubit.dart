import 'dart:convert';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:operation_app/core/functaions/api_client.dart';
import 'package:operation_app/features/services_request/model/service_type_model.dart';
import 'package:operation_app/features/services_request/cubit/service_type_state.dart';

class ServiceTypeRequestCubit extends Cubit<ServiceTypeState> {
  ServiceTypeRequestCubit() : super(ServiceTypeInitial());

  static ServiceTypeRequestCubit get(context) => BlocProvider.of(context);

  Future<void> loadingServiceTypesRequest() async {
    emit(ServiceTypeLoading());

    try {
      final response = await ApiClient.get('/ServiceType', authenticated: true);

      print("📥 Status Code: ${response.statusCode}");
      print("📥 Response Body: ${response.body}");

      if (response.statusCode == 200) {
        // تحويل JSON إلى Map
        final Map<String, dynamic> responseData = jsonDecode(response.body);

        // استخراج قائمة الرحلات من data
        final List<dynamic> data = responseData['data'];

        final flights = data
            .map((json) => ServiceTypeResponseModel.fromJson(json))
            .toList();

        emit(ServiceTypeLoadingSuccess(response: flights,),);
      } else {
        emit(ServiceTypeLoadingFailure(errorMessage: 'حدث خطأ أثناء جلب الرحلات',),);
      }
    } catch (e) {
      emit(ServiceTypeLoadingFailure(errorMessage: e.toString(),),);
    }
  }

}
