import 'package:pellipandiri/models/afterloginhomeresponsemodel.dart';
import 'package:pellipandiri/models/loginsuccessresponse.dart';

class PPSingletonClass {
  static final PPSingletonClass instance = PPSingletonClass._internal();

  // using a factory is important
  // because it promises to return _an_ object of this type
  // but it doesn't promise to make a new one.
  factory PPSingletonClass() => instance;

  // This named constructor is the "real" constructor
  // It'll be called exactly once, by the static property assignment above
  // it's also private, so it can only be called in this class
  PPSingletonClass._internal() {
    // initialization logic
  }

  AfterLoginHomeData? afterLoginHomeData;

  UserModel? loggedInUser;

  String userLanguageCode = 'en';
}
