class ServiceTypeResponseModel {
  String? nameAr;
  String? nameEn;
  bool? isActive;
  String? logoCode;
  int? typeOfCount;
  int? id;

  ServiceTypeResponseModel(
      {this.nameAr, this.nameEn, this.isActive, this.logoCode, this.typeOfCount, this.id});

  ServiceTypeResponseModel.fromJson(Map<String, dynamic> json) {
    nameAr = json['nameAr'];
    nameEn = json['nameEn'];
    isActive = json['isActive'];
    logoCode = json['logoCode'];
    typeOfCount = json['typeOfCount'];
    id = json['id'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['nameAr'] = this.nameAr;
    data['nameEn'] = this.nameEn;
    data['isActive'] = this.isActive;
    data['logoCode'] = this.logoCode;
    data['typeOfCount'] = this.typeOfCount;
    data['id'] = this.id;
    return data;
  }
}
