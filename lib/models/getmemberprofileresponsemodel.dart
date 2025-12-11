import 'package:pellipandiri/services/apiservice.dart';

// To parse this JSON data, do
//
//     final getMembersProfileResponseModel = getMembersProfileResponseModelFromJson(jsonString);

import 'dart:convert';

GetMembersProfileResponseModel getMembersProfileResponseModelFromJson(
        String str) =>
    GetMembersProfileResponseModel.fromJson(json.decode(str));

String getMembersProfileResponseModelToJson(
        GetMembersProfileResponseModel data) =>
    json.encode(data.toJson());

class GetMembersProfileResponseModel {
  final int? status;
  final List<PPAPIErrorModel>? errorDetails;
  final MembersInfoData? data;

  GetMembersProfileResponseModel({
    this.status,
    this.errorDetails,
    this.data,
  });

  factory GetMembersProfileResponseModel.fromJson(Map<String, dynamic> json) =>
      GetMembersProfileResponseModel(
        status: json["status"],
        errorDetails: json["errorDetails"] == null
            ? []
            : List<PPAPIErrorModel>.from(
                json["errorDetails"]!.map((x) => PPAPIErrorModel.fromJson(x))),
        data: MembersInfoData.fromJson(json["data"]),
      );

  Map<String, dynamic> toJson() => {
        "status": status,
        "errorDetails": errorDetails == null
            ? []
            : List<dynamic>.from(errorDetails!.map((x) => x)),
        "data": data?.toJson(),
      };
}

class MembersInfoData {
  final List<MPhotoPath>? photoPath;
  final MBasicInfo? basicInfo;
  final MSocioInfo? socioInfo;
  final MEducationInfo? educationInfo;
  final MPrivacyInfo? privacyInfo;
  final String? horoInfo;
  final MLocationInfo? locationInfo;
  final MPartnerDetails? partnerDetails;
  final MatchingCriteria? matching;
  final int? mprivacy;
  // "contactcount": 0,
  final int? contactcount;
  // "horoscope_request_status": 0,
  final int? photoRequestStatus;
  // "photo_request_status": 0,
  final int? horoscopeRequestStatus;
  // "contactdetails_request_status": 2,
  final int? contactDetailsRequestStatus;
  // "ei_request_status": 0,
  final int? eiRequestStatus;
  // "can_send_ei_rqst": 0,
  final int? canSendEIRequest;
  // "phn_request_status": 0,
  final int? phnRequestStatus;
  // "fv_request_status": 1,
  final int? fvRequestStatus;
  // "can_send_fv_rqst": 0
  final int? canSendFvRequest;

  MembersInfoData({
    this.photoPath,
    this.basicInfo,
    this.socioInfo,
    this.educationInfo,
    this.privacyInfo,
    this.horoInfo,
    this.locationInfo,
    this.partnerDetails,
    this.matching,
    this.mprivacy,
    this.contactcount,
    this.photoRequestStatus,
    this.horoscopeRequestStatus,
    this.contactDetailsRequestStatus,
    this.eiRequestStatus,
    this.canSendEIRequest,
    this.phnRequestStatus,
    this.fvRequestStatus,
    this.canSendFvRequest,
  });

  factory MembersInfoData.fromJson(Map<String, dynamic> json) =>
      MembersInfoData(
        photoPath: json["photo_path"] == null
            ? []
            : List<MPhotoPath>.from(
                json["photo_path"]!.map((x) => MPhotoPath.fromJson(x))),
        basicInfo: json["basic_info"] == null
            ? null
            : MBasicInfo.fromJson(json["basic_info"]),
        socioInfo: json["socio_info"] == null
            ? null
            : MSocioInfo.fromJson(json["socio_info"]),
        educationInfo: json["education_info"] == null
            ? null
            : MEducationInfo.fromJson(json["education_info"]),
        privacyInfo: json["privacy_info"] == null
            ? null
            : MPrivacyInfo.fromJson(json["privacy_info"]),
        horoInfo: json["horo_info"],
        locationInfo: json["location_info"] == null
            ? null
            : MLocationInfo.fromJson(json["location_info"]),
        partnerDetails: json["partner_details"] == null
            ? null
            : MPartnerDetails.fromJson(json["partner_details"]),
        matching: json["matching"] == null
            ? null
            : MatchingCriteria.fromJson(json["matching"]),
        mprivacy: json["mprivacy"],
        contactcount: json["contactcount"],
        photoRequestStatus: json["photo_request_status"],
        horoscopeRequestStatus: json["horoscope_request_status"],
        contactDetailsRequestStatus: json["contactdetails_request_status"],
        eiRequestStatus: json["ei_request_status"],
        canSendEIRequest: json["can_send_ei_rqst"],
        phnRequestStatus: json["phn_request_status"],
        fvRequestStatus: json["fv_request_status"],
        canSendFvRequest: json["can_send_fv_rqst"],
      );

