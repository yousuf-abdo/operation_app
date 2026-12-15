import 'package:operation_app/features/services_request/model/service_type_model.dart';

class ServiceRequestResponseModel {
  int? serviceRequestId;
  int? serviceTypeId;
  int? countOfRequests;
  int? towerDataId;
  int? airlineId;
  String? requestedAt;
  String? requestedBy;
  String? acceptedAt;
  String? acceptedBy;
  String? confirmAgentAt;
  String? confirmAgentBy;
  ServiceTypeResponseModel? serviceType;
  int? id;

  ServiceRequestResponseModel(
      {this.serviceRequestId,
      this.serviceTypeId,
      this.countOfRequests,
      this.towerDataId,
      this.airlineId,
      this.requestedAt,
      this.requestedBy,
      this.acceptedAt,
      this.acceptedBy,
      this.confirmAgentAt,
      this.confirmAgentBy,
      this.serviceType,
      this.id});

  ServiceRequestResponseModel.fromJson(Map<String, dynamic> json) {
    serviceRequestId = json['serviceRequestId'];
    serviceTypeId = json['serviceTypeId'];
    countOfRequests = json['countOfRequests'];
    towerDataId = json['towerDataId'];
    airlineId = json['airlineId'];
    requestedAt = json['requestedAt'];
    requestedBy = json['requestedBy'];
    acceptedAt = json['acceptedAt'];
    acceptedBy = json['acceptedBy'];
    confirmAgentAt = json['confirmAgentAt'];
    confirmAgentBy = json['confirmAgentBy'];
    serviceType = json['serviceType'] != null
        ? new ServiceTypeResponseModel.fromJson(json['serviceType'])
        : null;
    id = json['id'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['serviceRequestId'] = this.serviceRequestId;
    data['serviceTypeId'] = this.serviceTypeId;
    data['countOfRequests'] = this.countOfRequests;
    data['towerDataId'] = this.towerDataId;
    data['airlineId'] = this.airlineId;
    data['requestedAt'] = this.requestedAt;
    data['requestedBy'] = this.requestedBy;
    data['acceptedAt'] = this.acceptedAt;
    data['acceptedBy'] = this.acceptedBy;
    data['confirmAgentAt'] = this.confirmAgentAt;
    data['confirmAgentBy'] = this.confirmAgentBy;
    if (this.serviceType != null) {
      data['serviceType'] = this.serviceType!.toJson();
    }
    data['id'] = this.id;
    return data;
  }
}
