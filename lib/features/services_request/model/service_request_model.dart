class ServiceRequestModel {
  int? id;
  int? serviceRequestId;
  int? serviceTypeId;
  int? countOfRequests;
  int? towerDataId;
  int? airlineId;

  ServiceRequestModel(
      {this.id,
      this.serviceRequestId,
      this.serviceTypeId,
      this.countOfRequests,
      this.towerDataId,
      this.airlineId});

  ServiceRequestModel.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    serviceRequestId = json['serviceRequestId'];
    serviceTypeId = json['serviceTypeId'];
    countOfRequests = json['countOfRequests'];
    towerDataId = json['towerDataId'];
    airlineId = json['airlineId'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['serviceRequestId'] = this.serviceRequestId;
    data['serviceTypeId'] = this.serviceTypeId;
    data['countOfRequests'] = this.countOfRequests;
    data['towerDataId'] = this.towerDataId;
    data['airlineId'] = this.airlineId;
    return data;
  }
}