  Map<String, dynamic> toJson() => {
        "photo_path": photoPath == null
            ? []
            : List<dynamic>.from(photoPath!.map((x) => x.toJson())),
        "basic_info": basicInfo?.toJson(),
        "socio_info": socioInfo?.toJson(),
        "education_info": educationInfo?.toJson(),
        "privacy_info": privacyInfo?.toJson(),
        "horo_info": horoInfo,
        "location_info": locationInfo?.toJson(),
        "partner_details": partnerDetails?.toJson(),
        "matching": matching?.toJson(),
        "mprivacy": mprivacy,
        "contactcount": contactcount,
        "photo_request_status": photoRequestStatus,
        "horoscope_request_status": horoscopeRequestStatus,
        "contactdetails_request_status": contactDetailsRequestStatus,
      };
}

class MBasicInfo {
  final String? regid;
  final String? profileid;
  final String? name;
  final String? age;
  final String? registeredby;
  final String? email;
  final String? genderdet;
  final String? gender;
  final String? dob;
  final String? tob;
  final String? mothertongueId;
  final String? mothertongue;
  final String? canSpeak;
  final String? canSpeakLanguage;
  final String? placeofbirth;
  final String? maritialstatus;
  final String? maritialstatusid;
  final String? complextion;
  final String? weight;
  final String? heightId;
  final String? height;
  final String? bodytype;
  final String? bloodgroup;
  final String? healthinfo;
  final String? physicalstatus;
  final String? aboutphysicalstatus;
  final String? profileSummary;
  final String? hasastro;
  final String? privacyAccess;
  final String? childstatus;
  final String? memberStatus;
  final String? aboutMe;

  MBasicInfo(
      {this.regid,
      this.profileid,
      this.name,
      this.age,
      this.registeredby,
      this.email,
      this.genderdet,
      this.gender,
      this.dob,
      this.tob,
      this.mothertongueId,
      this.mothertongue,
      this.canSpeak,
      this.canSpeakLanguage,
      this.placeofbirth,
      this.maritialstatus,
      this.maritialstatusid,
      this.complextion,
      this.weight,
      this.heightId,
      this.height,
      this.bodytype,
      this.bloodgroup,
      this.healthinfo,
      this.physicalstatus,
      this.aboutphysicalstatus,
      this.profileSummary,
      this.hasastro,
      this.privacyAccess,
      this.childstatus,
      this.memberStatus,
      this.aboutMe});

  factory MBasicInfo.fromJson(Map<String, dynamic> json) => MBasicInfo(
        regid: json["regid"],
        profileid: json["profileid"],
        name: json["name"],
        age: json["age"],
        registeredby: json["registeredby"],
        email: json["email"],
        genderdet: json["genderdet"],
        gender: json["gender"],
        dob: json["dob"],
        tob: json["tob"],
        mothertongueId: json["mothertongue_id"],
        mothertongue: json["mothertongue"],
        canSpeak: json["can_speak"],
        canSpeakLanguage: json["can_speak_language"],
        placeofbirth: json["placeofbirth"],
        maritialstatus: json["maritialstatus"],
        maritialstatusid: json["maritialstatusid"],
        complextion: json["complextion"],
        weight: json["weight"],
        heightId: json["height_id"],
        height: json["height"],
        bodytype: json["bodytype"],
        bloodgroup: json["bloodgroup"],
        healthinfo: json["healthinfo"],
        physicalstatus: json["physicalstatus"],
        aboutphysicalstatus: json["aboutphysicalstatus"],
        profileSummary: json["profile_summary"],
        hasastro: json["hasastro"],
        privacyAccess: json["privacy_access"],
        childstatus: json["childstatus"],
        memberStatus: json["member_status"],
        aboutMe: json["about_me"],
      );

