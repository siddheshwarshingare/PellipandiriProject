// To parse this JSON data, do
//
//     final getRequestsResponseModel = getRequestsResponseModelFromJson(jsonString);

import 'dart:convert';

import 'package:pellipandiri/services/apiservice.dart';

GetRequestsResponseModel getRequestsResponseModelFromJson(String str) =>
    GetRequestsResponseModel.fromJson(json.decode(str));

String getRequestsResponseModelToJson(GetRequestsResponseModel data) =>
    json.encode(data.toJson());

class GetRequestsResponseModel {
  final int? status;
  final List<PPAPIErrorModel>? errorDetails;
  final List<RequestMessageDataModel>? data;

  GetRequestsResponseModel({
    this.status,
    this.errorDetails,
    this.data,
  });

  factory GetRequestsResponseModel.fromJson(Map<String, dynamic> json) =>
      GetRequestsResponseModel(
        status: json["status"],
        errorDetails: json["errorDetails"] == null
            ? []
            : List<PPAPIErrorModel>.from(
                json["errorDetails"]!.map((x) => PPAPIErrorModel.fromJson(x))),
        // data: json["data"] == null
        //     ? []
        //     : List<RequestMessageData>.from(json["data"]!.map((x) =>
        //         Map.from(x).map((k, v) => MapEntry<String, String?>(k, v)))),
        data: json["data"] == null
            ? []
            : List<RequestMessageDataModel>.from(
                json["data"]!.map((x) => RequestMessageDataModel.fromJson(x))),
        //  json['data'].forEach((v) {
        //     data!.add(RequestMessageData.fromJson(v));
        //   }),
      );

  Map<String, dynamic> toJson() => {
        "status": status,
        "errorDetails": errorDetails == null
            ? []
            : List<dynamic>.from(errorDetails!.map((x) => x)),
        "data": data == null ? [] : List<dynamic>.from(data!.map((x) => x)),
      };
}

class RequestMessageDataModel {
  String? registerId;
  String? profileId;
  String? password;
  String? name;
  String? dob;
  String? tob;
  String? age;
  String? gender;
  String? maritialstatus;
  String? childstatus;
  String? religionId;
  String? denomination;
  String? casteId;
  String? subcaste;
  String? religiousvalue;
  String? citizenship;
  String? livingin;
  String? stateId;
  String? stateOther;
  String? residingCity;
  String? residingOtherCity;
  String? hasphoto;
  String? hasvideo;
  String? photopassword;
  String? isprotected;
  String? hasastro;
  String? datecreated;
  String? datemodified;
  String? lastVisited;
  String? validUpto;
  String? validUptoTime;
  String? graceTime;
  String? dateDeactivated;
  String? dateRejected;
  String? dateHold;
  String? dateDeleted;
  String? dateAutodeactivated;
  String? memberStatus;
  String? featuredMember;
  String? ignoreList;
  String? blockList;
  String? isactive;
  String? status;
  String? deleted;
  String? expressinterest;
  String? viewcount;
  String? generatedPassword;
  String? dateActivated;
  String? loginstatus;
  String? viewContactsLimit;
  String? pmLimit;
  String? registeredIp;
  String? pVStatus;
  String? agentEmpDetails;
  String? agentEmpName;
  String? agentEmpArea;
  String? agentEmpCode;
  String? agentEmpMobile;
  String? agentEmpDate;
  String? enrolledBy;
  String? registerFrom;
  String? offlineEmpid;
  String? offlineEmpname;
  String? offlineEmpremarks;
  String? facebiikLink;
  String? linkedinLink;
  String? privacyAccess;
  String? tempCountry;
  String? tempState;
  String? tempCity;
  String? tempTown;
  String? tempPincode;
  String? pincode;
  String? town;
  String? isTempPermentSame;
  String? profileinfoId;
  String? bloodgroup;
  String? heightId;
  String? weight;
  String? bodytype;
  String? physicalstatus;
  String? complextion;
  String? mothertongue;
  String? canSpeak;
  String? canSpeakLang;
  String? placeofbirth;
  String? diet;
  String? smoke;
  String? drink;
  String? starId;
  String? raasiId;
  String? gothram;
  String? manglik;
  String? qualificationId;
  String? disciplineId;
  String? occupationId;
  String? designation;
  String? employedIn;
  String? employmentLocation;
  String? occupationDetails;
  String? qualification;
  String? annualincomeId;
  String? annualincome;
  String? residingstatusCode;
  String? email;
  String? emailDisplayStatus;
  String? mobile;
  String? mobileDisplayStatus;
  String? countrycode;
  String? areacode;
  String? phoneno;
  String? phoneDisplayStatus;
  String? familyValues;
  String? familyType;
  String? familyStatus;
  String? familyBrothersMarried;
  String? familyBrothersUnmarried;
  String? familySistersMarried;
  String? familySistersUnmarried;
  String? profileSummary;
  String? interestHobbies;
  String? familyDetails;
  String? descFlag;
  String? contactPerson;
  String? contactAddress;
  String? contactRelationship;
  String? reference1Name;
  String? reference1Tele;
  String? reference1Address;
  String? reference2Name;
  String? reference2Tele;
  String? reference2Address;
  String? registerby;
  String? fatherOccupationId;
  String? motherOccupationId;
  String? college;
  String? university;
  String? placeofstudy;
  String? yearofpassing;
  String? totalWorkExperiance;
  String? familyMembers;
  String? familyIncome;
  String? familyHometown;
  String? familyLivingcity;
  String? hobbies;
  String? interests;
  String? assets;
  String? aboutMe;
  String? interestOnPets;
  String? healthInfo;
  String? aboutPhysicalStatus;
  String? specialization;
  String? companyName;
  String? fatherName;
  String? motherName;
  String? otherContactPerson;
  String? otherContactPersonRelationToBrideGroom;
  String? otherContactPersonPhonenum;
  String? otherContactPersonAddress;
  String? isEmailVerified;
  String? familyIncometype;
  String? requestId;
  String? requestFrom;
  String? requestTo;
  String? requestType;

