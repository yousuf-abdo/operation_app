class FlightLandingCompeleteRequestModel {
  int? id;
  int? aircraftRegId;
  String? landingDate;
  String? ata;

  FlightLandingCompeleteRequestModel(
      {this.id, this.aircraftRegId, this.landingDate, this.ata});

  FlightLandingCompeleteRequestModel.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    aircraftRegId = json['aircraftRegId'];
    landingDate = json['landingDate'];
    ata = json['ata'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['aircraftRegId'] = this.aircraftRegId;
    data['landingDate'] = this.landingDate;
    data['ata'] = this.ata;
    return data;
  }
}