  Map<String, dynamic> toJson() => {
        "regid": regid,
        "profileid": profileid,
        "name": name,
        "age": age,
        "registeredby": registeredby,
        "email": email,
        "genderdet": genderdet,
        "gender": gender,
        "dob": dob,
        "tob": tob,
        "mothertongue_id": mothertongueId,
        "mothertongue": mothertongue,
        "can_speak": canSpeak,
        "can_speak_language": canSpeakLanguage,
        "placeofbirth": placeofbirth,
        "maritialstatus": maritialstatus,
        "maritialstatusid": maritialstatusid,
        "complextion": complextion,
        "weight": weight,
        "height_id": heightId,
        "height": height,
        "bodytype": bodytype,
        "bloodgroup": bloodgroup,
        "healthinfo": healthinfo,
        "physicalstatus": physicalstatus,
        "aboutphysicalstatus": aboutphysicalstatus,
        "profile_summary": profileSummary,
        "hasastro": hasastro,
        "privacy_access": privacyAccess,
        "childstatus": childstatus,
        "member_status": memberStatus,
        "about_me": aboutMe,
      };
}

class MEducationInfo {
  final String? educationId;
  final String? qualification;
  final String? education;
  final String? occupationId;
  final String? occupation;
  final String? occupationDetails;
  final String? disciplineId;
  final String? discipline;
  final String? employementLoc;
  final String? incomeId;
  final String? income;
  final String? currencyid;
  final String? specialization;
  final String? college;
  final String? university;
  final String? placeofstudy;
  final String? yearofpassing;
  final String? designation;
  final String? companyName;
  final String? totalWorkExperiance;
  final String? countryName;

  MEducationInfo({
    this.educationId,
    this.qualification,
    this.education,
    this.occupationId,
    this.occupation,
    this.occupationDetails,
    this.disciplineId,
    this.discipline,
    this.employementLoc,
    this.incomeId,
    this.income,
    this.currencyid,
    this.specialization,
    this.college,
    this.university,
    this.placeofstudy,
    this.yearofpassing,
    this.designation,
    this.companyName,
    this.totalWorkExperiance,
    this.countryName,
  });

  factory MEducationInfo.fromJson(Map<String, dynamic> json) => MEducationInfo(
        educationId: json["education_id"],
        qualification: json["qualification"],
        education: json["education"],
        occupationId: json["occupation_id"],
        occupation: json["occupation"],
        occupationDetails: json["occupation_details"],
        disciplineId: json["discipline_id"],
        discipline: json["discipline"],
        employementLoc: json["employement_loc"],
        incomeId: json["income_id"],
        income: json["income"],
        currencyid: json["currencyid"],
        specialization: json["specialization"],
        college: json["college"],
        university: json["university"],
        placeofstudy: json["placeofstudy"],
        yearofpassing: json["yearofpassing"],
        designation: json["designation"],
        companyName: json["company_name"],
        totalWorkExperiance: json["total_work_experiance"],
        countryName: json["country_name"],
      );

  Map<String, dynamic> toJson() => {
        "education_id": educationId,
        "qualification": qualification,
        "education": education,
        "occupation_id": occupationId,
        "occupation": occupation,
        "occupation_details": occupationDetails,
        "discipline_id": disciplineId,
        "discipline": discipline,
        "employement_loc": employementLoc,
        "income_id": incomeId,
        "income": income,
        "currencyid": currencyid,
        "specialization": specialization,
        "college": college,
        "university": university,
        "placeofstudy": placeofstudy,
        "yearofpassing": yearofpassing,
        "designation": designation,
        "company_name": companyName,
        "total_work_experiance": totalWorkExperiance,
        "country_name": countryName,
      };
}

