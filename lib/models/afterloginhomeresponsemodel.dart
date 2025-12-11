// To parse this JSON data, do
//
//     final afterLoginHomeWebResponseModel = afterLoginHomeWebResponseModelFromJson(jsonString);

import 'dart:convert';

import 'package:pellipandiri/services/apiservice.dart';

AfterLoginHomeWebResponseModel afterLoginHomeWebResponseModelFromJson(
        String str) =>
    AfterLoginHomeWebResponseModel.fromJson(json.decode(str));

String afterLoginHomeWebResponseModelToJson(
        AfterLoginHomeWebResponseModel data) =>
    json.encode(data.toJson());

class AfterLoginHomeWebResponseModel {
  final int? status;
  final List<PPAPIErrorModel>? errorDetails;
  final AfterLoginHomeData? data;

  AfterLoginHomeWebResponseModel({
    this.status,
    this.errorDetails,
    this.data,
  });

  factory AfterLoginHomeWebResponseModel.fromJson(Map<String, dynamic> json) =>
      AfterLoginHomeWebResponseModel(
        status: json["status"],
        errorDetails: json["errorDetails"] == null
            ? []
            : List<PPAPIErrorModel>.from(
                json["errorDetails"]!.map((x) => PPAPIErrorModel.fromJson(x))),
        data: json["data"] == null
            ? null
            : AfterLoginHomeData.fromJson(json["data"]),
      );

  Map<String, dynamic> toJson() => {
        "status": status,
        "errorDetails": errorDetails == null
            ? []
            : List<dynamic>.from(errorDetails!.map((x) => x)),
        "data": data?.toJson(),
      };
}

class AfterLoginHomeData {
  final BasicInfo? basicInfo;
  final SocioInfo? socioInfo;
  final EducationInfo? educationInfo;
  final PrivacyInfo? privacyInfo;
  final String? horoInfo;
  final LocationInfo? locationInfo;
  final PartnerDetails? partnerDetails;
  final ProfileComplete? profileComplete;

  AfterLoginHomeData({
    this.basicInfo,
    this.socioInfo,
    this.educationInfo,
    this.privacyInfo,
    this.horoInfo,
    this.locationInfo,
    this.partnerDetails,
    this.profileComplete,
  });

  factory AfterLoginHomeData.fromJson(Map<String, dynamic> json) =>
      AfterLoginHomeData(
        basicInfo: json["basic_info"] == null
            ? null
            : BasicInfo.fromJson(json["basic_info"]),
        socioInfo: json["socio_info"] == null
            ? null
            : SocioInfo.fromJson(json["socio_info"]),
        educationInfo: json["education_info"] == null
            ? null
            : EducationInfo.fromJson(json["education_info"]),
        privacyInfo: json["privacy_info"] == null
            ? null
            : PrivacyInfo.fromJson(json["privacy_info"]),
        horoInfo: json["horo_info"],
        locationInfo: json["location_info"] == null
            ? null
            : LocationInfo.fromJson(json["location_info"]),
        partnerDetails: ((json["partner_details"] == null) ||
                (json["partner_details"] == ""))
            ? null
            : PartnerDetails.fromJson(json["partner_details"]),
        profileComplete: json["profileComplete"] == null
            ? null
            : ProfileComplete.fromJson(json["profileComplete"]),
      );

  Map<String, dynamic> toJson() => {
        "basic_info": basicInfo?.toJson(),
        "socio_info": socioInfo?.toJson(),
        "education_info": educationInfo?.toJson(),
        "privacy_info": privacyInfo?.toJson(),
        "horo_info": horoInfo,
        "location_info": locationInfo?.toJson(),
        "partner_details": partnerDetails?.toJson(),
        "profileComplete": profileComplete?.toJson(),
      };
}

class BasicInfo {
  final String regid;
  final String profileid;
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

  BasicInfo({
    required this.regid,
    required this.profileid,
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
  });

  factory BasicInfo.fromJson(Map<String, dynamic> json) => BasicInfo(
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
      };
}

class EducationInfo {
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
  final String? totalWorkExperiance;
  final String? countryName;
  final String? companyName;

  EducationInfo({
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
    this.totalWorkExperiance,
    this.countryName,
    this.companyName,
  });

