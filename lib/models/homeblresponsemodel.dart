import 'dart:convert';

HomeBlResponse homeBlResponseFromJson(String str) =>
    HomeBlResponse.fromJson(json.decode(str));

String homeBlResponseToJson(HomeBlResponse data) => json.encode(data.toJson());

class HomeBlResponse {
  final List<FeaturedProfile>? featured;
  final List<dynamic>? packages;
  final List<SuccessStoryProfile>? success;

  HomeBlResponse({
    this.featured,
    this.packages,
    this.success,
  });

  factory HomeBlResponse.fromJson(Map<String, dynamic> json) => HomeBlResponse(
        featured: json["Featured"] == null
            ? []
            : List<FeaturedProfile>.from(
                json["Featured"]!.map((x) => FeaturedProfile.fromJson(x))),
        packages: json["Packages"] == null
            ? []
            : List<dynamic>.from(json["Packages"]!.map((x) => x)),
        success: json["Success"] == null
            ? []
            : List<SuccessStoryProfile>.from(
                json["Success"]!.map((x) => SuccessStoryProfile.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "Featured": featured == null
            ? []
            : List<dynamic>.from(featured!.map((x) => x.toJson())),
        "Packages":
            packages == null ? [] : List<dynamic>.from(packages!.map((x) => x)),
        "Success": success == null
            ? []
            : List<dynamic>.from(success!.map((x) => x.toJson())),
      };
}

class FeaturedProfile {
  final String profileId;
  final String regid;
  final String? path;
  final String? thumbnailpath;
  final String? mediumpath;
  final String? age;
  final String gender;
  final String? caste;
  final String? occupation;

  FeaturedProfile({
    required this.profileId,
    required this.regid,
    required this.path,
    required this.thumbnailpath,
    required this.mediumpath,
    required this.age,
    required this.gender,
    required this.caste,
    this.occupation,
  });

  factory FeaturedProfile.fromJson(Map<String, dynamic> json) =>
      FeaturedProfile(
        profileId: json["profile_id"],
        regid: json["regid"],
        path: json["path"],
        thumbnailpath: json["thumbnailpath"],
        mediumpath: json["mediumpath"],
        age: json["age"],
        gender: json["gender"],
        caste: json["caste"],
        occupation: json["occupation"],
      );

  Map<String, dynamic> toJson() => {
        "profile_id": profileId,
        "regid": regid,
        "path": path,
        "thumbnailpath": thumbnailpath,
        "mediumpath": mediumpath,
        "age": age,
        "gender": gender,
        "caste": caste,
        "occupation": occupation,
      };
}

class SuccessStoryProfile {
  final String? successId;
  final String? groomName;
  final String? brideName;
  final String? brideProfileid;
  final String? groomProfileid;
  final String? description;
  final String? attachPhotoThumbnail;

  SuccessStoryProfile({
    required this.successId,
    required this.groomName,
    required this.brideName,
    required this.brideProfileid,
    required this.groomProfileid,
    required this.description,
    required this.attachPhotoThumbnail,
  });

  factory SuccessStoryProfile.fromJson(Map<String, dynamic> json) =>
      SuccessStoryProfile(
        successId: json["success_id"],
        groomName: json["groom_name"],
        brideName: json["bride_name"],
        brideProfileid: json["bride_profileid"],
        groomProfileid: json["groom_profileid"],
        description: json["description"],
        attachPhotoThumbnail: json["attach_photo_thumbnail"],
      );

  Map<String, dynamic> toJson() => {
        "success_id": successId,
        "groom_name": groomName,
        "bride_name": brideName,
        "bride_profileid": brideProfileid,
        "groom_profileid": groomProfileid,
        "description": description,
        "attach_photo_thumbnail": attachPhotoThumbnail,
      };
}