class MLocationInfo {
  final String? countryId;
  final String? countryName;
  final String? cityId;
  final String? cityName;
  final String? residingstatusId;
  final String? residingstatus;
  final String? stateId;
  final String? stateName;
  final String? citizenship;
  final String? phoneno;
  final String? mobileno;
  final String? contactper;
  final String? contactaddr;
  final String? contactrelation;
  final String? aboutMe;
  final String? interestHobbies;
  final String? phoneDisplayStatus;
  final String? mobileDisplayStatus;
  final String? reference1Name;
  final String? reference1Tele;
  final String? reference1Address;
  final String? reference2Name;
  final String? reference2Tele;
  final String? reference2Address;
  final String? contactRelationship;
  final String? town;
  final String? pincode;
  final String? isTempPermentSame;
  final String? tempCountryId;
  final String? tempCountryName;
  final String? tempStateId;
  final String? tempStateName;
  final String? tempCityId;
  final String? tempCityName;
  final String? tempTown;
  final String? tempPincode;
  final String? otherPhonenum;
  final String? countrycode1;
  final String? areacode1;
  final String? livingid;
  final String? living;
  final String? residingstatusCode;
  final String? facebiikLink;
  final String? linkedinLink;
  final String? fatherOccupation;
  final String? motherOccupation;

  MLocationInfo({
    this.countryId,
    this.countryName,
    this.cityId,
    this.cityName,
    this.residingstatusId,
    this.residingstatus,
    this.stateId,
    this.stateName,
    this.citizenship,
    this.phoneno,
    this.mobileno,
    this.contactper,
    this.contactaddr,
    this.contactrelation,
    this.aboutMe,
    this.interestHobbies,
    this.phoneDisplayStatus,
    this.mobileDisplayStatus,
    this.reference1Name,
    this.reference1Tele,
    this.reference1Address,
    this.reference2Name,
    this.reference2Tele,
    this.reference2Address,
    this.contactRelationship,
    this.town,
    this.pincode,
    this.isTempPermentSame,
    this.tempCountryId,
    this.tempCountryName,
    this.tempStateId,
    this.tempStateName,
    this.tempCityId,
    this.tempCityName,
    this.tempTown,
    this.tempPincode,
    this.otherPhonenum,
    this.countrycode1,
    this.areacode1,
    this.livingid,
    this.living,
    this.residingstatusCode,
    this.facebiikLink,
    this.linkedinLink,
    this.fatherOccupation,
    this.motherOccupation,
  });

  factory MLocationInfo.fromJson(Map<String, dynamic> json) => MLocationInfo(
        countryId: json["country_id"],
        countryName: json["country_name"],
        cityId: json["city_id"],
        cityName: json["city_name"],
        residingstatusId: json["residingstatus_id"],
        residingstatus: json["residingstatus"],
        stateId: json["state_id"],
        stateName: json["state_name"],
        citizenship: json["citizenship"],
        phoneno: json["phoneno"],
        mobileno: json["mobileno"],
        contactper: json["contactper"],
        contactaddr: json["contactaddr"],
        contactrelation: json["contactrelation"],
        aboutMe: json["about_me"],
        interestHobbies: json["interest_hobbies"],
        phoneDisplayStatus: json["phone_display_status"],
        mobileDisplayStatus: json["mobile_display_status"],
        reference1Name: json["reference1_name"],
        reference1Tele: json["reference1_tele"],
        reference1Address: json["reference1_address"],
        reference2Name: json["reference2_name"],
        reference2Tele: json["reference2_tele"],
        reference2Address: json["reference2_address"],
        contactRelationship: json["contact_relationship"],
        town: json["town"],
        pincode: json["pincode"],
        isTempPermentSame: json["is_temp_perment_same"],
        tempCountryId: json["temp_country_id"],
        tempCountryName: json["temp_country_name"],
        tempStateId: json["temp_state_id"],
        tempStateName: json["temp_state_name"],
        tempCityId: json["temp_city_id"],
        tempCityName: json["temp_city_name"],
        tempTown: json["temp_town"],
        tempPincode: json["temp_pincode"],
        otherPhonenum: json["other_phonenum"],
        countrycode1: json["countrycode1"],
        areacode1: json["areacode1"],
        livingid: json["livingid"],
        living: json["living"],
        residingstatusCode: json["residingstatus_code"],
        facebiikLink: json["facebiik_link"],
        linkedinLink: json["linkedin_link"],
        fatherOccupation: json["father_occupation"],
        motherOccupation: json["mother_occupation"],
      );