  RequestMessageDataModel(
      {this.registerId,
      this.profileId,
      this.password,
      this.name,
      this.dob,
      this.tob,
      this.age,
      this.gender,
      this.maritialstatus,
      this.childstatus,
      this.religionId,
      this.denomination,
      this.casteId,
      this.subcaste,
      this.religiousvalue,
      this.citizenship,
      this.livingin,
      this.stateId,
      this.stateOther,
      this.residingCity,
      this.residingOtherCity,
      this.hasphoto,
      this.hasvideo,
      this.photopassword,
      this.isprotected,
      this.hasastro,
      this.datecreated,
      this.datemodified,
      this.lastVisited,
      this.validUpto,
      this.validUptoTime,
      this.graceTime,
      this.dateDeactivated,
      this.dateRejected,
      this.dateHold,
      this.dateDeleted,
      this.dateAutodeactivated,
      this.memberStatus,
      this.featuredMember,
      this.ignoreList,
      this.blockList,
      this.isactive,
      this.status,
      this.deleted,
      this.expressinterest,
      this.viewcount,
      this.generatedPassword,
      this.dateActivated,
      this.loginstatus,
      this.viewContactsLimit,
      this.pmLimit,
      this.registeredIp,
      this.pVStatus,
      this.agentEmpDetails,
      this.agentEmpName,
      this.agentEmpArea,
      this.agentEmpCode,
      this.agentEmpMobile,
      this.agentEmpDate,
      this.enrolledBy,
      this.registerFrom,
      this.offlineEmpid,
      this.offlineEmpname,
      this.offlineEmpremarks,
      this.facebiikLink,
      this.linkedinLink,
      this.privacyAccess,
      this.tempCountry,
      this.tempState,
      this.tempCity,
      this.tempTown,
      this.tempPincode,
      this.pincode,
      this.town,
      this.isTempPermentSame,
      this.profileinfoId,
      this.bloodgroup,
      this.heightId,
      this.weight,
      this.bodytype,
      this.physicalstatus,
      this.complextion,
      this.mothertongue,
      this.canSpeak,
      this.canSpeakLang,
      this.placeofbirth,
      this.diet,
      this.smoke,
      this.drink,
      this.starId,
      this.raasiId,
      this.gothram,
      this.manglik,
      this.qualificationId,
      this.disciplineId,
      this.occupationId,
      this.designation,
      this.employedIn,
      this.employmentLocation,
      this.occupationDetails,
      this.qualification,
      this.annualincomeId,
      this.annualincome,
      this.residingstatusCode,
      this.email,
      this.emailDisplayStatus,
      this.mobile,
      this.mobileDisplayStatus,
      this.countrycode,
      this.areacode,
      this.phoneno,
      this.phoneDisplayStatus,
      this.familyValues,
      this.familyType,
      this.familyStatus,
      this.familyBrothersMarried,
      this.familyBrothersUnmarried,
      this.familySistersMarried,
      this.familySistersUnmarried,
      this.profileSummary,
      this.interestHobbies,
      this.familyDetails,
      this.descFlag,
      this.contactPerson,
      this.contactAddress,
      this.contactRelationship,
      this.reference1Name,
      this.reference1Tele,
      this.reference1Address,
      this.reference2Name,
      this.reference2Tele,
      this.reference2Address,
      this.registerby,
      this.fatherOccupationId,
      this.motherOccupationId,
      this.college,
      this.university,
      this.placeofstudy,
      this.yearofpassing,
      this.totalWorkExperiance,
      this.familyMembers,
      this.familyIncome,
      this.familyHometown,
      this.familyLivingcity,
      this.hobbies,
      this.interests,
      this.assets,
      this.aboutMe,
      this.interestOnPets,
      this.healthInfo,
      this.aboutPhysicalStatus,
      this.specialization,
      this.companyName,
      this.fatherName,
      this.motherName,
      this.otherContactPerson,
      this.otherContactPersonRelationToBrideGroom,
      this.otherContactPersonPhonenum,
      this.otherContactPersonAddress,
      this.isEmailVerified,
      this.familyIncometype,
      this.requestId,
      this.requestFrom,
      this.requestTo,
      this.requestType});