  factory EducationInfo.fromJson(Map<String, dynamic> json) => EducationInfo(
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
        totalWorkExperiance: json["total_work_experiance"],
        countryName: json["country_name"],
        companyName: json["company_name"],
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
        "total_work_experiance": totalWorkExperiance,
        "country_name": countryName,
        "company_name": companyName,
      };
}

class LocationInfo {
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
  final String? otherContactPersonPhonenum;
  final String? countrycode1;
  final String? areacode1;
  final String? livingid;
  final String? living;
  final String? residingstatusCode;
  final String? facebiikLink;
  final String? linkedinLink;
  final String? fatherOccupation;
  final String? motherOccupation;
  final String? permaAddress;
  final String? tempAddress;

  LocationInfo({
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
    this.otherContactPersonPhonenum,
    this.countrycode1,
    this.areacode1,
    this.livingid,
    this.living,
    this.residingstatusCode,
    this.facebiikLink,
    this.linkedinLink,
    this.fatherOccupation,
    this.motherOccupation,
    this.permaAddress,
    this.tempAddress,
  });

  factory LocationInfo.fromJson(Map<String, dynamic> json) => LocationInfo(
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
        otherContactPersonPhonenum: json["other_contact_person_phonenum"],
        countrycode1: json["countrycode1"],
        areacode1: json["areacode1"],
        livingid: json["livingid"],
        living: json["living"],
        residingstatusCode: json["residingstatus_code"],
        facebiikLink: json["facebiik_link"],
        linkedinLink: json["linkedin_link"],
        fatherOccupation: json["father_occupation"],
        motherOccupation: json["mother_occupation"],
        permaAddress: json["perma_address"],
        tempAddress: json["temp_address"],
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
        "other_contact_person_phonenum": otherContactPersonPhonenum,
        "countrycode1": countrycode1,
        "areacode1": areacode1,
        "livingid": livingid,
        "living": living,
        "residingstatus_code": residingstatusCode,
        "facebiik_link": facebiikLink,
        "linkedin_link": linkedinLink,
        "father_occupation": fatherOccupation,
        "mother_occupation": motherOccupation,
        "perma_address": permaAddress,
        "temp_address": tempAddress,
      };
}

class PartnerDetails {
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
  final String? partnerInterestsPets;
  final String? partnerResidingCity;
  final String? partnerFamilyType;
  final String? denomination;
  PartnerDetails({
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
    this.partnerInterestsPets,
    this.partnerResidingCity,
    this.partnerFamilyType,
    this.denomination,
  });

  factory PartnerDetails.fromJson(Map<String, dynamic> json) => PartnerDetails(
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
        partnerInterestsPets: json["partner_interests_pets"],
        partnerResidingCity: json["partner_residing_city"],
        partnerFamilyType: json["partner_family_type"],
        denomination: json["denomination"],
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
        "partner_interests_pets": partnerInterestsPets,
        "partner_residing_city": partnerResidingCity,
        "partner_family_type": partnerFamilyType,
        "denomination": denomination,
      };
}

class PrivacyInfo {
  final String? mobileprivacy;
  final String? photoprivacy;
  final String? horoprivacy;
  final String? horoResp;
  final String? photoResp;
  final String? mobResp;

  PrivacyInfo({
    this.mobileprivacy,
    this.photoprivacy,
    this.horoprivacy,
    this.horoResp,
    this.photoResp,
    this.mobResp,
  });