  Map<String, dynamic> toJson() => {
        "country_id": countryId,
        "country_name": countryName,
        "city_id": cityId,
        "city_name": cityName,
        "residingstatus_id": residingstatusId,
        "residingstatus": residingstatus,
        "state_id": stateId,
        "state_name": stateName,
        "citizenship": citizenship,
        "phoneno": phoneno,
        "mobileno": mobileno,
        "contactper": contactper,
        "contactaddr": contactaddr,
        "contactrelation": contactrelation,
        "about_me": aboutMe,
        "interest_hobbies": interestHobbies,
        "phone_display_status": phoneDisplayStatus,
        "mobile_display_status": mobileDisplayStatus,
        "reference1_name": reference1Name,
        "reference1_tele": reference1Tele,
        "reference1_address": reference1Address,
        "reference2_name": reference2Name,
        "reference2_tele": reference2Tele,
        "reference2_address": reference2Address,
        "contact_relationship": contactRelationship,
        "town": town,
        "pincode": pincode,
        "is_temp_perment_same": isTempPermentSame,
        "temp_country_id": tempCountryId,
        "temp_country_name": tempCountryName,
        "temp_state_id": tempStateId,
        "temp_state_name": tempStateName,
        "temp_city_id": tempCityId,
        "temp_city_name": tempCityName,
        "temp_town": tempTown,
        "temp_pincode": tempPincode,
        "other_phonenum": otherPhonenum,
        "countrycode1": countrycode1,
        "areacode1": areacode1,
        "livingid": livingid,
        "living": living,
        "residingstatus_code": residingstatusCode,
        "facebiik_link": facebiikLink,
        "linkedin_link": linkedinLink,
        "father_occupation": fatherOccupation,
        "mother_occupation": motherOccupation,
      };
}

class MatchingCriteria {
  final MatchingModel? caste;
  final MatchingModel? religion;
  final MatchingModel? age;
  final MatchingModel? height;
  final MatchingModel? complexions;
  final MatchingModel? education;
  final MatchingModel? occupation;
  final MatchingModel? hobbies;
  final MatchingModel? foodhabits;
  final MatchingModel? location;

  MatchingCriteria({
    this.caste,
    this.religion,
    this.age,
    this.height,
    this.complexions,
    this.education,
    this.occupation,
    this.hobbies,
    this.foodhabits,
    this.location,
  });

  factory MatchingCriteria.fromJson(Map<String, dynamic> json) =>
      MatchingCriteria(
        caste: json["caste"] == null
            ? null
            : MatchingModel.fromJson(json["caste"]),
        religion: json["religion"] == null
            ? null
            : MatchingModel.fromJson(json["religion"]),
        age: json["age"] == null ? null : MatchingModel.fromJson(json["age"]),
        height: json["height "] == null
            ? null
            : MatchingModel.fromJson(json["height "]),
        complexions: json["complexions"] == null
            ? null
            : MatchingModel.fromJson(json["complexions"]),
        education: json["education"] == null
            ? null
            : MatchingModel.fromJson(json["education"]),
        occupation: json["occupation"] == null
            ? null
            : MatchingModel.fromJson(json["occupation"]),
        hobbies: json["hobbies"] == null
            ? null
            : MatchingModel.fromJson(json["hobbies"]),
        foodhabits: json["foodhabits"] == null
            ? null
            : MatchingModel.fromJson(json["foodhabits"]),
        location: json["location"] == null
            ? null
            : MatchingModel.fromJson(json["location"]),
      );

  Map<String, dynamic> toJson() => {
        "caste": caste?.toJson(),
        "religion": religion?.toJson(),
        "age": age?.toJson(),
        "height ": height?.toJson(),
        "complexions": complexions?.toJson(),
        "education": education?.toJson(),
        "occupation": occupation?.toJson(),
        "hobbies": hobbies?.toJson(),
        "foodhabits": foodhabits?.toJson(),
        "location": location?.toJson(),
      };
}

class MatchingModel {
  final String? value;
  final String? ismatched;

  MatchingModel({
    this.value,
    this.ismatched,
  });

  factory MatchingModel.fromJson(Map<String, dynamic> json) => MatchingModel(
        value: json["value"],
        ismatched: json["ismatched"],
      );

  Map<String, dynamic> toJson() => {
        "value": value,
        "ismatched": ismatched,
      };
}

