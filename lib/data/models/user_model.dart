class UserModel {
  final String name;
  final String dob;
  final String gender;
  final String state;
  final String district;
  final String zone;
  final String mobile;

  UserModel({
    required this.name,
    required this.dob,
    required this.gender,
    required this.state,
    required this.district,
    required this.zone,
    required this.mobile,
  });

  Map<String, dynamic> toJson() => {
        'name': name,
        'dob': dob,
        'gender': gender,
        'state': state,
        'district': district,
        'zone': zone,
        'mobile': mobile,
      };

  factory UserModel.fromJson(Map<String, dynamic> json) => UserModel(
        name: json['name'] ?? '',
        dob: json['dob'] ?? '',
        gender: json['gender'] ?? '',
        state: json['state'] ?? '',
        district: json['district'] ?? '',
        zone: json['zone'] ?? '',
        mobile: json['mobile'] ?? '',
      );
}