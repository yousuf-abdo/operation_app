import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:operation_app/features/flight_landing/model/flight_landing_response_model.dart';
import 'package:operation_app/features/services_request/cubit/service_request_cubit.dart';
import 'package:operation_app/features/services_request/cubit/service_request_state.dart';
import 'package:operation_app/features/services_request/model/service_request_response_model.dart';
import 'package:operation_app/features/services_request/model/service_request_model.dart';
import 'package:operation_app/features/services_request/model/service_type_model.dart';
import '/core/widgets/service_type_card.dart';
import '/core/widgets/flight_info_card.dart';

class ServiceTypes extends StatelessWidget {
  // final int towerDataId;
  // const ServiceTypes({super.key, required this.towerDataId});
  const ServiceTypes({super.key});

  @override
  Widget build(BuildContext context) {
    final flight = ModalRoute.of(context)!.settings.arguments as FlightLandingResponseModel; // نوع الأوبجكت عندك

    return BlocProvider(
      create: (_) => ServiceRequestCubit()..loadingServiceRequest(flight.id!),
      child: _ServiceTypesView(towerData: flight),
    );
  }
}

class _ServiceTypesView extends StatelessWidget {
  final FlightLandingResponseModel towerData;
  const _ServiceTypesView({required this.towerData});

  @override
  Widget build(BuildContext context) {
    return BlocListener<ServiceRequestCubit, ServiceRequestState>(
      listener: (context, state) {
        if (state is PostOrPutServiceRequestSuccess) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('تم حفظ الطلب بنجاح'),
              backgroundColor: Colors.green,
              behavior: SnackBarBehavior.floating,
            ),
          );

          // reload page to get latest data
          context.read<ServiceRequestCubit>().loadingServiceRequest(towerData.id!);
        }

        if (state is PostOrPutServiceRequestFailure) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(state.errorMessage),
              backgroundColor: Colors.red,
              behavior: SnackBarBehavior.floating,
            ),
          );
        }
      },
      child: Scaffold(
        appBar: AppBar(title: const Text('أنواع الخدمات')),
        body: BlocBuilder<ServiceRequestCubit, ServiceRequestState>(
          buildWhen: (previous, currentState) =>
            currentState is ServiceRequestLoading ||
            currentState is ServiceRequestLoadingSuccess ||
            currentState is ServiceRequestLoadingFailure,
          builder: (context, state) {
              if (state is ServiceRequestLoading) {
                return const Center(child: CircularProgressIndicator());
              }

              if (state is ServiceRequestLoadingFailure) {
                return Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(state.errorMessage, textAlign: TextAlign.center),
                      const SizedBox(height: 12),
                      ElevatedButton(
                        onPressed: () {
                          context.read<ServiceRequestCubit>().loadingServiceRequest(towerData.id!);
                        },
                        child: const Text('إعادة المحاولة'),
                      ),
                    ],
                  ),
                );
              }

              if (state is ServiceRequestLoadingSuccess) {
                if (state.response.isEmpty) {
                  return const Center(child: Text('لا توجد بيانات'));
                }

                return RefreshIndicator(
                  onRefresh: () =>
                    context.read<ServiceRequestCubit>().loadingServiceRequest(towerData.id!),
                  child: CustomScrollView(
                    physics: const AlwaysScrollableScrollPhysics(),
                    slivers: [
                      // ===== صف تفاصيل الرحلة =====
                      SliverToBoxAdapter(
                        child: Padding(
                          padding: const EdgeInsets.fromLTRB(12, 12, 12, 0),
                          child:  Directionality(
                            textDirection: TextDirection.ltr,
                            child: FlightInfoCard(towerData: towerData),
                          ),
                        ),
                      ),

                      // ===== الـ Grid =====
                      SliverPadding(
                        padding: const EdgeInsets.all(12),
                        sliver: SliverGrid(
                          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 2,
                            crossAxisSpacing: 12,
                            mainAxisSpacing: 12,
                            childAspectRatio: 0.75,
                          ),
                          delegate: SliverChildBuilderDelegate(
                            (context, index) {
                              final respObj = state.response[index];
                              final serviceType = respObj.serviceType;
                              if (serviceType == null) return const SizedBox.shrink();

                              return ServiceTypeCard(
                                key: ValueKey(serviceType.id),
                                item: serviceType,
                                initialQuantity: respObj.countOfRequests ?? 0,
                                onConfirm: (item, qty) {
                                  ServiceRequestModel obj = ServiceRequestModel(
                                    id: respObj.id??0,
                                    serviceRequestId: respObj.serviceRequestId??0,
                                    serviceTypeId: respObj.serviceTypeId,
                                    countOfRequests: qty,
                                    towerDataId: towerData.id,
                                    airlineId: towerData.airLineId,
                                  );
                                  
                                  print("Quantity from Card: $qty");
                                  print("Data Object To Post: ${obj.toJson()}");

                                  // if (respObj.id != null && respObj.id! <= 0) {
                                  if ((respObj.id ?? 0) <= 0) {
                                    context.read<ServiceRequestCubit>().postServiceRequest(obj);
                                  } else {
                                    context.read<ServiceRequestCubit>().putServiceRequest(obj);
                                  }
                                },
                              );
                            },
                            childCount: state.response.length,
                          ),
                        ),
                      ),
                    ],
                  ),
                );
              }

              return const SizedBox.shrink();
            },
        ),
      ),
    );
  }
}