  factory PrivacyInfo.fromJson(Map<String, dynamic> json) => PrivacyInfo(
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

class ProfileComplete {
  final int? basicpercent;
  final int? edupercent;
  final int? familypercent;
  final int? sociopercent;
  final int? lifepercent;
  final int? partnerpercent;
  final int? contactpercent;
  final int? uploadpercent;
  final int? totalprogress;

  ProfileComplete({
    this.basicpercent,
    this.edupercent,
    this.familypercent,
    this.sociopercent,
    this.lifepercent,
    this.partnerpercent,
    this.contactpercent,
    this.uploadpercent,
    this.totalprogress,
  });

  factory ProfileComplete.fromJson(Map<String, dynamic> json) =>
      ProfileComplete(
        basicpercent: json["basicpercent"],
        edupercent: json["edupercent"],
        familypercent: json["familypercent"],
        sociopercent: json["sociopercent"],
        lifepercent: json["lifepercent"],
        partnerpercent: json["partnerpercent"],
        contactpercent: json["contactpercent"],
        uploadpercent: json["uploadpercent"],
        totalprogress: json["totalprogress"],
      );

  Map<String, dynamic> toJson() => {
        "basicpercent": basicpercent,
        "edupercent": edupercent,
        "familypercent": familypercent,
        "sociopercent": sociopercent,
        "lifepercent": lifepercent,
        "partnerpercent": partnerpercent,
        "contactpercent": contactpercent,
        "uploadpercent": uploadpercent,
        "totalprogress": totalprogress,
      };
}

class SocioInfo {
  final String? casteName;
  final String? religionName;
  final String? religionId;
  final String? casteId;
  final String? subcaste;
  final String? denomination;
  final String? starId;
  final String? star;
  final String? gothram;
  final String? raasiId;
  final String? raasi;
  final String? manglik;
  final String? annualincome;
  final String? familyMembers;
  final String? familyHometown;
  final String? familyIncome;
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
  final String? drink;
  final String? smoke;
  final String? interests;
  final String? assets;
  final String? interestOnPets;
  final String? familyIncometype;

  SocioInfo({
    this.casteName,
    this.religionName,
    this.religionId,
    this.casteId,
    this.subcaste,
    this.denomination,
    this.starId,
    this.star,
    this.gothram,
    this.raasiId,
    this.raasi,
    this.manglik,
    this.annualincome,
    this.familyMembers,
    this.familyHometown,
    this.familyIncome,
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
    this.drink,
    this.smoke,
    this.interests,
    this.assets,
    this.interestOnPets,
    this.familyIncometype,
  });

  factory SocioInfo.fromJson(Map<String, dynamic> json) => SocioInfo(
        casteName: json["caste_name"],
        religionName: json["religion_name"],
        religionId: json["religion_id"],
        casteId: json["caste_id"],
        subcaste: json["subcaste"],
        denomination: json["denomination"],
        starId: json["star_id"],
        star: json["star"],
        gothram: json["gothram"],
        raasiId: json["raasi_id"],
        raasi: json["raasi"],
        manglik: json["manglik"],
        annualincome: json["annualincome"],
        familyMembers: json["family_members"],
        familyHometown: json["family_hometown"],
        familyIncome: json["family_income"],
        familyLivingcity: json["family_livingcity"],
        familyType: json["family_type"],
        familyValues: json["family_values"],
        familyStatus: json["family_status"],
        familyBrothersMarried: json["family_brothers_married"].toString(),
        familyBrothersUnmarried: json["family_brothers_unmarried"].toString(),
        familySistersUnmarried: json["family_sisters_unmarried"].toString(),
        familySistersMarried: json["family_sisters_married"].toString(),
        familyDetails: json["family_details"],
        fatherName: json["father_name"],
        motherName: json["mother_name"],
        fatherOccupationId: json["father_occupation_id"],
        motherOccupationId: json["mother_occupation_id"],
        diet: json["diet"],
        drink: json["drink"],
        smoke: json["smoke"],
        interests: json["interests"],
        assets: json["assets"],
        interestOnPets: json["interest_on_pets"],
        familyIncometype: json["family_incometype"],
      );

  Map<String, dynamic> toJson() => {
        "caste_name": casteName,
        "religion_name": religionName,
        "religion_id": religionId,
        "caste_id": casteId,
        "subcaste": subcaste,
        "denomination": denomination,
        "star_id": starId,
        "star": star,
        "gothram": gothram,
        "raasi_id": raasiId,
        "raasi": raasi,
        "manglik": manglik,
        "annualincome": annualincome,
        "family_members": familyMembers,
        "family_hometown": familyHometown,
        "family_income": familyIncome,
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
        "drink": drink,
        "smoke": smoke,
        "interests": interests,
        "assets": assets,
        "interest_on_pets": interestOnPets,
        "family_incometype": familyIncometype,
      };
}

// To parse this JSON data, do
//
//     final afterLoginHomeMatchesResponseModel = afterLoginHomeMatchesResponseModelFromJson(jsonString);

AfterLoginHomeMatchesResponseModel afterLoginHomeMatchesResponseModelFromJson(
        String str) =>
    AfterLoginHomeMatchesResponseModel.fromJson(json.decode(str));

String afterLoginHomeMatchesResponseModelToJson(
        AfterLoginHomeMatchesResponseModel data) =>
    json.encode(data.toJson());

class AfterLoginHomeMatchesResponseModel {
  final int? status;
  final List<PPAPIErrorModel>? errorDetails;
  final List<MacthesData>? data;

  AfterLoginHomeMatchesResponseModel({
    this.status,
    this.errorDetails,
    this.data,
  });

  factory AfterLoginHomeMatchesResponseModel.fromJson(
          Map<String, dynamic> json) =>
      AfterLoginHomeMatchesResponseModel(
        status: json["status"],
        errorDetails: json["errorDetails"] == null
            ? []
            : List<PPAPIErrorModel>.from(
                json["errorDetails"]!.map((x) => PPAPIErrorModel.fromJson(x))),
        data: json["data"] == null
            ? []
            : List<MacthesData>.from(
                json["data"]!.map((x) => MacthesData.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "status": status,
        "errorDetails": errorDetails == null
            ? []
            : List<dynamic>.from(errorDetails!.map((x) => x)),
        "data": data == null
            ? []
            : List<dynamic>.from(data!.map((x) => x.toJson())),
      };
}

class MacthesData {
  final List<Memulike>? suitable;
  final List<Memulike>? memulike;
  final List<Memulike>? recent;
  final List<Memulike>? premium;

  MacthesData({
    this.suitable,
    this.memulike,
    this.recent,
    this.premium,
  });

  factory MacthesData.fromJson(Map<String, dynamic> json) => MacthesData(
        suitable: json["suitable"] == null
            ? []
            : List<Memulike>.from(
                json["suitable"]!.map((x) => Memulike.fromJson(x))),
        memulike: json["memulike"] == null
            ? []
            : List<Memulike>.from(
                json["memulike"]!.map((x) => Memulike.fromJson(x))),
        recent: json["recent"] == null
            ? []
            : List<Memulike>.from(
                json["recent"]!.map((x) => Memulike.fromJson(x))),
        premium: json["premium"] == null
            ? []
            : List<Memulike>.from(
                json["premium"]!.map((x) => Memulike.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "suitable": suitable == null
            ? []
            : List<dynamic>.from(suitable!.map((x) => x.toJson())),
        "memulike": memulike == null
            ? []
            : List<dynamic>.from(memulike!.map((x) => x.toJson())),
        "recent": recent == null
            ? []
            : List<dynamic>.from(recent!.map((x) => x.toJson())),
        "premium": recent == null
            ? []
            : List<dynamic>.from(recent!.map((x) => x.toJson())),
      };
}

class Memulike {
  final String? registerId;
  final String? profileId;
  final String? age;
  final String? mediumpath;
  final String? qualification;
  final String? gender;
  final String? occupation;
  final String? idvVerified;
  final String? title;
  final int? fev;
  final String? ccity;
  final String? status;

  Memulike({
    this.registerId,
    this.profileId,
    this.age,
    this.mediumpath,
    this.qualification,
    this.gender,
    this.occupation,
    this.idvVerified,
    this.title,
    this.fev,
    this.ccity,
    this.status,
  });

  factory Memulike.fromJson(Map<String, dynamic> json) => Memulike(
        registerId: json["register_id"],
        profileId: json["profile_id"],
        age: json["age"],
        mediumpath: json["mediumpath"],
        qualification: json["qualification"],
        gender: json["gender"],
        occupation: json["occupation"],
        idvVerified: json["idv_verified"],
        title: json["title"],
        fev: json["fev"],
        ccity: json["ccity"],
        status: json['status'],
      );

  Map<String, dynamic> toJson() => {
        "register_id": registerId,
        "profile_id": profileId,
        "age": age,
        "mediumpath": mediumpath,
        "qualification": qualification,
        "gender": gender,
        "occupation": occupation,
        "idv_verified": idvVerified,
        "title": title,
        "fev": fev,
        "ccity": ccity,
        'status': status
      };
}

// enum Gender { F, M }

// final genderValues = EnumValues({"F": Gender.F, "M": Gender.M});

// enum Title { bLINK, bLINK_1 }

// final titleValues =
//     EnumValues({"blink": Title.bLINK, "blink-1": Title.bLINK_1});

class EnumValues<T> {
  Map<String, T> map;
  late Map<T, String> reverseMap;

  EnumValues(this.map);

  Map<T, String> get reverse {
    reverseMap = map.map((k, v) => MapEntry(v, k));
    return reverseMap;
  }
}