class MPartnerDetails {
  final String? minage;
  final String? maxage;
  final String? complextion;
  final String? partnerReliogionid;
  final String? partnerReligionname;
  final String? partnerQualificationid;
  final String? partnerQualification;
  final String? partnerEducation;
  final String? partnerOccupationid;
  final String? partnerOccupation;
  final String? partnerMinhid;
  final String? partnerMinh;
  final String? partnerMaxhid;
  final String? partnerMaxh;
  final String? partnerCasteid;
  final String? partnerCastename;
  final String? partnerCountryid;
  final String? partnerCountryname;
  final String? partnerDiet;
  final String? partnerDietVal;
  final String? partnerDrink;
  final String? partnerDrinkVal;
  final String? partnerSmoke;
  final String? partnerSmokeVal;
  final String? otherinfo;
  final String? partnerMinweight;
  final String? partnerMaxweight;
  final String? partnerMaritalstatus;
  final String? partnerAnnualincomeid;
  final String? partnerAnnualincome;
  final String? partnerCastemore;
  final String? partnerStateId;
  final String? partnerStateOther;
  final String? partnerInterests;
  final String? partnerInterestAssets;
  final String? willingTomarryothresCast;
  final String? partnerFamilyType;
  final String? partnerInterestsPets;
  final String? partnerResidingCity;

  MPartnerDetails({
    this.minage,
    this.maxage,
    this.complextion,
    this.partnerReliogionid,
    this.partnerReligionname,
    this.partnerQualificationid,
    this.partnerQualification,
    this.partnerEducation,
    this.partnerOccupationid,
    this.partnerOccupation,
    this.partnerMinhid,
    this.partnerMinh,
    this.partnerMaxhid,
    this.partnerMaxh,
    this.partnerCasteid,
    this.partnerCastename,
    this.partnerCountryid,
    this.partnerCountryname,
    this.partnerDiet,
    this.partnerDietVal,
    this.partnerDrink,
    this.partnerDrinkVal,
    this.partnerSmoke,
    this.partnerSmokeVal,
    this.otherinfo,
    this.partnerMinweight,
    this.partnerMaxweight,
    this.partnerMaritalstatus,
    this.partnerAnnualincomeid,
    this.partnerAnnualincome,
    this.partnerCastemore,
    this.partnerStateId,
    this.partnerStateOther,
    this.partnerInterests,
    this.partnerInterestAssets,
    this.willingTomarryothresCast,
    this.partnerFamilyType,
    this.partnerInterestsPets,
    this.partnerResidingCity,
  });

  factory MPartnerDetails.fromJson(Map<String, dynamic> json) =>
      MPartnerDetails(
        minage: json["minage"],
        maxage: json["maxage"],
        complextion: json["complextion"],
        partnerReliogionid: json["partner_reliogionid"],
        partnerReligionname: json["partner_religionname"],
        partnerQualificationid: json["partner_qualificationid"],
        partnerQualification: json["partner_qualification"],
        partnerEducation: json["partner_education"],
        partnerOccupationid: json["partner_occupationid"],
        partnerOccupation: json["partner_occupation"],
        partnerMinhid: json["partner_minhid"],
        partnerMinh: json["partner_minh"],
        partnerMaxhid: json["partner_maxhid"],
        partnerMaxh: json["partner_maxh"],
        partnerCasteid: json["partner_casteid"],
        partnerCastename: json["partner_castename"],
        partnerCountryid: json["partner_countryid"],
        partnerCountryname: json["partner_countryname"],
        partnerDiet: json["partner_diet"],
        partnerDietVal: json["partner_diet_val"],
        partnerDrink: json["partner_drink"],
        partnerDrinkVal: json["partner_drink_val"],
        partnerSmoke: json["partner_smoke"],
        partnerSmokeVal: json["partner_smoke_val"],
        otherinfo: json["otherinfo"],
        partnerMinweight: json["partner_minweight"],
        partnerMaxweight: json["partner_maxweight"],
        partnerMaritalstatus: json["partner_maritalstatus"],
        partnerAnnualincomeid: json["partner_annualincomeid"],
        partnerAnnualincome: json["partner_annualincome"],
        partnerCastemore: json["partner_castemore"],
        partnerStateId: json["partner_state_id"],
        partnerStateOther: json["partner_state_other"],
        partnerInterests: json["partner_interests"],
        partnerInterestAssets: json["partner_interest_assets"],
        willingTomarryothresCast: json["willing_tomarryothres_cast"],
        partnerFamilyType: json["partner_family_type"],
        partnerInterestsPets: json["partner_interests_pets"],
        partnerResidingCity: json["partner_residing_city"],
      );

