class FlightLandingServiceRequestModel {
  int? id;
  int? towerDataId;
  int? disemb;
  int? disEmbInft;
  int? freightLoadingImp;
  int? normalMailLoadingImp;
  int? rapidMailLoadingImp;

  FlightLandingServiceRequestModel(
      {this.id,
      this.towerDataId,
      this.disemb,
      this.disEmbInft,
      this.freightLoadingImp,
      this.normalMailLoadingImp,
      this.rapidMailLoadingImp});

  FlightLandingServiceRequestModel.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    towerDataId = json['towerDataId'];
    disemb = json['disemb'];
    disEmbInft = json['disEmbInft'];
    freightLoadingImp = json['freightLoadingImp'];
    normalMailLoadingImp = json['normalMailLoadingImp'];
    rapidMailLoadingImp = json['rapidMailLoadingImp'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['towerDataId'] = this.towerDataId;
    data['disemb'] = this.disemb;
    data['disEmbInft'] = this.disEmbInft;
    data['freightLoadingImp'] = this.freightLoadingImp;
    data['normalMailLoadingImp'] = this.normalMailLoadingImp;
    data['rapidMailLoadingImp'] = this.rapidMailLoadingImp;
    return data;
  }
}