  RequestMessageDataModel.fromJson(Map<String, dynamic> json) {
    registerId = json['register_id'];
    profileId = json['profile_id'];
    password = json['password'];
    name = json['name'];
    dob = json['dob'];
    tob = json['tob'];
    age = json['age'];
    gender = json['gender'];
    maritialstatus = json['maritialstatus'];
    childstatus = json['childstatus'];
    religionId = json['religion_id'];
    denomination = json['denomination'];
    casteId = json['caste_id'];
    subcaste = json['subcaste'];
    religiousvalue = json['religiousvalue'];
    citizenship = json['citizenship'];
    livingin = json['livingin'];
    stateId = json['state_id'];
    stateOther = json['state_other'];
    residingCity = json['residing_city'];
    residingOtherCity = json['residing_other_city'];
    hasphoto = json['hasphoto'];
    hasvideo = json['hasvideo'];
    photopassword = json['photopassword'];
    isprotected = json['isprotected'];
    hasastro = json['hasastro'];
    datecreated = json['datecreated'];
    datemodified = json['datemodified'];
    lastVisited = json['last_visited'];
    validUpto = json['valid_upto'];
    validUptoTime = json['valid_upto_time'];
    graceTime = json['grace_time'];
    dateDeactivated = json['date_deactivated'];
    dateRejected = json['date_rejected'];
    dateHold = json['date_hold'];
    dateDeleted = json['date_deleted'];
    dateAutodeactivated = json['date_autodeactivated'];
    memberStatus = json['member_status'];
    featuredMember = json['featured_member'];
    ignoreList = json['ignore_list'];
    blockList = json['block_list'];
    isactive = json['isactive'];
    status = json['status'];
    deleted = json['deleted'];
    expressinterest = json['expressinterest'];
    viewcount = json['viewcount'];
    generatedPassword = json['generated_password'];
    dateActivated = json['date_activated'];
    loginstatus = json['loginstatus'];
    viewContactsLimit = json['view_contacts_limit'];
    pmLimit = json['pm_limit'];
    registeredIp = json['registered_ip'];
    pVStatus = json['PV_status'];
    agentEmpDetails = json['agent_emp_details'];
    agentEmpName = json['agent_emp_name'];
    agentEmpArea = json['agent_emp_area'];
    agentEmpCode = json['agent_emp_code'];
    agentEmpMobile = json['agent_emp_mobile'];
    agentEmpDate = json['agent_emp_date'];
    enrolledBy = json['enrolled_by'];
    registerFrom = json['register_from'];
    offlineEmpid = json['offline_empid'];
    offlineEmpname = json['offline_empname'];
    offlineEmpremarks = json['offline_empremarks'];
    facebiikLink = json['facebiik_link'];
    linkedinLink = json['linkedin_link'];
    privacyAccess = json['privacy_access'];
    tempCountry = json['temp_country'];
    tempState = json['temp_state'];
    tempCity = json['temp_city'];
    tempTown = json['temp_town'];
    tempPincode = json['temp_pincode'];
    pincode = json['pincode'];
    town = json['town'];
    isTempPermentSame = json['is_temp_perment_same'];
    profileinfoId = json['profileinfo_id'];
    bloodgroup = json['bloodgroup'];
    heightId = json['height_id'];
    weight = json['weight'];
    bodytype = json['bodytype'];
    physicalstatus = json['physicalstatus'];
    complextion = json['complextion'];
    mothertongue = json['mothertongue'];
    canSpeak = json['can_speak'];
    canSpeakLang = json['can_speak_lang'];
    placeofbirth = json['placeofbirth'];
    diet = json['diet'];
    smoke = json['smoke'];
    drink = json['drink'];
    starId = json['star_id'];
    raasiId = json['raasi_id'];
    gothram = json['gothram'];
    manglik = json['manglik'];
    qualificationId = json['qualification_id'];
    disciplineId = json['discipline_id'];
    occupationId = json['occupation_id'];
    designation = json['designation'];
    employedIn = json['employed_in'];
    employmentLocation = json['employment_location'];
    occupationDetails = json['occupation_details'];
    qualification = json['qualification'];
    annualincomeId = json['annualincome_id'];
    annualincome = json['annualincome'];
    residingstatusCode = json['residingstatus_code'];
    email = json['email'];
    emailDisplayStatus = json['email_display_status'];
    mobile = json['mobile'];
    mobileDisplayStatus = json['mobile_display_status'];
    countrycode = json['countrycode'];
    areacode = json['areacode'];
    phoneno = json['phoneno'];
    phoneDisplayStatus = json['phone_display_status'];
    familyValues = json['family_values'];
    familyType = json['family_type'];
    familyStatus = json['family_status'];
    familyBrothersMarried = json['family_brothers_married'];
    familyBrothersUnmarried = json['family_brothers_unmarried'];
    familySistersMarried = json['family_sisters_married'];
    familySistersUnmarried = json['family_sisters_unmarried'];
    profileSummary = json['profile_summary'];
    interestHobbies = json['interest_hobbies'];
    familyDetails = json['family_details'];
    descFlag = json['desc_flag'];
    contactPerson = json['contact_person'];
    contactAddress = json['contact_address'];
    contactRelationship = json['contact_relationship'];
    reference1Name = json['reference1_name'];
    reference1Tele = json['reference1_tele'];
    reference1Address = json['reference1_address'];
    reference2Name = json['reference2_name'];
    reference2Tele = json['reference2_tele'];
    reference2Address = json['reference2_address'];
    registerby = json['registerby'];
    fatherOccupationId = json['father_occupation_id'];
    motherOccupationId = json['mother_occupation_id'];
    college = json['college'];
    university = json['university'];
    placeofstudy = json['placeofstudy'];
    yearofpassing = json['yearofpassing'];
    totalWorkExperiance = json['total_work_experiance'];
    familyMembers = json['family_members'];
    familyIncome = json['family_income'];
    familyHometown = json['family_hometown'];
    familyLivingcity = json['family_livingcity'];
    hobbies = json['hobbies'];
    interests = json['interests'];
    assets = json['assets'];
    aboutMe = json['about_me'];
    interestOnPets = json['interest_on_pets'];
    healthInfo = json['health_info'];
    aboutPhysicalStatus = json['about_physical_status'];
    specialization = json['specialization'];
    companyName = json['company_name'];
    fatherName = json['father_name'];
    motherName = json['mother_name'];
    otherContactPerson = json['other_contact_person'];
    otherContactPersonRelationToBrideGroom =
        json['other_contact_person_relation_to_bride/groom'];
    otherContactPersonPhonenum = json['other_contact_person_phonenum'];
    otherContactPersonAddress = json['other_contact_person_address'];
    isEmailVerified = json['is_email_verified'];
    familyIncometype = json['family_incometype'];
    requestId = json['request_id'];
    requestFrom = json['request_from'];
    requestTo = json['request_to'];
    requestType = json['request_type'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['register_id'] = registerId;
    data['profile_id'] = profileId;
    data['password'] = password;
    data['name'] = name;
    data['dob'] = dob;
    data['tob'] = tob;
    data['age'] = age;
    data['gender'] = gender;
    data['maritialstatus'] = maritialstatus;
    data['childstatus'] = childstatus;
    data['religion_id'] = religionId;
    data['denomination'] = denomination;
    data['caste_id'] = casteId;
    data['subcaste'] = subcaste;
    data['religiousvalue'] = religiousvalue;
    data['citizenship'] = citizenship;
    data['livingin'] = livingin;
    data['state_id'] = stateId;
    data['state_other'] = stateOther;
    data['residing_city'] = residingCity;
    data['residing_other_city'] = residingOtherCity;
    data['hasphoto'] = hasphoto;
    data['hasvideo'] = hasvideo;
    data['photopassword'] = photopassword;
    data['isprotected'] = isprotected;
    data['hasastro'] = hasastro;
    data['datecreated'] = datecreated;
    data['datemodified'] = datemodified;
    data['last_visited'] = lastVisited;
    data['valid_upto'] = validUpto;
    data['valid_upto_time'] = validUptoTime;
    data['grace_time'] = graceTime;
    data['date_deactivated'] = dateDeactivated;
    data['date_rejected'] = dateRejected;
    data['date_hold'] = dateHold;
    data['date_deleted'] = dateDeleted;
    data['date_autodeactivated'] = dateAutodeactivated;
    data['member_status'] = memberStatus;
    data['featured_member'] = featuredMember;
    data['ignore_list'] = ignoreList;
    data['block_list'] = blockList;
    data['isactive'] = isactive;
    data['status'] = status;
    data['deleted'] = deleted;
    data['expressinterest'] = expressinterest;
    data['viewcount'] = viewcount;
    data['generated_password'] = generatedPassword;
    data['date_activated'] = dateActivated;
    data['loginstatus'] = loginstatus;
    data['view_contacts_limit'] = viewContactsLimit;
    data['pm_limit'] = pmLimit;
    data['registered_ip'] = registeredIp;
    data['PV_status'] = pVStatus;
    data['agent_emp_details'] = agentEmpDetails;
    data['agent_emp_name'] = agentEmpName;
    data['agent_emp_area'] = agentEmpArea;
    data['agent_emp_code'] = agentEmpCode;
    data['agent_emp_mobile'] = agentEmpMobile;
    data['agent_emp_date'] = agentEmpDate;
    data['enrolled_by'] = enrolledBy;
    data['register_from'] = registerFrom;
    data['offline_empid'] = offlineEmpid;
    data['offline_empname'] = offlineEmpname;
    data['offline_empremarks'] = offlineEmpremarks;
    data['facebiik_link'] = facebiikLink;
    data['linkedin_link'] = linkedinLink;
    data['privacy_access'] = privacyAccess;
    data['temp_country'] = tempCountry;
    data['temp_state'] = tempState;
    data['temp_city'] = tempCity;
    data['temp_town'] = tempTown;
    data['temp_pincode'] = tempPincode;
    data['pincode'] = pincode;
    data['town'] = town;
    data['is_temp_perment_same'] = isTempPermentSame;
    data['profileinfo_id'] = profileinfoId;
    data['bloodgroup'] = bloodgroup;
    data['height_id'] = heightId;
    data['weight'] = weight;
    data['bodytype'] = bodytype;
    data['physicalstatus'] = physicalstatus;
    data['complextion'] = complextion;
    data['mothertongue'] = mothertongue;
    data['can_speak'] = canSpeak;
    data['can_speak_lang'] = canSpeakLang;
    data['placeofbirth'] = placeofbirth;
    data['diet'] = diet;
    data['smoke'] = smoke;
    data['drink'] = drink;
    data['star_id'] = starId;
    data['raasi_id'] = raasiId;
    data['gothram'] = gothram;
    data['manglik'] = manglik;
    data['qualification_id'] = qualificationId;
    data['discipline_id'] = disciplineId;
    data['occupation_id'] = occupationId;
    data['designation'] = designation;
    data['employed_in'] = employedIn;
    data['employment_location'] = employmentLocation;
    data['occupation_details'] = occupationDetails;
    data['qualification'] = qualification;
    data['annualincome_id'] = annualincomeId;
    data['annualincome'] = annualincome;
    data['residingstatus_code'] = residingstatusCode;
    data['email'] = email;
    data['email_display_status'] = emailDisplayStatus;
    data['mobile'] = mobile;
    data['mobile_display_status'] = mobileDisplayStatus;
    data['countrycode'] = countrycode;
    data['areacode'] = areacode;
    data['phoneno'] = phoneno;
    data['phone_display_status'] = phoneDisplayStatus;
    data['family_values'] = familyValues;
    data['family_type'] = familyType;
    data['family_status'] = familyStatus;
    data['family_brothers_married'] = familyBrothersMarried;
    data['family_brothers_unmarried'] = familyBrothersUnmarried;
    data['family_sisters_married'] = familySistersMarried;
    data['family_sisters_unmarried'] = familySistersUnmarried;
    data['profile_summary'] = profileSummary;
    data['interest_hobbies'] = interestHobbies;
    data['family_details'] = familyDetails;
    data['desc_flag'] = descFlag;
    data['contact_person'] = contactPerson;
    data['contact_address'] = contactAddress;
    data['contact_relationship'] = contactRelationship;
    data['reference1_name'] = reference1Name;
    data['reference1_tele'] = reference1Tele;
    data['reference1_address'] = reference1Address;
    data['reference2_name'] = reference2Name;
    data['reference2_tele'] = reference2Tele;
    data['reference2_address'] = reference2Address;
    data['registerby'] = registerby;
    data['father_occupation_id'] = fatherOccupationId;
    data['mother_occupation_id'] = motherOccupationId;
    data['college'] = college;
    data['university'] = university;
    data['placeofstudy'] = placeofstudy;
    data['yearofpassing'] = yearofpassing;
    data['total_work_experiance'] = totalWorkExperiance;
    data['family_members'] = familyMembers;
    data['family_income'] = familyIncome;
    data['family_hometown'] = familyHometown;
    data['family_livingcity'] = familyLivingcity;
    data['hobbies'] = hobbies;
    data['interests'] = interests;
    data['assets'] = assets;
    data['about_me'] = aboutMe;
    data['interest_on_pets'] = interestOnPets;
    data['health_info'] = healthInfo;
    data['about_physical_status'] = aboutPhysicalStatus;
    data['specialization'] = specialization;
    data['company_name'] = companyName;
    data['father_name'] = fatherName;
    data['mother_name'] = motherName;
    data['other_contact_person'] = otherContactPerson;
    data['other_contact_person_relation_to_bride/groom'] =
        otherContactPersonRelationToBrideGroom;
    data['other_contact_person_phonenum'] = otherContactPersonPhonenum;
    data['other_contact_person_address'] = otherContactPersonAddress;
    data['is_email_verified'] = isEmailVerified;
    data['family_incometype'] = familyIncometype;
    data['request_id'] = requestId;
    data['request_from'] = requestFrom;
    data['request_to'] = requestTo;
    data['request_type'] = requestType;
    return data;
  }
}
