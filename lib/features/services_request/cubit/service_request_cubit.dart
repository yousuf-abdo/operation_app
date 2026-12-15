import 'dart:convert';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:operation_app/core/functaions/api_client.dart';
import 'package:operation_app/features/services_request/model/service_request_response_model.dart';
import 'package:operation_app/features/services_request/model/service_request_model.dart';
import 'package:operation_app/features/services_request/model/service_type_model.dart';
import 'package:operation_app/features/services_request/cubit/service_request_state.dart';


class ServiceRequestCubit extends Cubit<ServiceRequestState> {
  ServiceRequestCubit() : super(ServiceRequestInitial());

  static ServiceRequestCubit get(context) => BlocProvider.of(context);

  Future<void> loadingServiceRequest(int towerDaataId) async {
    emit(ServiceRequestLoading());

    try {
      final response = await ApiClient.get('/ServiceRequestDetail/GetServiceDetail/${towerDaataId}', authenticated: true);

      print("📥 Status Code: ${response.statusCode}");
      print("📥 Response Body: ${response.body}");

      if (response.statusCode == 200) {
        // تحويل JSON إلى Map
        final Map<String, dynamic> responseData = jsonDecode(response.body);

        // استخراج قائمة الرحلات من data
        final List<dynamic> data = responseData['data'];

        // final servicesRequests = data
        //     .map((json) => ServiceRequestResponseModel.fromJson(json))
        //     .toList();

        final servicesRequests = data.map((json) {
          final item = ServiceRequestResponseModel.fromJson(json);

          final id = item.serviceType?.id;

          if (id != null) {
            if (id == 1) {
              item.serviceType?.typeOfCount = 1; // singular
            } else if (id.isOdd) {
              item.serviceType?.typeOfCount = 2; // countable
            } else {
              item.serviceType?.typeOfCount = 3; // uncountable or user defined value 
            }
          }

          return item;
        }).toList();


        emit(
          ServiceRequestLoadingSuccess(response: servicesRequests,),
        );
      } else {
        emit(
          ServiceRequestLoadingFailure(errorMessage: 'حدث خطأ أثناء جلب الرحلات',),
        );
      }
    } catch (e) {
      emit(
        ServiceRequestLoadingFailure(errorMessage: e.toString(),),
      );
    }
  }

  Future<void> postServiceRequest(ServiceRequestModel model) async {
    emit(PostOrPutServiceRequestLoading());

    try {
      final response = await ApiClient.post(
        '/ServiceRequestDetail',
        body: model.toJson(),
        authenticated: true,
      );  

      print("📥 Status Code: ${response.statusCode}");
      print("📥 Response Body: ${response.body}");

      if (response.statusCode == 200) {
        // تحويل JSON إلى Map
        final Map<String, dynamic> responseData = jsonDecode(response.body);

        // استخراج قائمة الرحلات من data
        final dynamic data = responseData['data'];

        final servicesRequest = ServiceRequestModel.fromJson(data);

        emit(PostOrPutServiceRequestSuccess(response: servicesRequest,),);
      } else {
        emit(PostOrPutServiceRequestFailure(errorMessage: 'حدث خطأ أثناء جلب الرحلات',),);
      }
    } catch (e) {
      emit(PostOrPutServiceRequestFailure(errorMessage: e.toString(),),);
    }
  }

  Future<void> putServiceRequest(ServiceRequestModel model) async {
    emit(PostOrPutServiceRequestLoading());

    try {
      final response = await ApiClient.put(
        '/ServiceRequestDetail',
        body: model.toJson(),
        authenticated: true,
      );  

      print("📥 Status Code: ${response.statusCode}");
      print("📥 Response Body: ${response.body}");

      if (response.statusCode == 200) {
        // تحويل JSON إلى Map
        final Map<String, dynamic> responseData = jsonDecode(response.body);

        // استخراج قائمة الرحلات من data
        final dynamic data = responseData['data'];

        final servicesRequest = ServiceRequestModel.fromJson(data);
        emit(PostOrPutServiceRequestSuccess(response: servicesRequest,),);
      } else {
        emit(PostOrPutServiceRequestFailure(errorMessage: 'حدث خطأ أثناء جلب الرحلات',),);
      }
    } catch (e) {
      emit(PostOrPutServiceRequestFailure(errorMessage: e.toString(),),);
    }
  }

}