  Map<String, dynamic> toJson() => {
        "minage": minage,
        "maxage": maxage,
        "complextion": complextion,
        "partner_reliogionid": partnerReliogionid,
        "partner_religionname": partnerReligionname,
        "partner_qualificationid": partnerQualificationid,
        "partner_qualification": partnerQualification,
        "partner_education": partnerEducation,
        "partner_occupationid": partnerOccupationid,
        "partner_occupation": partnerOccupation,
        "partner_minhid": partnerMinhid,
        "partner_minh": partnerMinh,
        "partner_maxhid": partnerMaxhid,
        "partner_maxh": partnerMaxh,
        "partner_casteid": partnerCasteid,
        "partner_castename": partnerCastename,
        "partner_countryid": partnerCountryid,
        "partner_countryname": partnerCountryname,
        "partner_diet": partnerDiet,
        "partner_diet_val": partnerDietVal,
        "partner_drink": partnerDrink,
        "partner_drink_val": partnerDrinkVal,
        "partner_smoke": partnerSmoke,
        "partner_smoke_val": partnerSmokeVal,
        "otherinfo": otherinfo,
        "partner_minweight": partnerMinweight,
        "partner_maxweight": partnerMaxweight,
        "partner_maritalstatus": partnerMaritalstatus,
        "partner_annualincomeid": partnerAnnualincomeid,
        "partner_annualincome": partnerAnnualincome,
        "partner_castemore": partnerCastemore,
        "partner_state_id": partnerStateId,
        "partner_state_other": partnerStateOther,
        "partner_interests": partnerInterests,
        "partner_interest_assets": partnerInterestAssets,
        "willing_tomarryothres_cast": willingTomarryothresCast,
        "partner_family_type": partnerFamilyType,
        "partner_interests_pets": partnerInterestsPets,
        "partner_residing_city": partnerResidingCity,
      };
}

class MPhotoPath {
  final String? path;
  final String? thumbnailpath;
  final String? mediumpath;

  MPhotoPath({
    this.path,
    this.thumbnailpath,
    this.mediumpath,
  });

  factory MPhotoPath.fromJson(Map<String, dynamic> json) => MPhotoPath(
        path: json["path"],
        thumbnailpath: json["thumbnailpath"],
        mediumpath: json["mediumpath"],
      );

  Map<String, dynamic> toJson() => {
        "path": path,
        "thumbnailpath": thumbnailpath,
        "mediumpath": mediumpath,
      };
}

class MPrivacyInfo {
  final String? mobileprivacy;
  final String? photoprivacy;
  final String? horoprivacy;
  final String? horoResp;
  final String? photoResp;
  final String? mobResp;

  MPrivacyInfo({
    this.mobileprivacy,
    this.photoprivacy,
    this.horoprivacy,
    this.horoResp,
    this.photoResp,
    this.mobResp,
  });

  factory MPrivacyInfo.fromJson(Map<String, dynamic> json) => MPrivacyInfo(
        mobileprivacy: json["mobileprivacy"],
        photoprivacy: json["photoprivacy"],
        horoprivacy: json["horoprivacy"],
        horoResp: json["horo_resp"],
        photoResp: json["photo_resp"],
        mobResp: json["mob_resp"],
      );

  Map<String, dynamic> toJson() => {
        "mobileprivacy": mobileprivacy,
        "photoprivacy": photoprivacy,
        "horoprivacy": horoprivacy,
        "horo_resp": horoResp,
        "photo_resp": photoResp,
        "mob_resp": mobResp,
      };
}

class MSocioInfo {
  final String? casteName;
  final String? religionName;
  final String? religionId;
  final String? casteId;
  final String? denomination;
  final String? deno;
  final String? subcaste;
  final String? starId;
  final String? star;
  final String? gothram;
  final String? raasiId;
  final String? raasi;
  final String? manglik;
  final String? annualincome;
  final String? familyMembers;
  final String? familyHometown;
  final String? familyLivingcity;
  final String? familyType;
  final String? familyValues;
  final String? familyStatus;
  final String? familyBrothersMarried;
  final String? familyBrothersUnmarried;
  final String? familySistersUnmarried;
  final String? familySistersMarried;
  final String? familyDetails;
  final String? fatherName;
  final String? motherName;
  final String? fatherOccupationId;
  final String? motherOccupationId;
  final String? diet;
  final String? dietId;
  final String? drink;
  final String? smoke;
  final String? interests;
  final String? assets;
  final String? interestOnPets;


  MSocioInfo( {
    this.casteName,
    this.religionName,
    this.religionId,
    this.casteId,
    this.denomination,
    this.deno,
    this.subcaste,
    this.starId,
    this.star,
    this.gothram,
    this.raasiId,
    this.raasi,
    this.manglik,
    this.annualincome,
    this.familyMembers,
    this.familyHometown,
    this.familyLivingcity,
    this.familyType,
    this.familyValues,
    this.familyStatus,
    this.familyBrothersMarried,
    this.familyBrothersUnmarried,
    this.familySistersUnmarried,
    this.familySistersMarried,
    this.familyDetails,
    this.fatherName,
    this.motherName,
    this.fatherOccupationId,
    this.motherOccupationId,
    this.diet,
    this.dietId,
    this.drink,
    this.smoke,
    this.interests,
    this.assets,
    this.interestOnPets,
  });

  factory MSocioInfo.fromJson(Map<String, dynamic> json) => MSocioInfo(
        casteName: json["caste_name"],
        religionName: json["religion_name"],
        religionId: json["religion_id"],
        casteId: json["caste_id"],
        denomination: json["denomination"],
        deno: json["deno"],
        subcaste: json["subcaste"],
        starId: json["star_id"],
        star: json["star"],
        gothram: json["gothram"],
        raasiId: json["raasi_id"],
        raasi: json["raasi"],
        manglik: json["manglik"],
        annualincome: json["annualincome"],
        familyMembers: json["family_members"],
        familyHometown: json["family_hometown"],
        familyLivingcity: json["family_livingcity"],
        familyType: json["family_type"],
        familyValues: json["family_values"],
        familyStatus: json["family_status"],
        familyBrothersMarried: json["family_brothers_married"],
        familyBrothersUnmarried: json["family_brothers_unmarried"],
        familySistersUnmarried: json["family_sisters_unmarried"],
        familySistersMarried: json["family_sisters_married"],
        familyDetails: json["family_details"],
        fatherName: json["father_name"],
        motherName: json["mother_name"],
        fatherOccupationId: json["father_occupation_id"],
        motherOccupationId: json["mother_occupation_id"],
        diet: json["diet"],
        dietId: json["diet_id"],
        drink: json["drink"],
        smoke: json["smoke"],
        interests: json["interests"],
        assets: json["assets"],
        interestOnPets: json["interest_on_pets"],
      );

  Map<String, dynamic> toJson() => {
        "caste_name": casteName,
        "religion_name": religionName,
        "religion_id": religionId,
        "caste_id": casteId,
        "denomination": denomination,
        "deno": deno,
        "subcaste": subcaste,
        "star_id": starId,
        "star": star,
        "gothram": gothram,
        "raasi_id": raasiId,
        "raasi": raasi,
        "manglik": manglik,
        "annualincome": annualincome,
        "family_members": familyMembers,
        "family_hometown": familyHometown,
        "family_livingcity": familyLivingcity,
        "family_type": familyType,
        "family_values": familyValues,
        "family_status": familyStatus,
        "family_brothers_married": familyBrothersMarried,
        "family_brothers_unmarried": familyBrothersUnmarried,
        "family_sisters_unmarried": familySistersUnmarried,
        "family_sisters_married": familySistersMarried,
        "family_details": familyDetails,
        "father_name": fatherName,
        "mother_name": motherName,
        "father_occupation_id": fatherOccupationId,
        "mother_occupation_id": motherOccupationId,
        "diet": diet,
        "diet_id": dietId,
        "drink": drink,
        "smoke": smoke,
        "interests": interests,
        "assets": assets,
        "interest_on_pets": interestOnPets,
      };
}
