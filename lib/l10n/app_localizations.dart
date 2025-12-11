import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_te.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
      : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
    delegate,
    GlobalMaterialLocalizations.delegate,
    GlobalCupertinoLocalizations.delegate,
    GlobalWidgetsLocalizations.delegate,
  ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('te')
  ];

  /// No description provided for @a.
  ///
  /// In en, this message translates to:
  /// **'A-'**
  String get a;

  /// No description provided for @aadharcard.
  ///
  /// In en, this message translates to:
  /// **'Aadhar Card'**
  String get aadharcard;

  /// No description provided for @aadharnumber.
  ///
  /// In en, this message translates to:
  /// **'Aadhar Number'**
  String get aadharnumber;

  /// No description provided for @aasadulaasadula.
  ///
  /// In en, this message translates to:
  /// **'AASADULA / ASADULA'**
  String get aasadulaasadula;

  /// No description provided for @ab.
  ///
  /// In en, this message translates to:
  /// **'AB-'**
  String get ab;

  /// No description provided for @aboutme.
  ///
  /// In en, this message translates to:
  /// **'About Me'**
  String get aboutme;

  /// No description provided for @aboutpreferredpartner.
  ///
  /// In en, this message translates to:
  /// **'About Preferred Partner'**
  String get aboutpreferredpartner;

  /// No description provided for @aboutramojigroup.
  ///
  /// In en, this message translates to:
  /// **'About Ramoji Group'**
  String get aboutramojigroup;

  /// No description provided for @aboutus.
  ///
  /// In en, this message translates to:
  /// **'About Us'**
  String get aboutus;

  /// No description provided for @above.
  ///
  /// In en, this message translates to:
  /// **'Above'**
  String get above;

  /// No description provided for @accecpted.
  ///
  /// In en, this message translates to:
  /// **'Accecpted'**
  String get accecpted;

  /// No description provided for @accept.
  ///
  /// In en, this message translates to:
  /// **'Accept'**
  String get accept;

  /// No description provided for @acceptdecline.
  ///
  /// In en, this message translates to:
  /// **'Accept / Decline'**
  String get acceptdecline;

  /// No description provided for @accepted.
  ///
  /// In en, this message translates to:
  /// **'Accepted'**
  String get accepted;

  /// No description provided for @account.
  ///
  /// In en, this message translates to:
  /// **'Account'**
  String get account;

  /// No description provided for @accountant.
  ///
  /// In en, this message translates to:
  /// **'ACCOUNTANT'**
  String get accountant;

  /// No description provided for @accountingbankingfinance.
  ///
  /// In en, this message translates to:
  /// **'Accounting, Banking & Finance'**
  String get accountingbankingfinance;

  /// No description provided for @achukattalavandluachchukattuvaru.
  ///
  /// In en, this message translates to:
  /// **'ACHUKATTALAVANDLU / ACHCHUKATTUVARU'**
  String get achukattalavandluachchukattuvaru;

  /// No description provided for @actingprofessional.
  ///
  /// In en, this message translates to:
  /// **'ACTING PROFESSIONAL'**
  String get actingprofessional;

  /// No description provided for @actorartist.
  ///
  /// In en, this message translates to:
  /// **'ACTOR/ARTIST'**
  String get actorartist;

  /// No description provided for @add3photos.
  ///
  /// In en, this message translates to:
  /// **'Add 3 Photos'**
  String get add3photos;

  /// No description provided for @addharmi.
  ///
  /// In en, this message translates to:
  /// **'AdDharmi'**
  String get addharmi;

  /// No description provided for @addoreditphotos.
  ///
  /// In en, this message translates to:
  /// **'Add /Edit Photos'**
  String get addoreditphotos;

  /// No description provided for @addorupdateidproof.
  ///
  /// In en, this message translates to:
  /// **'Add/Update Id Proof'**
  String get addorupdateidproof;

  /// No description provided for @addphoto.
  ///
  /// In en, this message translates to:
  /// **' Add Photo '**
  String get addphoto;

  /// No description provided for @address.
  ///
  /// In en, this message translates to:
  /// **'Address'**
  String get address;

  /// No description provided for @addtofavourites.
  ///
  /// In en, this message translates to:
  /// **'Add to favourites'**
  String get addtofavourites;

  /// No description provided for @adiandhra.
  ///
  /// In en, this message translates to:
  /// **'ADI ANDHRA'**
  String get adiandhra;

  /// No description provided for @adidravida.
  ///
  /// In en, this message translates to:
  /// **'ADIDRAVIDA'**
  String get adidravida;

  /// No description provided for @adilabad.
  ///
  /// In en, this message translates to:
  /// **'ADILABAD'**
  String get adilabad;

  /// No description provided for @administrationhr.
  ///
  /// In en, this message translates to:
  /// **'Administration & HR'**
  String get administrationhr;

  /// No description provided for @administrationprofessional.
  ///
  /// In en, this message translates to:
  /// **'ADMINISTRATION PROFESSIONAL'**
  String get administrationprofessional;

  /// No description provided for @advancedsearch.
  ///
  /// In en, this message translates to:
  /// **'Advanced Search'**
  String get advancedsearch;

  /// No description provided for @advancesearch.
  ///
  /// In en, this message translates to:
  /// **'Advance search'**
  String get advancesearch;

  /// No description provided for @adventist.
  ///
  /// In en, this message translates to:
  /// **'ADVENTIST'**
  String get adventist;

  /// No description provided for @advertisingprofessional.
  ///
  /// In en, this message translates to:
  /// **'ADVERTISING PROFESSIONAL'**
  String get advertisingprofessional;

  /// No description provided for @affordablepackageswithdedicatedpersonalizedservices.
  ///
  /// In en, this message translates to:
  /// **'Affordable Packages with Dedicated Personalized Services'**
  String get affordablepackageswithdedicatedpersonalizedservices;

  /// No description provided for @afghanistan.
  ///
  /// In en, this message translates to:
  /// **'Afghanistan'**
  String get afghanistan;

  /// No description provided for @afraudstermaynothaveapropersocialmediaprofileorhaveaveryfewfriendsonsocialmedia.
  ///
  /// In en, this message translates to:
  /// **'A Fraudster may not have a proper social media profile or have a very few friends on social media'**
  String
      get afraudstermaynothaveapropersocialmediaprofileorhaveaveryfewfriendsonsocialmedia;

  /// No description provided for @aftersuccessfulmarriage.
  ///
  /// In en, this message translates to:
  /// **'(After Successful Marriage)'**
  String get aftersuccessfulmarriage;

  /// No description provided for @afterverifyingthedetailstip.
  ///
  /// In en, this message translates to:
  /// **'After verifying the details provided by the person on the our matrimonial site, take some time, chat online, talk over the phone. Once you are comfortable enough with the person and want to take it forward, fix up a virtual meeting. If you are still getting to know the person, it’s always better to meet at selected public places like a restaurant and etc with all the necessary precautions.'**
  String get afterverifyingthedetailstip;

  /// No description provided for @agaru.
  ///
  /// In en, this message translates to:
  /// **'AGARU'**
  String get agaru;

  /// No description provided for @agarwal.
  ///
  /// In en, this message translates to:
  /// **'Agarwal'**
  String get agarwal;

  /// No description provided for @age.
  ///
  /// In en, this message translates to:
  /// **'Age'**
  String get age;

  /// No description provided for @agefrom.
  ///
  /// In en, this message translates to:
  /// **'Age From'**
  String get agefrom;

  /// No description provided for @ageto.
  ///
  /// In en, this message translates to:
  /// **'Age To'**
  String get ageto;

  /// No description provided for @agnikulakshatriya.
  ///
  /// In en, this message translates to:
  /// **'AGNIKULAKSHATRIYA'**
  String get agnikulakshatriya;

  /// No description provided for @agrakula.
  ///
  /// In en, this message translates to:
  /// **'Agrakula'**
  String get agrakula;

  /// No description provided for @agri.
  ///
  /// In en, this message translates to:
  /// **'Agri'**
  String get agri;

  /// No description provided for @ahom.
  ///
  /// In en, this message translates to:
  /// **'Ahom'**
  String get ahom;

  /// No description provided for @airhostess.
  ///
  /// In en, this message translates to:
  /// **'AIR HOSTESS'**
  String get airhostess;

  /// No description provided for @albania.
  ///
  /// In en, this message translates to:
  /// **'Albania'**
  String get albania;

  /// No description provided for @algeria.
  ///
  /// In en, this message translates to:
  /// **'Algeria'**
  String get algeria;

  /// No description provided for @allregularmembershipfeaturespersonalizedservices.
  ///
  /// In en, this message translates to:
  /// **'All regular membership features + Personalized services'**
  String get allregularmembershipfeaturespersonalizedservices;

  /// No description provided for @allregularpackageservicesareselfassisted.
  ///
  /// In en, this message translates to:
  /// **'All Regular package services are self-assisted. Search, Shortlist and Express interest and get contacted'**
  String get allregularpackageservicesareselfassisted;

  /// No description provided for @allrightsreserved.
  ///
  /// In en, this message translates to:
  /// **'All rights reserved'**
  String get allrightsreserved;

  /// No description provided for @allurisitaramraju.
  ///
  /// In en, this message translates to:
  /// **'ALLURI SITARAM RAJU'**
  String get allurisitaramraju;

  /// No description provided for @alternatephoneno.
  ///
  /// In en, this message translates to:
  /// **'Alternate Phone No'**
  String get alternatephoneno;

  /// No description provided for @alwaysmeetatapublicplace.
  ///
  /// In en, this message translates to:
  /// **'Always Meet at a Public Place'**
  String get alwaysmeetatapublicplace;

  /// No description provided for @ambalavasi.
  ///
  /// In en, this message translates to:
  /// **'Ambalavasi'**
  String get ambalavasi;

  /// No description provided for @americansamoa.
  ///
  /// In en, this message translates to:
  /// **'American Samoa'**
  String get americansamoa;

  /// No description provided for @anakapalli.
  ///
  /// In en, this message translates to:
  /// **'ANAKAPALLI'**
  String get anakapalli;

  /// No description provided for @anamuk.
  ///
  /// In en, this message translates to:
  /// **'ANAMUK'**
  String get anamuk;

  /// No description provided for @ananthapuram.
  ///
  /// In en, this message translates to:
  /// **'ANANTHAPURAM'**
  String get ananthapuram;

  /// No description provided for @andamannicobar.
  ///
  /// In en, this message translates to:
  /// **'ANDAMAN&NICOBAR'**
  String get andamannicobar;

  /// No description provided for @andh.
  ///
  /// In en, this message translates to:
  /// **'ANDH'**
  String get andh;

  /// No description provided for @andhrapradesh.
  ///
  /// In en, this message translates to:
  /// **'ANDHRA PRADESH'**
  String get andhrapradesh;

  /// No description provided for @andorra.
  ///
  /// In en, this message translates to:
  /// **'Andorra'**
  String get andorra;

  /// No description provided for @anglican.
  ///
  /// In en, this message translates to:
  /// **'ANGLICAN'**
  String get anglican;

  /// No description provided for @angloindian.
  ///
  /// In en, this message translates to:
  /// **'Anglo Indian'**
  String get angloindian;

  /// No description provided for @angola.
  ///
  /// In en, this message translates to:
  /// **'Angola'**
  String get angola;

  /// No description provided for @anguilla.
  ///
  /// In en, this message translates to:
  /// **'Anguilla'**
  String get anguilla;

  /// No description provided for @annamayya.
  ///
  /// In en, this message translates to:
  /// **'ANNAMAYYA'**
  String get annamayya;

  /// No description provided for @annualincome.
  ///
  /// In en, this message translates to:
  /// **'Annual Income'**
  String get annualincome;

  /// No description provided for @ansari.
  ///
  /// In en, this message translates to:
  /// **'ANSARI'**
  String get ansari;

  /// No description provided for @antiguabarbuda.
  ///
  /// In en, this message translates to:
  /// **'Antigua & Barbuda'**
  String get antiguabarbuda;

  /// No description provided for @anuradhaanushamanizham.
  ///
  /// In en, this message translates to:
  /// **'Anuradha/Anusham/Anizham'**
  String get anuradhaanushamanizham;

  /// No description provided for @any.
  ///
  /// In en, this message translates to:
  /// **'Any'**
  String get any;

  /// No description provided for @apostolic.
  ///
  /// In en, this message translates to:
  /// **'APOSTOLIC'**
  String get apostolic;

  /// No description provided for @apply.
  ///
  /// In en, this message translates to:
  /// **'Apply'**
  String get apply;

  /// No description provided for @aquarius.
  ///
  /// In en, this message translates to:
  /// **'Aquarius'**
  String get aquarius;

  /// No description provided for @arabic.
  ///
  /// In en, this message translates to:
  /// **'ARABIC'**
  String get arabic;

  /// No description provided for @arain.
  ///
  /// In en, this message translates to:
  /// **'ARAIN'**
  String get arain;

  /// No description provided for @arakalies.
  ///
  /// In en, this message translates to:
  /// **'ARAKALIES'**
  String get arakalies;

  /// No description provided for @arava.
  ///
  /// In en, this message translates to:
  /// **'ARAVA'**
  String get arava;

  /// No description provided for @araymala.
  ///
  /// In en, this message translates to:
  /// **'ARAY MALA'**
  String get araymala;

  /// No description provided for @architect.
  ///
  /// In en, this message translates to:
  /// **'ARCHITECT'**
  String get architect;

  /// No description provided for @architecturedesign.
  ///
  /// In en, this message translates to:
  /// **'Architecture & Design'**
  String get architecturedesign;

  /// No description provided for @ardrathiruvathira.
  ///
  /// In en, this message translates to:
  /// **'Ardra/Thiruvathira'**
  String get ardrathiruvathira;

  /// No description provided for @arearevalluarollu.
  ///
  /// In en, this message translates to:
  /// **'ARE / AREVALLU / AROLLU'**
  String get arearevalluarollu;

  /// No description provided for @arekatika.
  ///
  /// In en, this message translates to:
  /// **'Arekatika'**
  String get arekatika;

  /// No description provided for @arekatikakatikaaresuryavamshi.
  ///
  /// In en, this message translates to:
  /// **'AREKATIKA / KATIKA / ARE-SURYAVAMSHI'**
  String get arekatikakatikaaresuryavamshi;

  /// No description provided for @aremarathimaratha.
  ///
  /// In en, this message translates to:
  /// **'ARE MARATHI / MARATHA'**
  String get aremarathimaratha;

  /// No description provided for @areyousuretoblockthisprofile.
  ///
  /// In en, this message translates to:
  /// **'Are you sure to Block this Profile ?'**
  String get areyousuretoblockthisprofile;

  /// No description provided for @areyousuretofavoritethisprofile.
  ///
  /// In en, this message translates to:
  /// **'Are you sure to favorite this profile?'**
  String get areyousuretofavoritethisprofile;

  /// No description provided for @areyousuretoignorethisprofile.
  ///
  /// In en, this message translates to:
  /// **'Are you sure to Ignore this Profile ?'**
  String get areyousuretoignorethisprofile;

  /// No description provided for @areyousureyouwanttodelete.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to delete?'**
  String get areyousureyouwanttodelete;

  /// No description provided for @areyousureyouwanttologout.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to logout?'**
  String get areyousureyouwanttologout;

  /// No description provided for @argentina.
  ///
  /// In en, this message translates to:
  /// **'Argentina'**
  String get argentina;

  /// No description provided for @aries.
  ///
  /// In en, this message translates to:
  /// **'Aries'**
  String get aries;

  /// No description provided for @armenia.
  ///
  /// In en, this message translates to:
  /// **'Armenia'**
  String get armenia;

  /// No description provided for @army.
  ///
  /// In en, this message translates to:
  /// **'ARMY'**
  String get army;

  /// No description provided for @arora.
  ///
  /// In en, this message translates to:
  /// **'Arora'**
  String get arora;

  /// No description provided for @artisan.
  ///
  /// In en, this message translates to:
  /// **'ARTISAN'**
  String get artisan;

  /// No description provided for @arunachali.
  ///
  /// In en, this message translates to:
  /// **'ARUNACHALI'**
  String get arunachali;

  /// No description provided for @arunachalpradesh.
  ///
  /// In en, this message translates to:
  /// **'ARUNACHAL PRADESH'**
  String get arunachalpradesh;

  /// No description provided for @arundhatiya.
  ///
  /// In en, this message translates to:
  /// **'ARUNDHATIYA'**
  String get arundhatiya;

  /// No description provided for @arunthathiyar.
  ///
  /// In en, this message translates to:
  /// **'Arunthathiyar'**
  String get arunthathiyar;

  /// No description provided for @arwamala.
  ///
  /// In en, this message translates to:
  /// **'ARWA MALA'**
  String get arwamala;

  /// No description provided for @arya.
  ///
  /// In en, this message translates to:
  /// **'Arya'**
  String get arya;

  /// No description provided for @aryakshatriyachittarichitrakara.
  ///
  /// In en, this message translates to:
  /// **'ARYAKSHATRIYA / CHITTARI / CHITRAKARA'**
  String get aryakshatriyachittarichitrakara;

  /// No description provided for @aryavysya.
  ///
  /// In en, this message translates to:
  /// **'ARYAVYSYA'**
  String get aryavysya;

  /// No description provided for @ashleshaayilyam.
  ///
  /// In en, this message translates to:
  /// **'Ashlesha/Ayilyam'**
  String get ashleshaayilyam;

  /// No description provided for @ashwiniashwathi.
  ///
  /// In en, this message translates to:
  /// **'Ashwini/Ashwathi'**
  String get ashwiniashwathi;

  /// No description provided for @asksformeetinginprivateplaces.
  ///
  /// In en, this message translates to:
  /// **'Asks for meeting in private places'**
  String get asksformeetinginprivateplaces;

  /// No description provided for @asksformoney_or_bankaccountdetailsforwhateverreason.
  ///
  /// In en, this message translates to:
  /// **'Asks for Money (or) Bank Account Details for whatever reason'**
  String get asksformoney_or_bankaccountdetailsforwhateverreason;

  /// No description provided for @assam.
  ///
  /// In en, this message translates to:
  /// **'ASSAM'**
  String get assam;

  /// No description provided for @assamese.
  ///
  /// In en, this message translates to:
  /// **'ASSAMESE'**
  String get assamese;

  /// No description provided for @assemblyofgod_ag.
  ///
  /// In en, this message translates to:
  /// **'ASSEMBLY OF GOD (AG)'**
  String get assemblyofgod_ag;

  /// No description provided for @asset.
  ///
  /// In en, this message translates to:
  /// **'Asset'**
  String get asset;

  /// No description provided for @assets.
  ///
  /// In en, this message translates to:
  /// **'Assets'**
  String get assets;

  /// No description provided for @assistant.
  ///
  /// In en, this message translates to:
  /// **'ASSISTANT'**
  String get assistant;

  /// No description provided for @associatesdegree.
  ///
  /// In en, this message translates to:
  /// **'ASSOCIATES DEGREE'**
  String get associatesdegree;

  /// No description provided for @assyrian.
  ///
  /// In en, this message translates to:
  /// **'ASSYRIAN'**
  String get assyrian;

  /// No description provided for @atagara.
  ///
  /// In en, this message translates to:
  /// **'ATAGARA'**
  String get atagara;

  /// No description provided for @atchukatlavandlu.
  ///
  /// In en, this message translates to:
  /// **'Atchukatla Vandlu'**
  String get atchukatlavandlu;

  /// No description provided for @athletic.
  ///
  /// In en, this message translates to:
  /// **'ATHLETIC'**
  String get athletic;

  /// No description provided for @atirasa.
  ///
  /// In en, this message translates to:
  /// **'ATIRASA'**
  String get atirasa;

  /// No description provided for @attachdocumentproof.
  ///
  /// In en, this message translates to:
  /// **'Attach Document Proof'**
  String get attachdocumentproof;

  /// No description provided for @attachedfilesizeismorethantherequiredfilesize_10mb.
  ///
  /// In en, this message translates to:
  /// **'Attached file size is more than the required file size(10MB)'**
  String get attachedfilesizeismorethantherequiredfilesize_10mb;

  /// No description provided for @attachedsuccessfully.
  ///
  /// In en, this message translates to:
  /// **'Attached Successfully.'**
  String get attachedsuccessfully;

  /// No description provided for @attachments.
  ///
  /// In en, this message translates to:
  /// **'attachments'**
  String get attachments;

  /// No description provided for @attarsaibulu_attarollu.
  ///
  /// In en, this message translates to:
  /// **'ATTAR SAIBULU / ATTAROLLU'**
  String get attarsaibulu_attarollu;

  /// No description provided for @attarsaibuluattarollu.
  ///
  /// In en, this message translates to:
  /// **'Attar Saibulu Attarollu'**
  String get attarsaibuluattarollu;

  /// No description provided for @audiologist.
  ///
  /// In en, this message translates to:
  /// **'AUDIOLOGIST'**
  String get audiologist;

  /// No description provided for @australia.
  ///
  /// In en, this message translates to:
  /// **'Australia'**
  String get australia;

  /// No description provided for @austria.
  ///
  /// In en, this message translates to:
  /// **'Austria'**
  String get austria;

  /// No description provided for @ausula.
  ///
  /// In en, this message translates to:
  /// **'Ausula'**
  String get ausula;

  /// No description provided for @average.
  ///
  /// In en, this message translates to:
  /// **'AVERAGE'**
  String get average;

  /// No description provided for @avoidsharinganyaccountrelatedinformationorentertainanyrequestformoney.
  ///
  /// In en, this message translates to:
  /// **'Avoid Sharing any Account-Related Information or Entertain any Request for Money'**
  String
      get avoidsharinganyaccountrelatedinformationorentertainanyrequestformoney;

  /// No description provided for @avoidsharinganypersonaldetails.
  ///
  /// In en, this message translates to:
  /// **'Avoid Sharing any Personal Details'**
  String get avoidsharinganypersonaldetails;

  /// No description provided for @awaitingdivorcee.
  ///
  /// In en, this message translates to:
  /// **'Awaiting divorcee'**
  String get awaitingdivorcee;

  /// No description provided for @awan.
  ///
  /// In en, this message translates to:
  /// **'AWAN'**
  String get awan;

  /// No description provided for @ayyaraka.
  ///
  /// In en, this message translates to:
  /// **'AYYARAKA'**
  String get ayyaraka;

  /// No description provided for @azerbaijan.
  ///
  /// In en, this message translates to:
  /// **'Azerbaijan'**
  String get azerbaijan;

  /// No description provided for @b.
  ///
  /// In en, this message translates to:
  /// **'B-'**
  String get b;

  /// No description provided for @bachelorsgraduation.
  ///
  /// In en, this message translates to:
  /// **'BACHELORS / GRADUATION'**
  String get bachelorsgraduation;

  /// No description provided for @backgroundcurrentlivingcityetc.
  ///
  /// In en, this message translates to:
  /// **'Background & Current living city etc'**
  String get backgroundcurrentlivingcityetc;

  /// No description provided for @backside.
  ///
  /// In en, this message translates to:
  /// **'Back Side'**
  String get backside;

  /// No description provided for @bagata.
  ///
  /// In en, this message translates to:
  /// **'BAGATA'**
  String get bagata;

  /// No description provided for @bahamas.
  ///
  /// In en, this message translates to:
  /// **'Bahamas'**
  String get bahamas;

  /// No description provided for @bahrain.
  ///
  /// In en, this message translates to:
  /// **'Bahrain'**
  String get bahrain;

  /// No description provided for @bahurupi.
  ///
  /// In en, this message translates to:
  /// **'BAHURUPI'**
  String get bahurupi;

  /// No description provided for @baidya.
  ///
  /// In en, this message translates to:
  /// **'Baidya'**
  String get baidya;

  /// No description provided for @baishnab.
  ///
  /// In en, this message translates to:
  /// **'Baishnab'**
  String get baishnab;

  /// No description provided for @baishya.
  ///
  /// In en, this message translates to:
  /// **'Baishya'**
  String get baishya;

  /// No description provided for @bajantri.
  ///
  /// In en, this message translates to:
  /// **'BAJANTRI'**
  String get bajantri;

  /// No description provided for @balasanthu.
  ///
  /// In en, this message translates to:
  /// **'BALASANTHU'**
  String get balasanthu;

  /// No description provided for @balija.
  ///
  /// In en, this message translates to:
  /// **'BALIJA'**
  String get balija;

  /// No description provided for @banda.
  ///
  /// In en, this message translates to:
  /// **'BANDA'**
  String get banda;

  /// No description provided for @bandara.
  ///
  /// In en, this message translates to:
  /// **'BANDARA'**
  String get bandara;

  /// No description provided for @bangalore.
  ///
  /// In en, this message translates to:
  /// **'Bangalore'**
  String get bangalore;

  /// No description provided for @bangladesh.
  ///
  /// In en, this message translates to:
  /// **'Bangladesh'**
  String get bangladesh;

  /// No description provided for @banik.
  ///
  /// In en, this message translates to:
  /// **'Banik'**
  String get banik;

  /// No description provided for @baniya.
  ///
  /// In en, this message translates to:
  /// **'Baniya'**
  String get baniya;

  /// No description provided for @banker.
  ///
  /// In en, this message translates to:
  /// **'BANKER'**
  String get banker;

  /// No description provided for @bapatla.
  ///
  /// In en, this message translates to:
  /// **'BAPATLA'**
  String get bapatla;

  /// No description provided for @baptist.
  ///
  /// In en, this message translates to:
  /// **'BAPTIST'**
  String get baptist;

  /// No description provided for @barbados.
  ///
  /// In en, this message translates to:
  /// **'Barbados'**
  String get barbados;

  /// No description provided for @bariki.
  ///
  /// In en, this message translates to:
  /// **'BARIKI'**
  String get bariki;

  /// No description provided for @barujibi.
  ///
  /// In en, this message translates to:
  /// **'Barujibi'**
  String get barujibi;

  /// No description provided for @basicinformation.
  ///
  /// In en, this message translates to:
  /// **'Basic Information'**
  String get basicinformation;

  /// No description provided for @basicview.
  ///
  /// In en, this message translates to:
  /// **'Basic View'**
  String get basicview;

  /// No description provided for @bavuri.
  ///
  /// In en, this message translates to:
  /// **'BAVURI'**
  String get bavuri;

  /// No description provided for @bcc_convertedchristians.
  ///
  /// In en, this message translates to:
  /// **'BC - C (CONVERTED CHRISTIANS)'**
  String get bcc_convertedchristians;

  /// No description provided for @beautician.
  ///
  /// In en, this message translates to:
  /// **'BEAUTICIAN'**
  String get beautician;

  /// No description provided for @beautyfashion.
  ///
  /// In en, this message translates to:
  /// **'Beauty & Fashion'**
  String get beautyfashion;

  /// No description provided for @bedar.
  ///
  /// In en, this message translates to:
  /// **'Bedar'**
  String get bedar;

  /// No description provided for @beginyourjourney.
  ///
  /// In en, this message translates to:
  /// **'Begin Your Journey'**
  String get beginyourjourney;

  /// No description provided for @beginyourjourneywithus.
  ///
  /// In en, this message translates to:
  /// **'Begin Your Journey with us'**
  String get beginyourjourneywithus;

  /// No description provided for @belarus.
  ///
  /// In en, this message translates to:
  /// **'Belarus'**
  String get belarus;

  /// No description provided for @belgium.
  ///
  /// In en, this message translates to:
  /// **'Belgium'**
  String get belgium;

  /// No description provided for @belize.
  ///
  /// In en, this message translates to:
  /// **'Belize'**
  String get belize;

  /// No description provided for @below.
  ///
  /// In en, this message translates to:
  /// **'Below'**
  String get below;

  /// No description provided for @belowmentioneddetails.
  ///
  /// In en, this message translates to:
  /// **'Below Mentioned Details'**
  String get belowmentioneddetails;

  /// No description provided for @benefitsofbuyingpersonalisedmembership.
  ///
  /// In en, this message translates to:
  /// **'Benefits of Buying Personalized Membership'**
  String get benefitsofbuyingpersonalisedmembership;

  /// No description provided for @benefitsofbuyingregularmembership.
  ///
  /// In en, this message translates to:
  /// **'Benefits of Buying Regular Membership'**
  String get benefitsofbuyingregularmembership;

  /// No description provided for @bengali.
  ///
  /// In en, this message translates to:
  /// **'BENGALI'**
  String get bengali;

  /// No description provided for @bengaluru.
  ///
  /// In en, this message translates to:
  /// **'Bengaluru'**
  String get bengaluru;

  /// No description provided for @berivysya_berichetty.
  ///
  /// In en, this message translates to:
  /// **'BERI VYSYA / BERI CHETTY'**
  String get berivysya_berichetty;

  /// No description provided for @berivysyaberichetty.
  ///
  /// In en, this message translates to:
  /// **'Beri Vysya Beri Chetty'**
  String get berivysyaberichetty;

  /// No description provided for @bermuda.
  ///
  /// In en, this message translates to:
  /// **'Bermuda'**
  String get bermuda;

  /// No description provided for @besthajalari.
  ///
  /// In en, this message translates to:
  /// **'BESTHA / JALARI'**
  String get besthajalari;

  /// No description provided for @bhadradrikothagudem.
  ///
  /// In en, this message translates to:
  /// **'BHADRADRI KOTHAGUDEM'**
  String get bhadradrikothagudem;

  /// No description provided for @bhajantri.
  ///
  /// In en, this message translates to:
  /// **'Bhajantri'**
  String get bhajantri;

  /// No description provided for @bhandari.
  ///
  /// In en, this message translates to:
  /// **'Bhandari'**
  String get bhandari;

  /// No description provided for @bharani.
  ///
  /// In en, this message translates to:
  /// **'Bharani'**
  String get bharani;

  /// No description provided for @bhatia.
  ///
  /// In en, this message translates to:
  /// **'Bhatia'**
  String get bhatia;

  /// No description provided for @bhatraju.
  ///
  /// In en, this message translates to:
  /// **'BHATRAJU'**
  String get bhatraju;

  /// No description provided for @bhavasarkshatriya.
  ///
  /// In en, this message translates to:
  /// **'BHAVASARKSHATRIYA'**
  String get bhavasarkshatriya;

  /// No description provided for @bhil.
  ///
  /// In en, this message translates to:
  /// **'BHIL'**
  String get bhil;

  /// No description provided for @bhovi.
  ///
  /// In en, this message translates to:
  /// **'Bhovi'**
  String get bhovi;

  /// No description provided for @bhutan.
  ///
  /// In en, this message translates to:
  /// **'Bhutan'**
  String get bhutan;

  /// No description provided for @bihar.
  ///
  /// In en, this message translates to:
  /// **'BIHAR'**
  String get bihar;

  /// No description provided for @bindla.
  ///
  /// In en, this message translates to:
  /// **'BINDLA'**
  String get bindla;

  /// No description provided for @biologist_botanist.
  ///
  /// In en, this message translates to:
  /// **'BIOLOGIST / BOTANIST'**
  String get biologist_botanist;

  /// No description provided for @biologistbotanist.
  ///
  /// In en, this message translates to:
  /// **'BIOLOGIST / BOTANIST'**
  String get biologistbotanist;

  /// No description provided for @block.
  ///
  /// In en, this message translates to:
  /// **'Block'**
  String get block;

  /// No description provided for @blockprofile.
  ///
  /// In en, this message translates to:
  /// **'Block Profile'**
  String get blockprofile;

  /// No description provided for @blog.
  ///
  /// In en, this message translates to:
  /// **'Blog'**
  String get blog;

  /// No description provided for @bloodgroup.
  ///
  /// In en, this message translates to:
  /// **'Blood Group'**
  String get bloodgroup;

  /// No description provided for @board_university.
  ///
  /// In en, this message translates to:
  /// **'Board / University'**
  String get board_university;

  /// No description provided for @boardoruniversity.
  ///
  /// In en, this message translates to:
  /// **'Board / University'**
  String get boardoruniversity;

  /// No description provided for @bodytype.
  ///
  /// In en, this message translates to:
  /// **'Body Type'**
  String get bodytype;

  /// No description provided for @bohra.
  ///
  /// In en, this message translates to:
  /// **'BOHRA'**
  String get bohra;

  /// No description provided for @bolivia.
  ///
  /// In en, this message translates to:
  /// **'Bolivia'**
  String get bolivia;

  /// No description provided for @bondili.
  ///
  /// In en, this message translates to:
  /// **'BONDILI'**
  String get bondili;

  /// No description provided for @bornagain.
  ///
  /// In en, this message translates to:
  /// **'BORN AGAIN'**
  String get bornagain;

  /// No description provided for @bosniaandherzegovina.
  ///
  /// In en, this message translates to:
  /// **'Bosnia and Herzegovina'**
  String get bosniaandherzegovina;

  /// No description provided for @botswana.
  ///
  /// In en, this message translates to:
  /// **'Botswana'**
  String get botswana;

  /// No description provided for @boyer.
  ///
  /// In en, this message translates to:
  /// **'Boyer'**
  String get boyer;

  /// No description provided for @bpokposupport.
  ///
  /// In en, this message translates to:
  /// **'BPO/KPO SUPPORT'**
  String get bpokposupport;

  /// No description provided for @bpsugarthyroidasthmadustallergyandetc.
  ///
  /// In en, this message translates to:
  /// **'BP, Sugar, Thyroid, Asthma, Dust allergy and etc.,)'**
  String get bpsugarthyroidasthmadustallergyandetc;

  /// No description provided for @brahmbatt.
  ///
  /// In en, this message translates to:
  /// **'Brahmbatt'**
  String get brahmbatt;

  /// No description provided for @brahmin.
  ///
  /// In en, this message translates to:
  /// **'BRAHMIN'**
  String get brahmin;

  /// No description provided for @brahminanavil.
  ///
  /// In en, this message translates to:
  /// **'BrahminAnavil'**
  String get brahminanavil;

  /// No description provided for @brahminaudichya.
  ///
  /// In en, this message translates to:
  /// **'BrahminAudichya'**
  String get brahminaudichya;

  /// No description provided for @brahminbhatt.
  ///
  /// In en, this message translates to:
  /// **'BrahminBhatt'**
  String get brahminbhatt;

  /// No description provided for @brahminbhumihar.
  ///
  /// In en, this message translates to:
  /// **'BrahminBhumihar'**
  String get brahminbhumihar;

  /// No description provided for @brahmindaivadnya.
  ///
  /// In en, this message translates to:
  /// **'BrahminDaivadnya'**
  String get brahmindaivadnya;

  /// No description provided for @brahmindanua.
  ///
  /// In en, this message translates to:
  /// **'BrahminDanua'**
  String get brahmindanua;

  /// No description provided for @brahmindeshastha.
  ///
  /// In en, this message translates to:
  /// **'BrahminDeshastha'**
  String get brahmindeshastha;

  /// No description provided for @brahmindravida.
  ///
  /// In en, this message translates to:
  /// **'BrahminDravida'**
  String get brahmindravida;

  /// No description provided for @brahmingoswami.
  ///
  /// In en, this message translates to:
  /// **'BrahminGoswami'**
  String get brahmingoswami;

  /// No description provided for @brahminhalua.
  ///
  /// In en, this message translates to:
  /// **'BrahminHalua'**
  String get brahminhalua;

  /// No description provided for @brahminhavyaka.
  ///
  /// In en, this message translates to:
  /// **'BrahminHavyaka'**
  String get brahminhavyaka;

  /// No description provided for @brahminhoysala.
  ///
  /// In en, this message translates to:
  /// **'BrahminHoysala'**
  String get brahminhoysala;

  /// No description provided for @brahminiyengar.
  ///
  /// In en, this message translates to:
  /// **'BrahminIyengar'**
  String get brahminiyengar;

  /// No description provided for @brahminiyer.
  ///
  /// In en, this message translates to:
  /// **'BrahminIyer'**
  String get brahminiyer;

  /// No description provided for @brahminkanyakubj.
  ///
  /// In en, this message translates to:
  /// **'BrahminKanyakubj'**
  String get brahminkanyakubj;

  /// No description provided for @brahminkarhade.
  ///
  /// In en, this message translates to:
  /// **'BrahminKarhade'**
  String get brahminkarhade;

  /// No description provided for @brahminkokanastha.
  ///
  /// In en, this message translates to:
  /// **'BrahminKokanastha'**
  String get brahminkokanastha;

  /// No description provided for @brahminkota.
  ///
  /// In en, this message translates to:
  /// **'BrahminKota'**
  String get brahminkota;

  /// No description provided for @brahminkumoani.
  ///
  /// In en, this message translates to:
  /// **'BrahminKumoani'**
  String get brahminkumoani;

  /// No description provided for @brahminmadhwa.
  ///
  /// In en, this message translates to:
  /// **'BrahminMadhwa'**
  String get brahminmadhwa;

  /// No description provided for @brahminmodh.
  ///
  /// In en, this message translates to:
  /// **'BrahminModh'**
  String get brahminmodh;

  /// No description provided for @brahminnagar.
  ///
  /// In en, this message translates to:
  /// **'BrahminNagar'**
  String get brahminnagar;

  /// No description provided for @brahminnamboodiri.
  ///
  /// In en, this message translates to:
  /// **'BrahminNamboodiri'**
  String get brahminnamboodiri;

  /// No description provided for @brahminniyogi.
  ///
  /// In en, this message translates to:
  /// **'BrahminNiyogi'**
  String get brahminniyogi;

  /// No description provided for @brahminpanda.
  ///
  /// In en, this message translates to:
  /// **'BrahminPanda'**
  String get brahminpanda;

  /// No description provided for @brahminpandit.
  ///
  /// In en, this message translates to:
  /// **'BrahminPandit'**
  String get brahminpandit;

  /// No description provided for @brahminrigvedi.
  ///
  /// In en, this message translates to:
  /// **'BrahminRigvedi'**
  String get brahminrigvedi;

  /// No description provided for @brahminsanadya.
  ///
  /// In en, this message translates to:
  /// **'BrahminSanadya'**
  String get brahminsanadya;

  /// No description provided for @brahminshivhalli.
  ///
  /// In en, this message translates to:
  /// **'BrahminShivhalli'**
  String get brahminshivhalli;

  /// No description provided for @brahminsmartha.
  ///
  /// In en, this message translates to:
  /// **'BrahminSmartha'**
  String get brahminsmartha;

  /// No description provided for @brahminsrivishnava.
  ///
  /// In en, this message translates to:
  /// **'BrahminSriVishnava'**
  String get brahminsrivishnava;

  /// No description provided for @brahmintyagi.
  ///
  /// In en, this message translates to:
  /// **'BrahminTyagi'**
  String get brahmintyagi;

  /// No description provided for @brahminvaidiki.
  ///
  /// In en, this message translates to:
  /// **'BrahminVaidiki'**
  String get brahminvaidiki;

  /// No description provided for @brahminvyas.
  ///
  /// In en, this message translates to:
  /// **'BrahminVyas'**
  String get brahminvyas;

  /// No description provided for @branches.
  ///
  /// In en, this message translates to:
  /// **'Branches'**
  String get branches;

  /// No description provided for @brazil.
  ///
  /// In en, this message translates to:
  /// **'Brazil'**
  String get brazil;

  /// No description provided for @bretheren.
  ///
  /// In en, this message translates to:
  /// **'Bretheren'**
  String get bretheren;

  /// No description provided for @brethren.
  ///
  /// In en, this message translates to:
  /// **'BRETHREN'**
  String get brethren;

  /// No description provided for @bride.
  ///
  /// In en, this message translates to:
  /// **'Bride'**
  String get bride;

  /// No description provided for @bridedetails.
  ///
  /// In en, this message translates to:
  /// **'Bride Details'**
  String get bridedetails;

  /// No description provided for @bridegroomidproof.
  ///
  /// In en, this message translates to:
  /// **'Bride / Groom ID proof'**
  String get bridegroomidproof;

  /// No description provided for @broadcastmedia_etvnetwork.
  ///
  /// In en, this message translates to:
  /// **'Broadcast Media (ETV Network)'**
  String get broadcastmedia_etvnetwork;

  /// No description provided for @brother.
  ///
  /// In en, this message translates to:
  /// **'Brother'**
  String get brother;

  /// No description provided for @brothers.
  ///
  /// In en, this message translates to:
  /// **'Brothers'**
  String get brothers;

  /// No description provided for @browsematrimonialprofilesby.
  ///
  /// In en, this message translates to:
  /// **'Browse Matrimonial Profiles By'**
  String get browsematrimonialprofilesby;

  /// No description provided for @brunei.
  ///
  /// In en, this message translates to:
  /// **'Brunei'**
  String get brunei;

  /// No description provided for @btech.
  ///
  /// In en, this message translates to:
  /// **'B.Tech'**
  String get btech;

  /// No description provided for @budabukkala.
  ///
  /// In en, this message translates to:
  /// **'BUDABUKKALA'**
  String get budabukkala;

  /// No description provided for @budubunjalabhunjwabhadbhunja.
  ///
  /// In en, this message translates to:
  /// **'BUDUBUNJALA / BHUNJWA / BHADBHUNJA'**
  String get budubunjalabhunjwabhadbhunja;

  /// No description provided for @bukkabukkaayyavara.
  ///
  /// In en, this message translates to:
  /// **'BUKKA / BUKKA AYYAVARA'**
  String get bukkabukkaayyavara;

  /// No description provided for @bulgaria.
  ///
  /// In en, this message translates to:
  /// **'Bulgaria'**
  String get bulgaria;

  /// No description provided for @buragamkalinga.
  ///
  /// In en, this message translates to:
  /// **'Buragam Kalinga'**
  String get buragamkalinga;

  /// No description provided for @buraganakalinga.
  ///
  /// In en, this message translates to:
  /// **'Buragana Kalinga'**
  String get buraganakalinga;

  /// No description provided for @burkinafaso.
  ///
  /// In en, this message translates to:
  /// **'Burkina Faso'**
  String get burkinafaso;

  /// No description provided for @burundi.
  ///
  /// In en, this message translates to:
  /// **'Burundi'**
  String get burundi;

  /// No description provided for @business.
  ///
  /// In en, this message translates to:
  /// **'Business'**
  String get business;

  /// No description provided for @businessperson.
  ///
  /// In en, this message translates to:
  /// **'BUSINESS PERSON'**
  String get businessperson;

  /// No description provided for @buynow.
  ///
  /// In en, this message translates to:
  /// **'Buy Now'**
  String get buynow;

  /// No description provided for @by.
  ///
  /// In en, this message translates to:
  /// **'by'**
  String get by;

  /// No description provided for @byagarabyagari.
  ///
  /// In en, this message translates to:
  /// **'BYAGARA / BYAGARI'**
  String get byagarabyagari;

  /// No description provided for @byprofileid.
  ///
  /// In en, this message translates to:
  /// **'By Profile Id'**
  String get byprofileid;

  /// No description provided for @ca.
  ///
  /// In en, this message translates to:
  /// **'CA'**
  String get ca;

  /// No description provided for @callbetween9amto8pm.
  ///
  /// In en, this message translates to:
  /// **'(call between 9 AM to 8 PM)'**
  String get callbetween9amto8pm;

  /// No description provided for @call_or_whatsapp.
  ///
  /// In en, this message translates to:
  /// **'Call (Or) Whats App'**
  String get call_or_whatsapp;

  /// No description provided for @calvinist.
  ///
  /// In en, this message translates to:
  /// **'CALVINIST'**
  String get calvinist;

  /// No description provided for @cambodia.
  ///
  /// In en, this message translates to:
  /// **'Cambodia'**
  String get cambodia;

  /// No description provided for @cameroon.
  ///
  /// In en, this message translates to:
  /// **'Cameroon'**
  String get cameroon;

  /// No description provided for @canabletosendinterestandgetcontactdetailsonmutualacceptance.
  ///
  /// In en, this message translates to:
  /// **'Can able to send interest & and get contact details on Mutual acceptance.'**
  String get canabletosendinterestandgetcontactdetailsonmutualacceptance;

  /// No description provided for @canabletosendinterestcontactdetailsonmutualacceptance.
  ///
  /// In en, this message translates to:
  /// **'Can able to send interest & contact details on Mutual acceptance.'**
  String get canabletosendinterestcontactdetailsonmutualacceptance;

  /// No description provided for @canada.
  ///
  /// In en, this message translates to:
  /// **'Canada'**
  String get canada;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @cancer.
  ///
  /// In en, this message translates to:
  /// **'Cancer'**
  String get cancer;

  /// No description provided for @canspeak.
  ///
  /// In en, this message translates to:
  /// **'Can Speak'**
  String get canspeak;

  /// No description provided for @capeverde.
  ///
  /// In en, this message translates to:
  /// **'Cape Verde'**
  String get capeverde;

  /// No description provided for @capricorn.
  ///
  /// In en, this message translates to:
  /// **'Capricorn'**
  String get capricorn;

  /// No description provided for @captcha.
  ///
  /// In en, this message translates to:
  /// **'Captcha'**
  String get captcha;

  /// No description provided for @caste.
  ///
  /// In en, this message translates to:
  /// **'Caste'**
  String get caste;

  /// No description provided for @caste1.
  ///
  /// In en, this message translates to:
  /// **'Caste:'**
  String get caste1;

  /// No description provided for @catholic.
  ///
  /// In en, this message translates to:
  /// **'CATHOLIC'**
  String get catholic;

  /// No description provided for @caymanislands.
  ///
  /// In en, this message translates to:
  /// **'Cayman Islands'**
  String get caymanislands;

  /// No description provided for @centralafricanrepublic.
  ///
  /// In en, this message translates to:
  /// **'Central African Republic'**
  String get centralafricanrepublic;

  /// No description provided for @chachati.
  ///
  /// In en, this message translates to:
  /// **'CHACHATI'**
  String get chachati;

  /// No description provided for @chad.
  ///
  /// In en, this message translates to:
  /// **'Chad'**
  String get chad;

  /// No description provided for @chakali.
  ///
  /// In en, this message translates to:
  /// **'Chakali'**
  String get chakali;

  /// No description provided for @chalavadi.
  ///
  /// In en, this message translates to:
  /// **'CHALAVADI'**
  String get chalavadi;

  /// No description provided for @chamar.
  ///
  /// In en, this message translates to:
  /// **'Chamar'**
  String get chamar;

  /// No description provided for @chamarmochichamarravidasrohidas.
  ///
  /// In en, this message translates to:
  /// **'CHAMAR / MOCHI / CHAMAR RAVIDAS / ROHIDAS'**
  String get chamarmochichamarravidasrohidas;

  /// No description provided for @chambhar.
  ///
  /// In en, this message translates to:
  /// **'CHAMBHAR'**
  String get chambhar;

  /// No description provided for @chandala.
  ///
  /// In en, this message translates to:
  /// **'CHANDALA'**
  String get chandala;

  /// No description provided for @chandigarh.
  ///
  /// In en, this message translates to:
  /// **'CHANDIGARH'**
  String get chandigarh;

  /// No description provided for @changepas.
  ///
  /// In en, this message translates to:
  /// **'Change Pas'**
  String get changepas;

  /// No description provided for @changepassword.
  ///
  /// In en, this message translates to:
  /// **'Change Password'**
  String get changepassword;

  /// No description provided for @charteredaccountant.
  ///
  /// In en, this message translates to:
  /// **'CHARTERED ACCOUNTANT'**
  String get charteredaccountant;

  /// No description provided for @chasa.
  ///
  /// In en, this message translates to:
  /// **'Chasa'**
  String get chasa;

  /// No description provided for @chattadasrivaishnava.
  ///
  /// In en, this message translates to:
  /// **'CHATTADA SRIVAISHNAVA'**
  String get chattadasrivaishnava;

  /// No description provided for @chaudary.
  ///
  /// In en, this message translates to:
  /// **'Chaudary'**
  String get chaudary;

  /// No description provided for @checkcompareotherpackagesalsotoupgradeformorepremiumfeatures.
  ///
  /// In en, this message translates to:
  /// **'Check & compare other packages also to upgrade for more premium features.'**
  String get checkcompareotherpackagesalsotoupgradeformorepremiumfeatures;

  /// No description provided for @checkingprivacypolicies.
  ///
  /// In en, this message translates to:
  /// **'Checking Privacy Policies'**
  String get checkingprivacypolicies;

  /// No description provided for @checkouttheverifiedprofiles.
  ///
  /// In en, this message translates to:
  /// **'Check Out the Verified Profiles'**
  String get checkouttheverifiedprofiles;

  /// No description provided for @checkoutthisprofilefromeenadupellipandiriprofileid.
  ///
  /// In en, this message translates to:
  /// **'check out this profile at eenadu pellipandiri.Profile ID :'**
  String get checkoutthisprofilefromeenadupellipandiriprofileid;

  /// No description provided for @chef.
  ///
  /// In en, this message translates to:
  /// **'CHEF'**
  String get chef;

  /// No description provided for @chemist.
  ///
  /// In en, this message translates to:
  /// **'CHEMIST'**
  String get chemist;

  /// No description provided for @chenchu.
  ///
  /// In en, this message translates to:
  /// **'CHENCHU'**
  String get chenchu;

  /// No description provided for @chennai.
  ///
  /// In en, this message translates to:
  /// **'Chennai'**
  String get chennai;

  /// No description provided for @cheraman.
  ///
  /// In en, this message translates to:
  /// **'Cheraman'**
  String get cheraman;

  /// No description provided for @chettiar.
  ///
  /// In en, this message translates to:
  /// **'Chettiar'**
  String get chettiar;

  /// No description provided for @chhattisgarh.
  ///
  /// In en, this message translates to:
  /// **'CHHATTISGARH'**
  String get chhattisgarh;

  /// No description provided for @chile.
  ///
  /// In en, this message translates to:
  /// **'Chile'**
  String get chile;

  /// No description provided for @china.
  ///
  /// In en, this message translates to:
  /// **'China'**
  String get china;

  /// No description provided for @chippollu.
  ///
  /// In en, this message translates to:
  /// **'Chippollu'**
  String get chippollu;

  /// No description provided for @chippolu_mera.
  ///
  /// In en, this message translates to:
  /// **'CHIPPOLU (MERA)'**
  String get chippolu_mera;

  /// No description provided for @chirakara.
  ///
  /// In en, this message translates to:
  /// **'Chirakara'**
  String get chirakara;

  /// No description provided for @chitfund_margadarsichitfund.
  ///
  /// In en, this message translates to:
  /// **'Chit fund (Margadarsi Chit Fund)'**
  String get chitfund_margadarsichitfund;

  /// No description provided for @chitrachitha.
  ///
  /// In en, this message translates to:
  /// **'Chitra/Chitha'**
  String get chitrachitha;

  /// No description provided for @chittari.
  ///
  /// In en, this message translates to:
  /// **'Chittari'**
  String get chittari;

  /// No description provided for @chittor.
  ///
  /// In en, this message translates to:
  /// **'CHITTOR'**
  String get chittor;

  /// No description provided for @choosefile.
  ///
  /// In en, this message translates to:
  /// **'Choose file'**
  String get choosefile;

  /// No description provided for @chooseyourpackagefromthebelow.
  ///
  /// In en, this message translates to:
  /// **'Choose your package from the below'**
  String get chooseyourpackagefromthebelow;

  /// No description provided for @chopemari.
  ///
  /// In en, this message translates to:
  /// **'CHOPEMARI'**
  String get chopemari;

  /// No description provided for @christian.
  ///
  /// In en, this message translates to:
  /// **'Christian'**
  String get christian;

  /// No description provided for @chunduvallu.
  ///
  /// In en, this message translates to:
  /// **'Chunduvallu'**
  String get chunduvallu;

  /// No description provided for @chunduvalluellapiyellapu.
  ///
  /// In en, this message translates to:
  /// **'CHUNDUVALLU / YELLAPI / YELLAPU'**
  String get chunduvalluellapiyellapu;

  /// No description provided for @chunduvalluyellapiyellapu.
  ///
  /// In en, this message translates to:
  /// **'Chunduvallu Yellapi Yellapu'**
  String get chunduvalluyellapiyellapu;

  /// No description provided for @churchofchrist.
  ///
  /// In en, this message translates to:
  /// **'CHURCH OF CHRIST'**
  String get churchofchrist;

  /// No description provided for @churchofgod.
  ///
  /// In en, this message translates to:
  /// **'CHURCH OF GOD'**
  String get churchofgod;

  /// No description provided for @churchofsouthindia.
  ///
  /// In en, this message translates to:
  /// **'ChurchofSouthIndia'**
  String get churchofsouthindia;

  /// No description provided for @churchofsouthindia_csi.
  ///
  /// In en, this message translates to:
  /// **'CHURCH OF SOUTH INDIA (CSI)'**
  String get churchofsouthindia_csi;

  /// No description provided for @citizen.
  ///
  /// In en, this message translates to:
  /// **'CITIZEN'**
  String get citizen;

  /// No description provided for @citizenship.
  ///
  /// In en, this message translates to:
  /// **'Citizenship'**
  String get citizenship;

  /// No description provided for @city.
  ///
  /// In en, this message translates to:
  /// **'City'**
  String get city;

  /// No description provided for @citydistrict.
  ///
  /// In en, this message translates to:
  /// **'City / District'**
  String get citydistrict;

  /// No description provided for @cityortownorvillage.
  ///
  /// In en, this message translates to:
  /// **'City/Town/Village'**
  String get cityortownorvillage;

  /// No description provided for @citytownvillage.
  ///
  /// In en, this message translates to:
  /// **'City/Town/Village'**
  String get citytownvillage;

  /// No description provided for @civilengineer.
  ///
  /// In en, this message translates to:
  /// **'CIVIL ENGINEER'**
  String get civilengineer;

  /// No description provided for @clear.
  ///
  /// In en, this message translates to:
  /// **'Clear'**
  String get clear;

  /// No description provided for @clericalofficial.
  ///
  /// In en, this message translates to:
  /// **'CLERICAL OFFICIAL'**
  String get clericalofficial;

  /// No description provided for @clickhere.
  ///
  /// In en, this message translates to:
  /// **'Click Here'**
  String get clickhere;

  /// No description provided for @close.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get close;

  /// No description provided for @cms.
  ///
  /// In en, this message translates to:
  /// **'Cms'**
  String get cms;

  /// No description provided for @colombia.
  ///
  /// In en, this message translates to:
  /// **'Colombia'**
  String get colombia;

  /// No description provided for @combinationsmustbezaz19.
  ///
  /// In en, this message translates to:
  /// **'Combinations must be Z,a-z,1-9,@-!@#\$%^&*)'**
  String get combinationsmustbezaz19;

  /// No description provided for @comingsoon.
  ///
  /// In en, this message translates to:
  /// **'Coming Soon'**
  String get comingsoon;

  /// No description provided for @comments.
  ///
  /// In en, this message translates to:
  /// **'Comments'**
  String get comments;

  /// No description provided for @commercialpilot.
  ///
  /// In en, this message translates to:
  /// **'COMMERCIAL PILOT'**
  String get commercialpilot;

  /// No description provided for @community.
  ///
  /// In en, this message translates to:
  /// **'Community'**
  String get community;

  /// No description provided for @comoros.
  ///
  /// In en, this message translates to:
  /// **'Comoros'**
  String get comoros;

  /// No description provided for @companyname.
  ///
  /// In en, this message translates to:
  /// **'Company Name'**
  String get companyname;

  /// No description provided for @companysecretary.
  ///
  /// In en, this message translates to:
  /// **'COMPANY SECRETARY'**
  String get companysecretary;

  /// No description provided for @compare.
  ///
  /// In en, this message translates to:
  /// **'Compare'**
  String get compare;

  /// No description provided for @comparepackages.
  ///
  /// In en, this message translates to:
  /// **'Compare Packages'**
  String get comparepackages;

  /// No description provided for @compareprofiles.
  ///
  /// In en, this message translates to:
  /// **'Compare Profiles'**
  String get compareprofiles;

  /// No description provided for @completeprofilenote.
  ///
  /// In en, this message translates to:
  /// **'We want you to be a deserved profile for any matches that you would prefer. So, you need a 100% complete profile to be eligible for receiving better matches.'**
  String get completeprofilenote;

  /// No description provided for @completeyourprofile.
  ///
  /// In en, this message translates to:
  /// **'Complete Your Profile'**
  String get completeyourprofile;

  /// No description provided for @complexion.
  ///
  /// In en, this message translates to:
  /// **'Complexion'**
  String get complexion;

  /// No description provided for @complimentrygifts.
  ///
  /// In en, this message translates to:
  /// **'Complimentry Gifts'**
  String get complimentrygifts;

  /// No description provided for @computeroperator.
  ///
  /// In en, this message translates to:
  /// **'COMPUTER OPERATOR'**
  String get computeroperator;

  /// No description provided for @computerprofessional.
  ///
  /// In en, this message translates to:
  /// **'COMPUTER PROFESSIONAL'**
  String get computerprofessional;

  /// No description provided for @confirmpassword.
  ///
  /// In en, this message translates to:
  /// **'Confirm Password'**
  String get confirmpassword;

  /// No description provided for @congo.
  ///
  /// In en, this message translates to:
  /// **'Congo'**
  String get congo;

  /// No description provided for @congo_drc.
  ///
  /// In en, this message translates to:
  /// **'Congo (DRC)'**
  String get congo_drc;

  /// No description provided for @congregational.
  ///
  /// In en, this message translates to:
  /// **'CONGREGATIONAL'**
  String get congregational;

  /// No description provided for @connectwithpreferredmatches.
  ///
  /// In en, this message translates to:
  /// **'Connect with Preferred Matches'**
  String get connectwithpreferredmatches;

  /// No description provided for @consultant.
  ///
  /// In en, this message translates to:
  /// **'CONSULTANT'**
  String get consultant;

  /// No description provided for @contactdetails.
  ///
  /// In en, this message translates to:
  /// **'Contact Details'**
  String get contactdetails;

  /// No description provided for @contactinformation.
  ///
  /// In en, this message translates to:
  /// **'Contact Information'**
  String get contactinformation;

  /// No description provided for @contactnumbercanbeviewed.
  ///
  /// In en, this message translates to:
  /// **'Contact Number \n Can Be Viewed'**
  String get contactnumbercanbeviewed;

  /// No description provided for @contacts.
  ///
  /// In en, this message translates to:
  /// **'Contacts'**
  String get contacts;

  /// No description provided for @contactsarepromisedperweek.
  ///
  /// In en, this message translates to:
  /// **'(5-8 contacts are promised per Week)'**
  String get contactsarepromisedperweek;

  /// No description provided for @contactsusnote.
  ///
  /// In en, this message translates to:
  /// **'For any Queries/Support/Info\nsupport@eenadupellipandiri.net\nFor Technical Related Issues\ntechnicalsupport@eenadupellipandiri.net'**
  String get contactsusnote;

  /// No description provided for @contactsusnumbernote.
  ///
  /// In en, this message translates to:
  /// **'Call (Or) Whats App\nPhone No : +91 8008001686\nPhone No : +91 8008002165\n(call between 9 AM to 8 PM)'**
  String get contactsusnumbernote;

  /// No description provided for @contactus.
  ///
  /// In en, this message translates to:
  /// **'Contact Us'**
  String get contactus;

  /// No description provided for @continuekey.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get continuekey;

  /// No description provided for @contractor.
  ///
  /// In en, this message translates to:
  /// **'CONTRACTOR'**
  String get contractor;

  /// No description provided for @coocking.
  ///
  /// In en, this message translates to:
  /// **'Coocking'**
  String get coocking;

  /// No description provided for @cooking.
  ///
  /// In en, this message translates to:
  /// **'COOKING'**
  String get cooking;

  /// No description provided for @cookislands.
  ///
  /// In en, this message translates to:
  /// **'Cook Islands'**
  String get cookislands;

  /// No description provided for @copyright.
  ///
  /// In en, this message translates to:
  /// **'Copyright'**
  String get copyright;

  /// No description provided for @copyrightfull.
  ///
  /// In en, this message translates to:
  /// **'Copyright © 2022 All rights reserved.'**
  String get copyrightfull;

  /// No description provided for @cost.
  ///
  /// In en, this message translates to:
  /// **'Cost'**
  String get cost;

  /// No description provided for @costaccountant.
  ///
  /// In en, this message translates to:
  /// **'COST ACCOUNTANT'**
  String get costaccountant;

  /// No description provided for @costarica.
  ///
  /// In en, this message translates to:
  /// **'Costa Rica'**
  String get costarica;

  /// No description provided for @cotedivoire.
  ///
  /// In en, this message translates to:
  /// **'Cote d Ivoire'**
  String get cotedivoire;

  /// No description provided for @country.
  ///
  /// In en, this message translates to:
  /// **'Country'**
  String get country;

  /// No description provided for @countrylivingin.
  ///
  /// In en, this message translates to:
  /// **'Country Living in'**
  String get countrylivingin;

  /// No description provided for @countryofresidence.
  ///
  /// In en, this message translates to:
  /// **'Country of Residence'**
  String get countryofresidence;

  /// No description provided for @createyourpassword.
  ///
  /// In en, this message translates to:
  /// **'Create Your Password'**
  String get createyourpassword;

  /// No description provided for @croatia_hrvatska.
  ///
  /// In en, this message translates to:
  /// **'Croatia (Hrvatska)'**
  String get croatia_hrvatska;

  /// No description provided for @crore.
  ///
  /// In en, this message translates to:
  /// **'Crore'**
  String get crore;

  /// No description provided for @csrpolicy.
  ///
  /// In en, this message translates to:
  /// **'CSR Policy'**
  String get csrpolicy;

  /// No description provided for @cuba.
  ///
  /// In en, this message translates to:
  /// **'Cuba'**
  String get cuba;

  /// No description provided for @currentaddress.
  ///
  /// In en, this message translates to:
  /// **'Current Address'**
  String get currentaddress;

  /// No description provided for @currentliving.
  ///
  /// In en, this message translates to:
  /// **'Current Living'**
  String get currentliving;

  /// No description provided for @currentpassword.
  ///
  /// In en, this message translates to:
  /// **'Current Password'**
  String get currentpassword;

  /// No description provided for @currentphoneno.
  ///
  /// In en, this message translates to:
  /// **'Current Phone No'**
  String get currentphoneno;

  /// No description provided for @currency.
  ///
  /// In en, this message translates to:
  /// **'Currency'**
  String get currency;

  /// No description provided for @customercaremail.
  ///
  /// In en, this message translates to:
  /// **'Customer Care Mail'**
  String get customercaremail;

  /// No description provided for @customerfeedback.
  ///
  /// In en, this message translates to:
  /// **'Customer Feedback'**
  String get customerfeedback;

  /// No description provided for @customersupport.
  ///
  /// In en, this message translates to:
  /// **'Customer Support'**
  String get customersupport;

  /// No description provided for @customersupportprofessional.
  ///
  /// In en, this message translates to:
  /// **'CUSTOMER SUPPORT PROFESSIONAL'**
  String get customersupportprofessional;

  /// No description provided for @cyprus.
  ///
  /// In en, this message translates to:
  /// **'Cyprus'**
  String get cyprus;

  /// No description provided for @czechrepublic.
  ///
  /// In en, this message translates to:
  /// **'Czech Republic'**
  String get czechrepublic;

  /// No description provided for @dadranagarhaveli.
  ///
  /// In en, this message translates to:
  /// **'DADRA & NAGAR HAVELI'**
  String get dadranagarhaveli;

  /// No description provided for @dailymatches.
  ///
  /// In en, this message translates to:
  /// **'Daily Matches'**
  String get dailymatches;

  /// No description provided for @dakkaldokkalwar.
  ///
  /// In en, this message translates to:
  /// **'DAKKAL / DOKKALWAR'**
  String get dakkaldokkalwar;

  /// No description provided for @damandiu.
  ///
  /// In en, this message translates to:
  /// **'DAMAN & DIU'**
  String get damandiu;

  /// No description provided for @dammalidammaladammuladamala.
  ///
  /// In en, this message translates to:
  /// **'DAMMALI / DAMMALA / DAMMULA / DAMALA'**
  String get dammalidammaladammuladamala;

  /// No description provided for @dandasi.
  ///
  /// In en, this message translates to:
  /// **'DANDASI'**
  String get dandasi;

  /// No description provided for @dark.
  ///
  /// In en, this message translates to:
  /// **'Dark'**
  String get dark;

  /// No description provided for @date.
  ///
  /// In en, this message translates to:
  /// **'Date'**
  String get date;

  /// No description provided for @dateofbirth.
  ///
  /// In en, this message translates to:
  /// **'Date of Birth'**
  String get dateofbirth;

  /// No description provided for @days.
  ///
  /// In en, this message translates to:
  /// **'Days'**
  String get days;

  /// No description provided for @dear.
  ///
  /// In en, this message translates to:
  /// **'Dear'**
  String get dear;

  /// No description provided for @decline.
  ///
  /// In en, this message translates to:
  /// **'Decline'**
  String get decline;

  /// No description provided for @declined.
  ///
  /// In en, this message translates to:
  /// **'Declined'**
  String get declined;

  /// No description provided for @dedicatedrelationshipmanager.
  ///
  /// In en, this message translates to:
  /// **'Dedicated Relationship Manager'**
  String get dedicatedrelationshipmanager;

  /// No description provided for @defenceairlineaviation.
  ///
  /// In en, this message translates to:
  /// **'Defence, Airline & Aviation'**
  String get defenceairlineaviation;

  /// No description provided for @defenceemployee.
  ///
  /// In en, this message translates to:
  /// **'DEFENCE EMPLOYEE'**
  String get defenceemployee;

  /// No description provided for @degree.
  ///
  /// In en, this message translates to:
  /// **'Degree'**
  String get degree;

  /// No description provided for @dekkani.
  ///
  /// In en, this message translates to:
  /// **'DEKKANI'**
  String get dekkani;

  /// No description provided for @delete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get delete;

  /// No description provided for @deletenow.
  ///
  /// In en, this message translates to:
  /// **'Delete Now'**
  String get deletenow;

  /// No description provided for @deleteprofile.
  ///
  /// In en, this message translates to:
  /// **'Delete Profile'**
  String get deleteprofile;

  /// No description provided for @delhi.
  ///
  /// In en, this message translates to:
  /// **'DELHI'**
  String get delhi;

  /// No description provided for @deliveryboy.
  ///
  /// In en, this message translates to:
  /// **'DELIVERY BOY'**
  String get deliveryboy;

  /// No description provided for @denmark.
  ///
  /// In en, this message translates to:
  /// **'Denmark'**
  String get denmark;

  /// No description provided for @denomination.
  ///
  /// In en, this message translates to:
  /// **'Denomination'**
  String get denomination;

  /// No description provided for @dentist.
  ///
  /// In en, this message translates to:
  /// **'DENTIST'**
  String get dentist;

  /// No description provided for @description.
  ///
  /// In en, this message translates to:
  /// **'Description'**
  String get description;

  /// No description provided for @designation.
  ///
  /// In en, this message translates to:
  /// **'Designation'**
  String get designation;

  /// No description provided for @designer.
  ///
  /// In en, this message translates to:
  /// **'DESIGNER'**
  String get designer;

  /// No description provided for @details.
  ///
  /// In en, this message translates to:
  /// **'Details'**
  String get details;

  /// No description provided for @devadiga.
  ///
  /// In en, this message translates to:
  /// **'Devadiga'**
  String get devadiga;

  /// No description provided for @devandrakulavellalar.
  ///
  /// In en, this message translates to:
  /// **'DevandraKulaVellalar'**
  String get devandrakulavellalar;

  /// No description provided for @devanga.
  ///
  /// In en, this message translates to:
  /// **'DEVANGA'**
  String get devanga;

  /// No description provided for @devaravandlu.
  ///
  /// In en, this message translates to:
  /// **'DEVARAVANDLU'**
  String get devaravandlu;

  /// No description provided for @devatlilakula.
  ///
  /// In en, this message translates to:
  /// **'DEVATLILAKULA'**
  String get devatlilakula;

  /// No description provided for @dhanistaavittam.
  ///
  /// In en, this message translates to:
  /// **'Dhanista/Avittam'**
  String get dhanistaavittam;

  /// No description provided for @dhobi.
  ///
  /// In en, this message translates to:
  /// **'Dhobi'**
  String get dhobi;

  /// No description provided for @dhobimuslimturakachakalimuslimrajakas.
  ///
  /// In en, this message translates to:
  /// **'DHOBI MUSLIM / TURAKA CHAKALI / MUSLIM RAJAKAS'**
  String get dhobimuslimturakachakalimuslimrajakas;

  /// No description provided for @dhor.
  ///
  /// In en, this message translates to:
  /// **'DHOR'**
  String get dhor;

  /// No description provided for @dhuliapaikoputiya.
  ///
  /// In en, this message translates to:
  /// **'DHULIA / PAIKO / PUTIYA'**
  String get dhuliapaikoputiya;

  /// No description provided for @didntreceivecode.
  ///
  /// In en, this message translates to:
  /// **'Didn\'t receive code?'**
  String get didntreceivecode;

  /// No description provided for @differentlyabled.
  ///
  /// In en, this message translates to:
  /// **'Differently abled'**
  String get differentlyabled;

  /// No description provided for @digitalmedia_etvbharat_eenadunet.
  ///
  /// In en, this message translates to:
  /// **'Digital Media (ETV Bharat)(Eenadu.Net)'**
  String get digitalmedia_etvbharat_eenadunet;

  /// No description provided for @diploma.
  ///
  /// In en, this message translates to:
  /// **'DIPLOMA'**
  String get diploma;

  /// No description provided for @disabled.
  ///
  /// In en, this message translates to:
  /// **'Disabled'**
  String get disabled;

  /// No description provided for @disclaimer.
  ///
  /// In en, this message translates to:
  /// **'Disclaimer'**
  String get disclaimer;

  /// No description provided for @displayingonhomeofwebsite.
  ///
  /// In en, this message translates to:
  /// **'Displaying on Home of Website'**
  String get displayingonhomeofwebsite;

  /// No description provided for @divorcee.
  ///
  /// In en, this message translates to:
  /// **'Divorcee'**
  String get divorcee;

  /// No description provided for @djibouti.
  ///
  /// In en, this message translates to:
  /// **'Djibouti'**
  String get djibouti;

  /// No description provided for @dobackgroundchecks.
  ///
  /// In en, this message translates to:
  /// **'Do background checks'**
  String get dobackgroundchecks;

  /// No description provided for @doctor.
  ///
  /// In en, this message translates to:
  /// **'DOCTOR'**
  String get doctor;

  /// No description provided for @doctoraldegree.
  ///
  /// In en, this message translates to:
  /// **'DOCTORAL DEGREE'**
  String get doctoraldegree;

  /// No description provided for @documentsupload.
  ///
  /// In en, this message translates to:
  /// **'Documents Upload'**
  String get documentsupload;

  /// No description provided for @documentverification.
  ///
  /// In en, this message translates to:
  /// **'Document Verification'**
  String get documentverification;

  /// No description provided for @domdombarapaidipano.
  ///
  /// In en, this message translates to:
  /// **'DOM / DOMBARA / PAIDI / PANO'**
  String get domdombarapaidipano;

  /// No description provided for @dominica.
  ///
  /// In en, this message translates to:
  /// **'Dominica'**
  String get dominica;

  /// No description provided for @dominicanrepublic.
  ///
  /// In en, this message translates to:
  /// **'Dominican Republic'**
  String get dominicanrepublic;

  /// No description provided for @dommara.
  ///
  /// In en, this message translates to:
  /// **'DOMMARA'**
  String get dommara;

  /// No description provided for @done.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get done;

  /// No description provided for @dontknow.
  ///
  /// In en, this message translates to:
  /// **'Don\'t know'**
  String get dontknow;

  /// No description provided for @donts.
  ///
  /// In en, this message translates to:
  /// **'Dont\'s'**
  String get donts;

  /// No description provided for @dontuploadcroppedblurdarkimages.
  ///
  /// In en, this message translates to:
  /// **'Don\'t upload cropped/blur/Dark images'**
  String get dontuploadcroppedblurdarkimages;

  /// No description provided for @dontuploadcroppedblurdarkphotos.
  ///
  /// In en, this message translates to:
  /// **'Don\'t upload cropped/blur/Dark photos.'**
  String get dontuploadcroppedblurdarkphotos;

  /// No description provided for @dontuploadeditedimages.
  ///
  /// In en, this message translates to:
  /// **'Don\'t upload edited images'**
  String get dontuploadeditedimages;

  /// No description provided for @dontuploadeditedpictures_beautyapppictures.
  ///
  /// In en, this message translates to:
  /// **'Don\'t upload edited pictures(Beauty App pictures).'**
  String get dontuploadeditedpictures_beautyapppictures;

  /// No description provided for @dontuploadoldgroupchildhoodphotograph.
  ///
  /// In en, this message translates to:
  /// **'Don\'t upload old/group/childhood photograph.'**
  String get dontuploadoldgroupchildhoodphotograph;

  /// No description provided for @dontuploadphotoswhichhasaspecificsideofyourfaceornotfacingthecameraatallorhiddenbehindyourhair.
  ///
  /// In en, this message translates to:
  /// **'Don\'t upload photos which has a specific side of your face or not facing the camera at all or hidden behind your hair.'**
  String
      get dontuploadphotoswhichhasaspecificsideofyourfaceornotfacingthecameraatallorhiddenbehindyourhair;

  /// No description provided for @dontuploadpictureswithsunglassescaps.
  ///
  /// In en, this message translates to:
  /// **'Don\'t upload Pictures with sunglasses, caps.'**
  String get dontuploadpictureswithsunglassescaps;

  /// No description provided for @dos.
  ///
  /// In en, this message translates to:
  /// **'Do\'s'**
  String get dos;

  /// No description provided for @dosanddontsforuploadingdocuments.
  ///
  /// In en, this message translates to:
  /// **'Do\'s & Don\'ts for uploading Documents'**
  String get dosanddontsforuploadingdocuments;

  /// No description provided for @dosanddontsforuploadingphotos.
  ///
  /// In en, this message translates to:
  /// **'Do\'s & Don\'ts for uploading Photos'**
  String get dosanddontsforuploadingphotos;

  /// No description provided for @dosanddontstouploadidproof.
  ///
  /// In en, this message translates to:
  /// **'Do’s & Don’ts To Upload ID proof'**
  String get dosanddontstouploadidproof;

  /// No description provided for @dosdontsforuploadingdocuments.
  ///
  /// In en, this message translates to:
  /// **'Do\'s & Don\'ts for uploading Documents'**
  String get dosdontsforuploadingdocuments;

  /// No description provided for @dosdontsforuploadingphotos.
  ///
  /// In en, this message translates to:
  /// **'Do\'s & Don\'ts for uploading Photos'**
  String get dosdontsforuploadingphotos;

  /// No description provided for @dosdontstouploadidproof.
  ///
  /// In en, this message translates to:
  /// **'Do\'s & Don\'ts To Upload ID proof'**
  String get dosdontstouploadidproof;

  /// No description provided for @dosdontstouploadphotos.
  ///
  /// In en, this message translates to:
  /// **'Do\'s & Don\'ts To Upload Photos'**
  String get dosdontstouploadphotos;

  /// No description provided for @doyouwanttoshowyourprofile_fullbasic_view.
  ///
  /// In en, this message translates to:
  /// **'Do you want to Show your profile(Full/Basic) view'**
  String get doyouwanttoshowyourprofile_fullbasic_view;

  /// No description provided for @drink.
  ///
  /// In en, this message translates to:
  /// **'Drink'**
  String get drink;

  /// No description provided for @driver.
  ///
  /// In en, this message translates to:
  /// **'DRIVER'**
  String get driver;

  /// No description provided for @driving.
  ///
  /// In en, this message translates to:
  /// **'DRIVING'**
  String get driving;

  /// No description provided for @drivinglicense.
  ///
  /// In en, this message translates to:
  /// **'DRIVING LICENSE'**
  String get drivinglicense;

  /// No description provided for @dudekula.
  ///
  /// In en, this message translates to:
  /// **'DUDEKULA'**
  String get dudekula;

  /// No description provided for @duplicateprofile.
  ///
  /// In en, this message translates to:
  /// **'Duplicate profile'**
  String get duplicateprofile;

  /// No description provided for @duration.
  ///
  /// In en, this message translates to:
  /// **'Duration'**
  String get duration;

  /// No description provided for @eastgodavari.
  ///
  /// In en, this message translates to:
  /// **'EAST GODAVARI'**
  String get eastgodavari;

  /// No description provided for @easttimor.
  ///
  /// In en, this message translates to:
  /// **'East Timor'**
  String get easttimor;

  /// No description provided for @economist.
  ///
  /// In en, this message translates to:
  /// **'ECONOMIST'**
  String get economist;

  /// No description provided for @ecuador.
  ///
  /// In en, this message translates to:
  /// **'Ecuador'**
  String get ecuador;

  /// No description provided for @ediga.
  ///
  /// In en, this message translates to:
  /// **'Ediga'**
  String get ediga;

  /// No description provided for @edit.
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get edit;

  /// No description provided for @editpartnerpreference.
  ///
  /// In en, this message translates to:
  /// **'Edit Partner\nPreference'**
  String get editpartnerpreference;

  /// No description provided for @editpartnerpreferencesingleline.
  ///
  /// In en, this message translates to:
  /// **'Edit Partner Preference'**
  String get editpartnerpreferencesingleline;

  /// No description provided for @editprofile.
  ///
  /// In en, this message translates to:
  /// **'Edit Profile'**
  String get editprofile;

  /// No description provided for @edityourdefiendpartner.
  ///
  /// In en, this message translates to:
  /// **'Edit Your Defiend Partner'**
  String get edityourdefiendpartner;

  /// No description provided for @edityourprofileasperyourupdatedinformation.
  ///
  /// In en, this message translates to:
  /// **'Edit your profile as per your updated Information'**
  String get edityourprofileasperyourupdatedinformation;

  /// No description provided for @education.
  ///
  /// In en, this message translates to:
  /// **'Education'**
  String get education;

  /// No description provided for @educationalandemploymentinfo.
  ///
  /// In en, this message translates to:
  /// **'Educational & Employment Info'**
  String get educationalandemploymentinfo;

  /// No description provided for @educationaldetails.
  ///
  /// In en, this message translates to:
  /// **'Educational Details'**
  String get educationaldetails;

  /// No description provided for @educationtrainingscience.
  ///
  /// In en, this message translates to:
  /// **'Education, Training & Science'**
  String get educationtrainingscience;

  /// No description provided for @eenaduisthelargestcirculatedtelugudailyandoneofthelargestreadnewspapersinindia.
  ///
  /// In en, this message translates to:
  /// **'Eenadu is the largest circulated Telugu daily and one of the largest read newspapers in India. It always has been a pioneer in print journalism and identified with setting trends through innovations and technology. Eenadu’s consistent date with technology is aimed at generating efficient and timely delivery of products and services to its customers.\nThe daily currently has 23 editions from different parts of Andhra Pradesh, Telangana, New Delhi, Mumbai, Chennai, Bangalore and catering to all sections of the society. The wide reach has madeeenadu synonymous with Telugu language, culture and voice of people. '**
  String
      get eenaduisthelargestcirculatedtelugudailyandoneofthelargestreadnewspapersinindia;

  /// No description provided for @eenaduoffice.
  ///
  /// In en, this message translates to:
  /// **'Eenadu Corporate office'**
  String get eenaduoffice;

  /// No description provided for @eenadupellipandiri.
  ///
  /// In en, this message translates to:
  /// **'Eenadu Pellipandiri'**
  String get eenadupellipandiri;

  /// No description provided for @eenadupellipandiricorporateofficeaddress.
  ///
  /// In en, this message translates to:
  /// **'Eenadu Pellipandiri, Eenadu Corporate office, Ramoji Film City, Anajpur Village, Ranga Reddy Dist, Telangana - 501512'**
  String get eenadupellipandiricorporateofficeaddress;

  /// No description provided for @eenadupellipandiricomeswithexcellentuser.
  ///
  /// In en, this message translates to:
  /// **'Eenadu Pellipandiri comes with excellent user-friendly features and navigation which assures members a hassle-free tour through the Portal and Mobile Applications for profile-searching. Prospective brides and grooms can avail benefits of faster and sustained search and national and international visibility of profiles. Beside Eenadu Pellipandiri ensures stringent security and honour of privacy for all profiles. Aimed at providing the ideal platform for the right match, the portal offers attractive paid packages for members to upgrade and avail access to profiles of their choice. The first step in choosing your perfect life partner.'**
  String get eenadupellipandiricomeswithexcellentuser;

  /// No description provided for @eenadupellipandiriisaninitiativeofeenadutoprovideadedicatedmatrimonyservice.
  ///
  /// In en, this message translates to:
  /// **'Eenadu Pellipandiri is an initiative of Eenadu to provide a dedicated matrimony service conceived exclusively for Telugus. Leveraging the growing internet patronage and promise in online matrimony search practice, Eenadu forayed into the operations offering full-fledged services for prospective members.'**
  String
      get eenadupellipandiriisaninitiativeofeenadutoprovideadedicatedmatrimonyservice;

  /// No description provided for @eenadupellipandiripackages.
  ///
  /// In en, this message translates to:
  /// **'Eenadu Pellipandiri Packages'**
  String get eenadupellipandiripackages;

  /// No description provided for @eenadupellipandiriparichayavedikaisauniqueserviceofferedbyeenadupellipandiri.
  ///
  /// In en, this message translates to:
  /// **'\'Eenadu Pellipandiri Parichaya Vedika\' is a unique service offered by Eenadu Pellipandiri, This unique interactive feature is specially designed for prospective brides and bridegrooms of same religion and same community to meet and select their life partners in an interactive session arranged by Eenadu Pellipandiri.'**
  String
      get eenadupellipandiriparichayavedikaisauniqueserviceofferedbyeenadupellipandiri;

  /// No description provided for @eenadu_ramojigroup.
  ///
  /// In en, this message translates to:
  /// **'Eenadu (Ramoji Group)'**
  String get eenadu_ramojigroup;

  /// No description provided for @eggetarian.
  ///
  /// In en, this message translates to:
  /// **'Eggetarian'**
  String get eggetarian;

  /// No description provided for @ekiriekila.
  ///
  /// In en, this message translates to:
  /// **'EKIRI / EKILA'**
  String get ekiriekila;

  /// No description provided for @elsalvador.
  ///
  /// In en, this message translates to:
  /// **'El Salvador'**
  String get elsalvador;

  /// No description provided for @eluru.
  ///
  /// In en, this message translates to:
  /// **'ELURU'**
  String get eluru;

  /// No description provided for @email.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get email;

  /// No description provided for @emailid.
  ///
  /// In en, this message translates to:
  /// **'Email Id'**
  String get emailid;

  /// No description provided for @emailverification.
  ///
  /// In en, this message translates to:
  /// **'Email Verification'**
  String get emailverification;

  /// No description provided for @emailyourphotosdocumentsto.
  ///
  /// In en, this message translates to:
  /// **'E-mail your Photos/Documents to'**
  String get emailyourphotosdocumentsto;

  /// No description provided for @employeementstatus.
  ///
  /// In en, this message translates to:
  /// **'Employeement Status'**
  String get employeementstatus;

  /// No description provided for @employmentdetails.
  ///
  /// In en, this message translates to:
  /// **'Employment Details'**
  String get employmentdetails;

  /// No description provided for @employmentlocation.
  ///
  /// In en, this message translates to:
  /// **'Employment Location'**
  String get employmentlocation;

  /// No description provided for @employmentstatus.
  ///
  /// In en, this message translates to:
  /// **'Employment Status'**
  String get employmentstatus;

  /// No description provided for @engineer.
  ///
  /// In en, this message translates to:
  /// **'ENGINEER'**
  String get engineer;

  /// No description provided for @engineer_mechanical.
  ///
  /// In en, this message translates to:
  /// **'ENGINEER (MECHANICAL)'**
  String get engineer_mechanical;

  /// No description provided for @engineer_production.
  ///
  /// In en, this message translates to:
  /// **'ENGINEER (PRODUCTION)'**
  String get engineer_production;

  /// No description provided for @engineer_project.
  ///
  /// In en, this message translates to:
  /// **'ENGINEER (PROJECT)'**
  String get engineer_project;

  /// No description provided for @english.
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get english;

  /// No description provided for @enter6digitscodethatyouhavereceivedtoyourmailmobileno.
  ///
  /// In en, this message translates to:
  /// **'Enter 6 digits code that you have received to your Mail/Mobile no'**
  String get enter6digitscodethatyouhavereceivedtoyourmailmobileno;

  /// No description provided for @enteremailotpdetailsandverifyyouremail.
  ///
  /// In en, this message translates to:
  /// **'Enter Email OTP details And Verify your Email'**
  String get enteremailotpdetailsandverifyyouremail;

  /// No description provided for @enternewnumber.
  ///
  /// In en, this message translates to:
  /// **'Enter New Number'**
  String get enternewnumber;

  /// No description provided for @enterotp.
  ///
  /// In en, this message translates to:
  /// **'Enter OTP'**
  String get enterotp;

  /// No description provided for @enterotphere.
  ///
  /// In en, this message translates to:
  /// **'Enter OTP Here'**
  String get enterotphere;

  /// No description provided for @entertainmentinfrastructure_ramojifilmcity.
  ///
  /// In en, this message translates to:
  /// **'Entertainment infrastructure (Ramoji Film City)'**
  String get entertainmentinfrastructure_ramojifilmcity;

  /// No description provided for @entertainmentprofessional.
  ///
  /// In en, this message translates to:
  /// **'ENTERTAINMENT PROFESSIONAL'**
  String get entertainmentprofessional;

  /// No description provided for @enterurlofthepage.
  ///
  /// In en, this message translates to:
  /// **'Enter URL(Link) Of the page'**
  String get enterurlofthepage;

  /// No description provided for @enterverificationcode.
  ///
  /// In en, this message translates to:
  /// **'Enter Verification Code'**
  String get enterverificationcode;

  /// No description provided for @enteryourdetailsfortheverificationwewillsend6digitcode.
  ///
  /// In en, this message translates to:
  /// **'Enter your details for the verification we will send 6 digit code'**
  String get enteryourdetailsfortheverificationwewillsend6digitcode;

  /// No description provided for @enteryourfacebookurl.
  ///
  /// In en, this message translates to:
  /// **'Enter Your Facebook URL'**
  String get enteryourfacebookurl;

  /// No description provided for @enteryourlindedinurl.
  ///
  /// In en, this message translates to:
  /// **'Enter Your Linkedin URL'**
  String get enteryourlindedinurl;

  /// No description provided for @enteryourotpcodehere.
  ///
  /// In en, this message translates to:
  /// **'Enter your OTP code here'**
  String get enteryourotpcodehere;

  /// No description provided for @episcopal.
  ///
  /// In en, this message translates to:
  /// **'EPISCOPAL'**
  String get episcopal;

  /// No description provided for @epverifys.
  ///
  /// In en, this message translates to:
  /// **'Eenadu Pellipandiri verifies every users mobile number, and also ensures that every user profile undergoes double check screening by our team.'**
  String get epverifys;

  /// No description provided for @equatorialguinea.
  ///
  /// In en, this message translates to:
  /// **'Equatorial Guinea'**
  String get equatorialguinea;

  /// No description provided for @eritrea.
  ///
  /// In en, this message translates to:
  /// **'Eritrea'**
  String get eritrea;

  /// No description provided for @estonia.
  ///
  /// In en, this message translates to:
  /// **'Estonia'**
  String get estonia;

  /// No description provided for @ethiopia.
  ///
  /// In en, this message translates to:
  /// **'Ethiopia'**
  String get ethiopia;

  /// No description provided for @euro.
  ///
  /// In en, this message translates to:
  /// **'EURO'**
  String get euro;

  /// No description provided for @evangelical.
  ///
  /// In en, this message translates to:
  /// **'EVANGELICAL'**
  String get evangelical;

  /// No description provided for @evangelist.
  ///
  /// In en, this message translates to:
  /// **'Evangelist'**
  String get evangelist;

  /// No description provided for @evenifyouarecomfortableandcompatiblewiththepersonmakesuretomeetthepersonfacetofacetip.
  ///
  /// In en, this message translates to:
  /// **'Even if you are comfortable and compatible with the person, make sure to meet the person face-to-face. This includes the prospective bride/groom’s parents and relatives. You can also meet the person at their work. Ensure to undergo a thorough personal reference check. You can also take a look at their social media profiles. If the person does not share any job details or job location, be cautious. Do not commit to marriage with such people.'**
  String
      get evenifyouarecomfortableandcompatiblewiththepersonmakesuretomeetthepersonfacetofacetip;

  /// No description provided for @eventmanager.
  ///
  /// In en, this message translates to:
  /// **'EVENT MANAGER'**
  String get eventmanager;

  /// No description provided for @events.
  ///
  /// In en, this message translates to:
  /// **'Events'**
  String get events;

  /// No description provided for @eventsattending.
  ///
  /// In en, this message translates to:
  /// **'Events Attending'**
  String get eventsattending;

  /// No description provided for @eventsregistrationform.
  ///
  /// In en, this message translates to:
  /// **'Events Registration Form'**
  String get eventsregistrationform;

  /// No description provided for @exclusiveparichayavedikaevents.
  ///
  /// In en, this message translates to:
  /// **'Exclusive Parichaya Vedika Events'**
  String get exclusiveparichayavedikaevents;

  /// No description provided for @executive.
  ///
  /// In en, this message translates to:
  /// **'EXECUTIVE'**
  String get executive;

  /// No description provided for @expiryvalidity.
  ///
  /// In en, this message translates to:
  /// **'Expiry/Validity'**
  String get expiryvalidity;

  /// No description provided for @expressinterest.
  ///
  /// In en, this message translates to:
  /// **'Express Interest'**
  String get expressinterest;

  /// No description provided for @expressinterestpopupnote.
  ///
  /// In en, this message translates to:
  /// **'Note : Your Interest will be sent as an SMS(Mobile alert) & Email to the Requested User'**
  String get expressinterestpopupnote;

  /// No description provided for @expressinterestreceived.
  ///
  /// In en, this message translates to:
  /// **'Express Interest - Received'**
  String get expressinterestreceived;

  /// No description provided for @expressinterestsent.
  ///
  /// In en, this message translates to:
  /// **'Express Interest - Sent'**
  String get expressinterestsent;

  /// No description provided for @expressinterestsentsuccessfully.
  ///
  /// In en, this message translates to:
  /// **'Express Interest sent Successfully'**
  String get expressinterestsentsuccessfully;

  /// No description provided for @expressyourinterest.
  ///
  /// In en, this message translates to:
  /// **'Express Your Interest'**
  String get expressyourinterest;

  /// No description provided for @ezhava.
  ///
  /// In en, this message translates to:
  /// **'Ezhava'**
  String get ezhava;

  /// No description provided for @facebook.
  ///
  /// In en, this message translates to:
  /// **'Facebook'**
  String get facebook;

  /// No description provided for @factoryworker.
  ///
  /// In en, this message translates to:
  /// **'FACTORY WORKER'**
  String get factoryworker;

  /// No description provided for @fair.
  ///
  /// In en, this message translates to:
  /// **'Fair'**
  String get fair;

  /// No description provided for @fakeerghantafhakirlufhakirbudbudkidarve.
  ///
  /// In en, this message translates to:
  /// **'FAKEER / GHANTA FHAKIRLU / FHAKIR BUDBUDKI / DARVE'**
  String get fakeerghantafhakirlufhakirbudbudkidarve;

  /// No description provided for @falklandislands.
  ///
  /// In en, this message translates to:
  /// **'Falkland Islands'**
  String get falklandislands;

  /// No description provided for @familycurrentliving.
  ///
  /// In en, this message translates to:
  /// **'Family Current Living'**
  String get familycurrentliving;

  /// No description provided for @familydetails.
  ///
  /// In en, this message translates to:
  /// **'Family Details'**
  String get familydetails;

  /// No description provided for @familyfriendsothercontact.
  ///
  /// In en, this message translates to:
  /// **'Family/Friends/Other Contact'**
  String get familyfriendsothercontact;

  /// No description provided for @familyhometown.
  ///
  /// In en, this message translates to:
  /// **'Family Hometown'**
  String get familyhometown;

  /// No description provided for @familyincome.
  ///
  /// In en, this message translates to:
  /// **'Family Income'**
  String get familyincome;

  /// No description provided for @familyinfo.
  ///
  /// In en, this message translates to:
  /// **'Family Info'**
  String get familyinfo;

  /// No description provided for @familymembers.
  ///
  /// In en, this message translates to:
  /// **'Family members'**
  String get familymembers;

  /// No description provided for @familyorfriendsorothercontactperson.
  ///
  /// In en, this message translates to:
  /// **'Family/Friends/Other Contact Person'**
  String get familyorfriendsorothercontactperson;

  /// No description provided for @familytype.
  ///
  /// In en, this message translates to:
  /// **'Family Type'**
  String get familytype;

  /// No description provided for @faqs.
  ///
  /// In en, this message translates to:
  /// **'FAQ\'s'**
  String get faqs;

  /// No description provided for @faqsfull.
  ///
  /// In en, this message translates to:
  /// **'Frequently Asked Questions'**
  String get faqsfull;

  /// No description provided for @farmer.
  ///
  /// In en, this message translates to:
  /// **'FARMER'**
  String get farmer;

  /// No description provided for @faroeislands.
  ///
  /// In en, this message translates to:
  /// **'Faroe Islands'**
  String get faroeislands;

  /// No description provided for @fashiondesigner.
  ///
  /// In en, this message translates to:
  /// **'FASHION DESIGNER'**
  String get fashiondesigner;

  /// No description provided for @father.
  ///
  /// In en, this message translates to:
  /// **'Father'**
  String get father;

  /// No description provided for @fathername.
  ///
  /// In en, this message translates to:
  /// **'Father Name'**
  String get fathername;

  /// No description provided for @fathersoccupation.
  ///
  /// In en, this message translates to:
  /// **'Father\'s Occupation'**
  String get fathersoccupation;

  /// No description provided for @favourite.
  ///
  /// In en, this message translates to:
  /// **'Favourite'**
  String get favourite;

  /// No description provided for @featuredprofiles.
  ///
  /// In en, this message translates to:
  /// **'Featured Profiles'**
  String get featuredprofiles;

  /// No description provided for @features.
  ///
  /// In en, this message translates to:
  /// **'Features'**
  String get features;

  /// No description provided for @feedback.
  ///
  /// In en, this message translates to:
  /// **'Feedback'**
  String get feedback;

  /// No description provided for @female.
  ///
  /// In en, this message translates to:
  /// **'Female'**
  String get female;

  /// No description provided for @fernando.
  ///
  /// In en, this message translates to:
  /// **'Fernando'**
  String get fernando;

  /// No description provided for @fewwordsaboutyourfamily.
  ///
  /// In en, this message translates to:
  /// **'Few words about your family'**
  String get fewwordsaboutyourfamily;

  /// No description provided for @fieldsmarkedaremandatory.
  ///
  /// In en, this message translates to:
  /// **'Fields marked are mandatory'**
  String get fieldsmarkedaremandatory;

  /// No description provided for @fiftyyearsofeenadubrandlegacyandtrust.
  ///
  /// In en, this message translates to:
  /// **'50+ years of Eenadu Brand Legacy and Trust'**
  String get fiftyyearsofeenadubrandlegacyandtrust;

  /// No description provided for @fijiislands.
  ///
  /// In en, this message translates to:
  /// **'Fiji Islands'**
  String get fijiislands;

  /// No description provided for @filmdistribution_mayuridistributors.
  ///
  /// In en, this message translates to:
  /// **'Film distribution (Mayuri Distributors)'**
  String get filmdistribution_mayuridistributors;

  /// No description provided for @filmproduction_ushakironmovies.
  ///
  /// In en, this message translates to:
  /// **'Film production (Usha Kiron Movies)'**
  String get filmproduction_ushakironmovies;

  /// No description provided for @filter.
  ///
  /// In en, this message translates to:
  /// **'Filter'**
  String get filter;

  /// No description provided for @filterby.
  ///
  /// In en, this message translates to:
  /// **'Filter By'**
  String get filterby;

  /// No description provided for @filters.
  ///
  /// In en, this message translates to:
  /// **'Filters'**
  String get filters;

  /// No description provided for @financeprofessional.
  ///
  /// In en, this message translates to:
  /// **'FINANCE PROFESSIONAL'**
  String get financeprofessional;

  /// No description provided for @findyourlifepartner.
  ///
  /// In en, this message translates to:
  /// **'Find your Life Partner'**
  String get findyourlifepartner;

  /// No description provided for @finland.
  ///
  /// In en, this message translates to:
  /// **'Finland'**
  String get finland;

  /// No description provided for @fitness.
  ///
  /// In en, this message translates to:
  /// **'FITNESS'**
  String get fitness;

  /// No description provided for @flightattendant.
  ///
  /// In en, this message translates to:
  /// **'FLIGHT ATTENDANT'**
  String get flightattendant;

  /// No description provided for @fmcgpriyafoods.
  ///
  /// In en, this message translates to:
  /// **'FMCG (Priya Foods)'**
  String get fmcgpriyafoods;

  /// No description provided for @followus.
  ///
  /// In en, this message translates to:
  /// **'Follow us'**
  String get followus;

  /// No description provided for @foodhabits.
  ///
  /// In en, this message translates to:
  /// **'Food Habits'**
  String get foodhabits;

  /// No description provided for @foranyqueriesclarificationpleasecontactusinthe.
  ///
  /// In en, this message translates to:
  /// **'For any Queries / Clarification Please Contact us in the'**
  String get foranyqueriesclarificationpleasecontactusinthe;

  /// No description provided for @foranyqueriessupportinfo.
  ///
  /// In en, this message translates to:
  /// **'For any Queries/Support/Info'**
  String get foranyqueriessupportinfo;

  /// No description provided for @forgotidpassword.
  ///
  /// In en, this message translates to:
  /// **'Forgot Id / Password ?'**
  String get forgotidpassword;

  /// No description provided for @forgotpassword.
  ///
  /// In en, this message translates to:
  /// **'Forgot Password?'**
  String get forgotpassword;

  /// No description provided for @forgotresetpassword.
  ///
  /// In en, this message translates to:
  /// **'Forgot / Reset Password'**
  String get forgotresetpassword;

  /// No description provided for @fortechnicalrelatedissues.
  ///
  /// In en, this message translates to:
  /// **'For Technical Related Issues'**
  String get fortechnicalrelatedissues;

  /// No description provided for @forthcomingparichayavedikas.
  ///
  /// In en, this message translates to:
  /// **'Forthcoming Parichaya Vedikas'**
  String get forthcomingparichayavedikas;

  /// No description provided for @forwardorshare.
  ///
  /// In en, this message translates to:
  /// **'Forward/Share'**
  String get forwardorshare;

  /// No description provided for @france.
  ///
  /// In en, this message translates to:
  /// **'France'**
  String get france;

  /// No description provided for @fraudalerttipeswhilewedoourbesttoidentify.
  ///
  /// In en, this message translates to:
  /// **'While we do our best to identify and delete inappropriate profiles, some users might deliberately enter incorrect information, misrepresent themselves and get their profiles live on site'**
  String get fraudalerttipeswhilewedoourbesttoidentify;

  /// No description provided for @fraudalerttips.
  ///
  /// In en, this message translates to:
  /// **'Fraud Alert Tips'**
  String get fraudalerttips;

  /// No description provided for @fraudsteremailid.
  ///
  /// In en, this message translates to:
  /// **'Fraudster Email ID'**
  String get fraudsteremailid;

  /// No description provided for @fraudstername.
  ///
  /// In en, this message translates to:
  /// **'Fraudster Name'**
  String get fraudstername;

  /// No description provided for @fraudsterphoneno.
  ///
  /// In en, this message translates to:
  /// **'Fraudster Phone No'**
  String get fraudsterphoneno;

  /// No description provided for @fraudsterprofileid.
  ///
  /// In en, this message translates to:
  /// **'Fraudster Profile ID'**
  String get fraudsterprofileid;

  /// No description provided for @free.
  ///
  /// In en, this message translates to:
  /// **'Free'**
  String get free;

  /// No description provided for @freeregistration.
  ///
  /// In en, this message translates to:
  /// **'Free Registration'**
  String get freeregistration;

  /// No description provided for @freeusercanuploadonly1photo.
  ///
  /// In en, this message translates to:
  /// **'(Free user can upload only 1 Photo)'**
  String get freeusercanuploadonly1photo;

  /// No description provided for @french.
  ///
  /// In en, this message translates to:
  /// **'FRENCH'**
  String get french;

  /// No description provided for @frenchguiana.
  ///
  /// In en, this message translates to:
  /// **'French Guiana'**
  String get frenchguiana;

  /// No description provided for @frenchpolynesia.
  ///
  /// In en, this message translates to:
  /// **'French Polynesia'**
  String get frenchpolynesia;

  /// No description provided for @friendlyfeaturesandnavigationwhichassuresmembersahassle.
  ///
  /// In en, this message translates to:
  /// **'Eenadu Pellipandiri is an initiative of Eenadu to provide a dedicated matrimony service conceived exclusively for Telugus. Leveraging the growing internet patronage and promise in online matrimony search practice, Eenadu forayed into the operations offering full-fledged services for prospective members.'**
  String get friendlyfeaturesandnavigationwhichassuresmembersahassle;

  /// No description provided for @friends.
  ///
  /// In en, this message translates to:
  /// **'Friends'**
  String get friends;

  /// No description provided for @from.
  ///
  /// In en, this message translates to:
  /// **'From'**
  String get from;

  /// No description provided for @frontside.
  ///
  /// In en, this message translates to:
  /// **'Front Side'**
  String get frontside;

  /// No description provided for @ft.
  ///
  /// In en, this message translates to:
  /// **'Ft'**
  String get ft;

  /// No description provided for @fullview.
  ///
  /// In en, this message translates to:
  /// **'Full View'**
  String get fullview;

  /// No description provided for @fullviewrequest.
  ///
  /// In en, this message translates to:
  /// **'Full View Request'**
  String get fullviewrequest;

  /// No description provided for @fullviewrequestsentsuccessfully.
  ///
  /// In en, this message translates to:
  /// **'Full view Request sent Successfully'**
  String get fullviewrequestsentsuccessfully;

  /// No description provided for @gabit.
  ///
  /// In en, this message translates to:
  /// **'Gabit'**
  String get gabit;

  /// No description provided for @gabon.
  ///
  /// In en, this message translates to:
  /// **'Gabon'**
  String get gabon;

  /// No description provided for @gadaba.
  ///
  /// In en, this message translates to:
  /// **'Gadaba'**
  String get gadaba;

  /// No description provided for @gadababodogutobkallayiparangikather.
  ///
  /// In en, this message translates to:
  /// **'GADABA / BODO / GUTOB / KALLAYI / PARANGI / KATHER'**
  String get gadababodogutobkallayiparangikather;

  /// No description provided for @gajulabalija.
  ///
  /// In en, this message translates to:
  /// **'GAJULA BALIJA'**
  String get gajulabalija;

  /// No description provided for @gajulakapus.
  ///
  /// In en, this message translates to:
  /// **'Gajulakapus'**
  String get gajulakapus;

  /// No description provided for @gamalla.
  ///
  /// In en, this message translates to:
  /// **'Gamalla'**
  String get gamalla;

  /// No description provided for @gambia.
  ///
  /// In en, this message translates to:
  /// **'Gambia'**
  String get gambia;

  /// No description provided for @gandla.
  ///
  /// In en, this message translates to:
  /// **'GANDLA'**
  String get gandla;

  /// No description provided for @gangaputra.
  ///
  /// In en, this message translates to:
  /// **'GANGAPUTRA'**
  String get gangaputra;

  /// No description provided for @gangavar.
  ///
  /// In en, this message translates to:
  /// **'GANGAVAR'**
  String get gangavar;

  /// No description provided for @gangavaru.
  ///
  /// In en, this message translates to:
  /// **'Gangavaru'**
  String get gangavaru;

  /// No description provided for @gangiredlavaru.
  ///
  /// In en, this message translates to:
  /// **'GANGIREDLAVARU'**
  String get gangiredlavaru;

  /// No description provided for @ganiga.
  ///
  /// In en, this message translates to:
  /// **'Ganiga'**
  String get ganiga;

  /// No description provided for @ganika.
  ///
  /// In en, this message translates to:
  /// **'Ganika'**
  String get ganika;

  /// No description provided for @garadimuslimgaradollu.
  ///
  /// In en, this message translates to:
  /// **'GARADI MUSLIM / GARADOLLU'**
  String get garadimuslimgaradollu;

  /// No description provided for @gardening.
  ///
  /// In en, this message translates to:
  /// **'GARDENING'**
  String get gardening;

  /// No description provided for @garhwali.
  ///
  /// In en, this message translates to:
  /// **'Garhwali'**
  String get garhwali;

  /// No description provided for @garo.
  ///
  /// In en, this message translates to:
  /// **'Garo'**
  String get garo;

  /// No description provided for @gavara.
  ///
  /// In en, this message translates to:
  /// **'GAVARA'**
  String get gavara;

  /// No description provided for @gemini.
  ///
  /// In en, this message translates to:
  /// **'Gemini'**
  String get gemini;

  /// No description provided for @gender.
  ///
  /// In en, this message translates to:
  /// **'Gender'**
  String get gender;

  /// No description provided for @general.
  ///
  /// In en, this message translates to:
  /// **'General'**
  String get general;

  /// No description provided for @georgia.
  ///
  /// In en, this message translates to:
  /// **'Georgia'**
  String get georgia;

  /// No description provided for @german.
  ///
  /// In en, this message translates to:
  /// **'GERMAN'**
  String get german;

  /// No description provided for @germany.
  ///
  /// In en, this message translates to:
  /// **'Germany'**
  String get germany;

  /// No description provided for @getgenuineprofilesuggestions.
  ///
  /// In en, this message translates to:
  /// **'Get genuine Profile suggestions'**
  String get getgenuineprofilesuggestions;

  /// No description provided for @ghana.
  ///
  /// In en, this message translates to:
  /// **'Ghana'**
  String get ghana;

  /// No description provided for @ghasihaddirellichachandi.
  ///
  /// In en, this message translates to:
  /// **'GHASI / HADDI / RELLI / CHACHANDI'**
  String get ghasihaddirellichachandi;

  /// No description provided for @gibraltar.
  ///
  /// In en, this message translates to:
  /// **'Gibraltar'**
  String get gibraltar;

  /// No description provided for @giniyar.
  ///
  /// In en, this message translates to:
  /// **'GINIYAR'**
  String get giniyar;

  /// No description provided for @goa.
  ///
  /// In en, this message translates to:
  /// **'GOA'**
  String get goa;

  /// No description provided for @goala.
  ///
  /// In en, this message translates to:
  /// **'Goala'**
  String get goala;

  /// No description provided for @goan.
  ///
  /// In en, this message translates to:
  /// **'Goan'**
  String get goan;

  /// No description provided for @godaba.
  ///
  /// In en, this message translates to:
  /// **'GODABA'**
  String get godaba;

  /// No description provided for @godagaligodagula.
  ///
  /// In en, this message translates to:
  /// **'GODAGALI / GODAGULA'**
  String get godagaligodagula;

  /// No description provided for @godari.
  ///
  /// In en, this message translates to:
  /// **'GODARI'**
  String get godari;

  /// No description provided for @golla.
  ///
  /// In en, this message translates to:
  /// **'Golla'**
  String get golla;

  /// No description provided for @gondrajgondnaikpodkoitur.
  ///
  /// In en, this message translates to:
  /// **'GOND / RAJGOND / NAIKPOD / KOITUR'**
  String get gondrajgondnaikpodkoitur;

  /// No description provided for @goondla.
  ///
  /// In en, this message translates to:
  /// **'GOONDLA'**
  String get goondla;

  /// No description provided for @gosangigosangimuslimphakeersayebulu.
  ///
  /// In en, this message translates to:
  /// **'GOSANGI / GOSANGI MUSLIM / PHAKEER SAYEBULU'**
  String get gosangigosangimuslimphakeersayebulu;

  /// No description provided for @gothramgotra.
  ///
  /// In en, this message translates to:
  /// **'Gothram/Gotra'**
  String get gothramgotra;

  /// No description provided for @gothramorgotra.
  ///
  /// In en, this message translates to:
  /// **'Gothram/Gotra'**
  String get gothramorgotra;

  /// No description provided for @gotrala.
  ///
  /// In en, this message translates to:
  /// **'GOTRALA'**
  String get gotrala;

  /// No description provided for @goudgowdagoudugamallagoundlaediga.
  ///
  /// In en, this message translates to:
  /// **'GOUD / GOWDA / GOUDU / GAMALLA / GOUNDLA / EDIGA'**
  String get goudgowdagoudugamallagoundlaediga;

  /// No description provided for @gounder.
  ///
  /// In en, this message translates to:
  /// **'Gounder'**
  String get gounder;

  /// No description provided for @goundla.
  ///
  /// In en, this message translates to:
  /// **'Goundla'**
  String get goundla;

  /// No description provided for @governmentemployee.
  ///
  /// In en, this message translates to:
  /// **'GOVERNMENT EMPLOYEE'**
  String get governmentemployee;

  /// No description provided for @gowda.
  ///
  /// In en, this message translates to:
  /// **'Gowda'**
  String get gowda;

  /// No description provided for @grandparents.
  ///
  /// In en, this message translates to:
  /// **'Grand Parents'**
  String get grandparents;

  /// No description provided for @greece.
  ///
  /// In en, this message translates to:
  /// **'Greece'**
  String get greece;

  /// No description provided for @greenland.
  ///
  /// In en, this message translates to:
  /// **'Greenland'**
  String get greenland;

  /// No description provided for @grenada.
  ///
  /// In en, this message translates to:
  /// **'Grenada'**
  String get grenada;

  /// No description provided for @grievancebottomnote.
  ///
  /// In en, this message translates to:
  /// **'Grievance Form Only for Public Complaints relating to content on the site'**
  String get grievancebottomnote;

  /// No description provided for @grievancenote.
  ///
  /// In en, this message translates to:
  /// **'Please tell us the reason for your complaint/concern. Choose an option which most closely matches with your concern. If you are unsure which option to choose, please select the last option.'**
  String get grievancenote;

  /// No description provided for @grievanceofficer.
  ///
  /// In en, this message translates to:
  /// **'Grievance Officer'**
  String get grievanceofficer;

  /// No description provided for @groom.
  ///
  /// In en, this message translates to:
  /// **'Groom'**
  String get groom;

  /// No description provided for @groomdetails.
  ///
  /// In en, this message translates to:
  /// **'Groom Details'**
  String get groomdetails;

  /// No description provided for @guadeloupe.
  ///
  /// In en, this message translates to:
  /// **'Guadeloupe'**
  String get guadeloupe;

  /// No description provided for @guam.
  ///
  /// In en, this message translates to:
  /// **'Guam'**
  String get guam;

  /// No description provided for @guatemala.
  ///
  /// In en, this message translates to:
  /// **'Guatemala'**
  String get guatemala;

  /// No description provided for @gudala.
  ///
  /// In en, this message translates to:
  /// **'GUDALA'**
  String get gudala;

  /// No description provided for @guddieluguvallumusalmankeelugurralavallu.
  ///
  /// In en, this message translates to:
  /// **'GUDDI ELUGUVALLU / MUSALMAN KEELU GURRALAVALLU'**
  String get guddieluguvallumusalmankeelugurralavallu;

  /// No description provided for @gudia.
  ///
  /// In en, this message translates to:
  /// **'Gudia'**
  String get gudia;

  /// No description provided for @gudiagudiya.
  ///
  /// In en, this message translates to:
  /// **'GUDIA / GUDIYA'**
  String get gudiagudiya;

  /// No description provided for @guinea.
  ///
  /// In en, this message translates to:
  /// **'Guinea'**
  String get guinea;

  /// No description provided for @guineabissau.
  ///
  /// In en, this message translates to:
  /// **'Guinea-Bissau'**
  String get guineabissau;

  /// No description provided for @gujarat.
  ///
  /// In en, this message translates to:
  /// **'GUJARAT'**
  String get gujarat;

  /// No description provided for @gujarati.
  ///
  /// In en, this message translates to:
  /// **'GUJARATI'**
  String get gujarati;

  /// No description provided for @gundla.
  ///
  /// In en, this message translates to:
  /// **'Gundla'**
  String get gundla;

  /// No description provided for @guntur.
  ///
  /// In en, this message translates to:
  /// **'GUNTUR'**
  String get guntur;

  /// No description provided for @gupta.
  ///
  /// In en, this message translates to:
  /// **'Gupta'**
  String get gupta;

  /// No description provided for @guyana.
  ///
  /// In en, this message translates to:
  /// **'Guyana'**
  String get guyana;

  /// No description provided for @habits.
  ///
  /// In en, this message translates to:
  /// **'Habits'**
  String get habits;

  /// No description provided for @haiti.
  ///
  /// In en, this message translates to:
  /// **'Haiti'**
  String get haiti;

  /// No description provided for @hajamnaimuslimnavid.
  ///
  /// In en, this message translates to:
  /// **'HAJAM / NAI MUSLIM / NAVID'**
  String get hajamnaimuslimnavid;

  /// No description provided for @hanafi.
  ///
  /// In en, this message translates to:
  /// **'HANAFI'**
  String get hanafi;

  /// No description provided for @handpickedmatches.
  ///
  /// In en, this message translates to:
  /// **'Handpicked Matches'**
  String get handpickedmatches;

  /// No description provided for @harassesormisbehavesoverphonechatmail.
  ///
  /// In en, this message translates to:
  /// **'Harasses or misbehaves over Phone / Chat / Mail'**
  String get harassesormisbehavesoverphonechatmail;

  /// No description provided for @haryana.
  ///
  /// In en, this message translates to:
  /// **'HARYANA'**
  String get haryana;

  /// No description provided for @haryanvi.
  ///
  /// In en, this message translates to:
  /// **'HARYANVI'**
  String get haryanvi;

  /// No description provided for @hasthaatham.
  ///
  /// In en, this message translates to:
  /// **'Hastha/Atham'**
  String get hasthaatham;

  /// No description provided for @hatkar.
  ///
  /// In en, this message translates to:
  /// **'HATKAR'**
  String get hatkar;

  /// No description provided for @havechildren.
  ///
  /// In en, this message translates to:
  /// **'Have Children'**
  String get havechildren;

  /// No description provided for @healthcareprofessional.
  ///
  /// In en, this message translates to:
  /// **'HEALTH CARE PROFESSIONAL'**
  String get healthcareprofessional;

  /// No description provided for @healthinfo.
  ///
  /// In en, this message translates to:
  /// **'Health Info'**
  String get healthinfo;

  /// No description provided for @heavy.
  ///
  /// In en, this message translates to:
  /// **'HEAVY'**
  String get heavy;

  /// No description provided for @height.
  ///
  /// In en, this message translates to:
  /// **'Height'**
  String get height;

  /// No description provided for @help.
  ///
  /// In en, this message translates to:
  /// **'Help'**
  String get help;

  /// No description provided for @helprequestcallback.
  ///
  /// In en, this message translates to:
  /// **'Help / Request Callback'**
  String get helprequestcallback;

  /// No description provided for @hidedeleteaccount.
  ///
  /// In en, this message translates to:
  /// **'Hide/Delete Account'**
  String get hidedeleteaccount;

  /// No description provided for @hidemyhoroscope.
  ///
  /// In en, this message translates to:
  /// **'Hide My Horoscope'**
  String get hidemyhoroscope;

  /// No description provided for @hidemymobilenumber.
  ///
  /// In en, this message translates to:
  /// **'Hide My Mobile Number'**
  String get hidemymobilenumber;

  /// No description provided for @hidemyphoto.
  ///
  /// In en, this message translates to:
  /// **'Hide My Photo'**
  String get hidemyphoto;

  /// No description provided for @hidetheirrealidentityandhesitatetocomeonvideocallchat.
  ///
  /// In en, this message translates to:
  /// **'Hide their real identity and hesitate to come on video call / chat'**
  String get hidetheirrealidentityandhesitatetocomeonvideocallchat;

  /// No description provided for @highverifiedprofileswithhighestsuccessrateofmatchmaking.
  ///
  /// In en, this message translates to:
  /// **'High Verified Profiles with Highest Success Rate of matchmaking'**
  String get highverifiedprofileswithhighestsuccessrateofmatchmaking;

  /// No description provided for @hillreddis.
  ///
  /// In en, this message translates to:
  /// **'HILL REDDIS'**
  String get hillreddis;

  /// No description provided for @himachalipahari.
  ///
  /// In en, this message translates to:
  /// **'HIMACHALI/PAHARI'**
  String get himachalipahari;

  /// No description provided for @himachalpradesh.
  ///
  /// In en, this message translates to:
  /// **'HIMACHAL PRADESH'**
  String get himachalpradesh;

  /// No description provided for @hindi.
  ///
  /// In en, this message translates to:
  /// **'Hindi'**
  String get hindi;

  /// No description provided for @hindu.
  ///
  /// In en, this message translates to:
  /// **'Hindu'**
  String get hindu;

  /// No description provided for @hobbiesinterests.
  ///
  /// In en, this message translates to:
  /// **'Hobbies/Interests'**
  String get hobbiesinterests;

  /// No description provided for @hobbiesorinterests.
  ///
  /// In en, this message translates to:
  /// **'Hobbies/Interests'**
  String get hobbiesorinterests;

  /// No description provided for @holeya.
  ///
  /// In en, this message translates to:
  /// **'HOLEYA'**
  String get holeya;

  /// No description provided for @holeyadasari.
  ///
  /// In en, this message translates to:
  /// **'HOLEYA DASARI'**
  String get holeyadasari;

  /// No description provided for @home.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get home;

  /// No description provided for @homemaker.
  ///
  /// In en, this message translates to:
  /// **'HOME MAKER'**
  String get homemaker;

  /// No description provided for @honduras.
  ///
  /// In en, this message translates to:
  /// **'Honduras'**
  String get honduras;

  /// No description provided for @hongkongsar.
  ///
  /// In en, this message translates to:
  /// **'Hong Kong SAR'**
  String get hongkongsar;

  /// No description provided for @honoursdegree.
  ///
  /// In en, this message translates to:
  /// **'HONOURS DEGREE'**
  String get honoursdegree;

  /// No description provided for @horoscope.
  ///
  /// In en, this message translates to:
  /// **'Horoscope'**
  String get horoscope;

  /// No description provided for @horoscopeprivacy.
  ///
  /// In en, this message translates to:
  /// **'Horoscope Privacy'**
  String get horoscopeprivacy;

  /// No description provided for @horoscopeupload.
  ///
  /// In en, this message translates to:
  /// **'Horoscope Upload'**
  String get horoscopeupload;

  /// No description provided for @hospitality_dolphingroupofhotels.
  ///
  /// In en, this message translates to:
  /// **'Hospitality (Dolphin Group of hotels)'**
  String get hospitality_dolphingroupofhotels;

  /// No description provided for @hotelmanagement.
  ///
  /// In en, this message translates to:
  /// **'HOTEL MANAGEMENT'**
  String get hotelmanagement;

  /// No description provided for @hotelrestaurantprofessional.
  ///
  /// In en, this message translates to:
  /// **'HOTEL RESTAURANT PROFESSIONAL'**
  String get hotelrestaurantprofessional;

  /// No description provided for @humanresourcesprofessional.
  ///
  /// In en, this message translates to:
  /// **'HUMAN RESOURCES PROFESSIONAL'**
  String get humanresourcesprofessional;

  /// No description provided for @hungary.
  ///
  /// In en, this message translates to:
  /// **'Hungary'**
  String get hungary;

  /// No description provided for @hyderabad.
  ///
  /// In en, this message translates to:
  /// **'HYDERABAD'**
  String get hyderabad;

  /// No description provided for @iagreetopublishourstoryonthe.
  ///
  /// In en, this message translates to:
  /// **'We Agree to Publish our story on the Website/App/Social Media.'**
  String get iagreetopublishourstoryonthe;

  /// No description provided for @iagreetoreceivenotificationsviasmsandemail.
  ///
  /// In en, this message translates to:
  /// **'I Agree to receive notifications via SMS and Email'**
  String get iagreetoreceivenotificationsviasmsandemail;

  /// No description provided for @iaminterestedinyourprofileifyouareinterestedinmyprofilepleasecontactme.
  ///
  /// In en, this message translates to:
  /// **'I am interested in your profile. If you are interested in my profile, please contact me.'**
  String
      get iaminterestedinyourprofileifyouareinterestedinmyprofilepleasecontactme;

  /// No description provided for @iceland.
  ///
  /// In en, this message translates to:
  /// **'Iceland'**
  String get iceland;

  /// No description provided for @iconfirmthatalltheprovideddetailsarecorrectandiagreetothe.
  ///
  /// In en, this message translates to:
  /// **'I confirm that all the provided details are correct and I agree to the'**
  String get iconfirmthatalltheprovideddetailsarecorrectandiagreetothe;

  /// No description provided for @iconfirmthatalltheprovideddetailsarecorrectandiagreetothetermsandconditionsbycheckingprivacypolicies.
  ///
  /// In en, this message translates to:
  /// **'I confirm that all the provided details are correct and I agree to the Terms and Conditions by Checking Privacy Policies'**
  String
      get iconfirmthatalltheprovideddetailsarecorrectandiagreetothetermsandconditionsbycheckingprivacypolicies;

  /// No description provided for @id.
  ///
  /// In en, this message translates to:
  /// **'ID'**
  String get id;

  /// No description provided for @ididntreceivecode.
  ///
  /// In en, this message translates to:
  /// **'I didn\'t receive code'**
  String get ididntreceivecode;

  /// No description provided for @idproof.
  ///
  /// In en, this message translates to:
  /// **'ID Proof'**
  String get idproof;

  /// No description provided for @idproofdontsnote.
  ///
  /// In en, this message translates to:
  /// **'1. Don’t upload edited images \n 2. Don’t upload cropped/blur/Dark images'**
  String get idproofdontsnote;

  /// No description provided for @idproofdosanddontsnote.
  ///
  /// In en, this message translates to:
  /// **'Profiles without Id proof don not get much responses. Make sure to upload your Id proof both front and backside with good quality and you will be given a Trust Badge'**
  String get idproofdosanddontsnote;

  /// No description provided for @idproofdosnote.
  ///
  /// In en, this message translates to:
  /// **'1. Make sure you upload the entire document. \n 2. upload with higher resolution.'**
  String get idproofdosnote;

  /// No description provided for @idproofnumber.
  ///
  /// In en, this message translates to:
  /// **'Id Proof Number'**
  String get idproofnumber;

  /// No description provided for @idprooftype.
  ///
  /// In en, this message translates to:
  /// **'ID Proof type'**
  String get idprooftype;

  /// No description provided for @idprooftype1.
  ///
  /// In en, this message translates to:
  /// **'ID proof type-1'**
  String get idprooftype1;

  /// No description provided for @idprooftype2.
  ///
  /// In en, this message translates to:
  /// **'ID proof type-2'**
  String get idprooftype2;

  /// No description provided for @idproofuploadedsucessfullyandourteamwillevaluateyourdocuments.
  ///
  /// In en, this message translates to:
  /// **'ID Proof Uploaded Sucessfully and Our Team will Evaluate your Documents'**
  String get idproofuploadedsucessfullyandourteamwillevaluateyourdocuments;

  /// No description provided for @ifanyonefoundbehavingsuspicioustip.
  ///
  /// In en, this message translates to:
  /// **'If anyone is found behaving suspicious/Fraud, Please report to nearest police station and also send a mail to'**
  String get ifanyonefoundbehavingsuspicioustip;

  /// No description provided for @ifanypersonasksyouforyouraccounttip.
  ///
  /// In en, this message translates to:
  /// **'If any person asks you for your account details or requests you to transfer some amount in their accounts, DO NOT provide any information or entertain any such request'**
  String get ifanypersonasksyouforyouraccounttip;

  /// No description provided for @ignore.
  ///
  /// In en, this message translates to:
  /// **'Ignore'**
  String get ignore;

  /// No description provided for @ignoreprofile.
  ///
  /// In en, this message translates to:
  /// **'Ignore Profile'**
  String get ignoreprofile;

  /// No description provided for @ihavegonethroughyourdetailsandfeelwehavelotincommonwouldsureliketoknowyouropiniononthis.
  ///
  /// In en, this message translates to:
  /// **'I have gone through your details and feel we have lot in common. Would sure like to know your opinion on this?'**
  String
      get ihavegonethroughyourdetailsandfeelwehavelotincommonwouldsureliketoknowyouropiniononthis;

  /// No description provided for @instr.
  ///
  /// In en, this message translates to:
  /// **'In'**
  String get instr;

  /// No description provided for @inbox.
  ///
  /// In en, this message translates to:
  /// **'Inbox'**
  String get inbox;

  /// No description provided for @inboxnotifications.
  ///
  /// In en, this message translates to:
  /// **'Inbox notifications'**
  String get inboxnotifications;

  /// No description provided for @inchesstr.
  ///
  /// In en, this message translates to:
  /// **'In'**
  String get inchesstr;

  /// No description provided for @income.
  ///
  /// In en, this message translates to:
  /// **'Income'**
  String get income;

  /// No description provided for @india.
  ///
  /// In en, this message translates to:
  /// **'India'**
  String get india;

  /// No description provided for @indonesia.
  ///
  /// In en, this message translates to:
  /// **'Indonesia'**
  String get indonesia;

  /// No description provided for @inr.
  ///
  /// In en, this message translates to:
  /// **'INR'**
  String get inr;

  /// No description provided for @intercaste.
  ///
  /// In en, this message translates to:
  /// **'Intercaste'**
  String get intercaste;

  /// No description provided for @interestonpets.
  ///
  /// In en, this message translates to:
  /// **'Interest On Pets'**
  String get interestonpets;

  /// No description provided for @interiordesigner.
  ///
  /// In en, this message translates to:
  /// **'INTERIOR DESIGNER'**
  String get interiordesigner;

  /// No description provided for @intermediate2.
  ///
  /// In en, this message translates to:
  /// **'INTERMEDIATE / +2'**
  String get intermediate2;

  /// No description provided for @inthismodernerafruadtip.
  ///
  /// In en, this message translates to:
  /// **'In this modern era, internet has made a lot of things easy, where there is no shortage of tricksters and fraudsters. To help you avoid the frauds, here are some of the tips that you can use to save yourself from frauds / fraudsters.'**
  String get inthismodernerafruadtip;

  /// No description provided for @invaliddetails.
  ///
  /// In en, this message translates to:
  /// **'Invalid Details'**
  String get invaliddetails;

  /// No description provided for @invalidlogincredentials.
  ///
  /// In en, this message translates to:
  /// **'Invalid login credentials'**
  String get invalidlogincredentials;

  /// No description provided for @invalidotp.
  ///
  /// In en, this message translates to:
  /// **'Invalid OTP'**
  String get invalidotp;

  /// No description provided for @investmentprofessional.
  ///
  /// In en, this message translates to:
  /// **'INVESTMENT PROFESSIONAL'**
  String get investmentprofessional;

  /// No description provided for @iran.
  ///
  /// In en, this message translates to:
  /// **'Iran'**
  String get iran;

  /// No description provided for @iraq.
  ///
  /// In en, this message translates to:
  /// **'Iraq'**
  String get iraq;

  /// No description provided for @ireland.
  ///
  /// In en, this message translates to:
  /// **'Ireland'**
  String get ireland;

  /// No description provided for @israel.
  ///
  /// In en, this message translates to:
  /// **'Israel'**
  String get israel;

  /// No description provided for @issue.
  ///
  /// In en, this message translates to:
  /// **'Issue'**
  String get issue;

  /// No description provided for @issues.
  ///
  /// In en, this message translates to:
  /// **'Issues'**
  String get issues;

  /// No description provided for @italian.
  ///
  /// In en, this message translates to:
  /// **'ITALIAN'**
  String get italian;

  /// No description provided for @italy.
  ///
  /// In en, this message translates to:
  /// **'Italy'**
  String get italy;

  /// No description provided for @itsalwaysbetternottosharepersonalorintimatefamilydetailstip.
  ///
  /// In en, this message translates to:
  /// **'It’s always better not to share any personal or intimate family details in the early stages. Keep it basic and casual. You might start to feel a ‘connection’ with the person but refrain from sharing anything personal until you are completely sure and are satisfied with your background check.'**
  String get itsalwaysbetternottosharepersonalorintimatefamilydetailstip;

  /// No description provided for @itsalwaysbettertokeepyourfamilyinvolvedtip.
  ///
  /// In en, this message translates to:
  /// **'It’s always better to keep your family involved and informed about any profile you like or the person you are talking to. A lot of times we might miss a red flag that can be caught by their experienced eyes'**
  String get itsalwaysbettertokeepyourfamilyinvolvedtip;

  /// No description provided for @itsoftware.
  ///
  /// In en, this message translates to:
  /// **'IT & Software'**
  String get itsoftware;

  /// No description provided for @itsoftwareengineer.
  ///
  /// In en, this message translates to:
  /// **'IT, Software & Engineer'**
  String get itsoftwareengineer;

  /// No description provided for @ittelecomprofessional.
  ///
  /// In en, this message translates to:
  /// **'IT / TELECOM PROFESSIONAL'**
  String get ittelecomprofessional;

  /// No description provided for @jacobite.
  ///
  /// In en, this message translates to:
  /// **'JACOBITE'**
  String get jacobite;

  /// No description provided for @jaggali.
  ///
  /// In en, this message translates to:
  /// **'JAGGALI'**
  String get jaggali;

  /// No description provided for @jagtial.
  ///
  /// In en, this message translates to:
  /// **'JAGTIAL'**
  String get jagtial;

  /// No description provided for @jaiswal.
  ///
  /// In en, this message translates to:
  /// **'Jaiswal'**
  String get jaiswal;

  /// No description provided for @jakkala.
  ///
  /// In en, this message translates to:
  /// **'JAKKALA'**
  String get jakkala;

  /// No description provided for @jakkula.
  ///
  /// In en, this message translates to:
  /// **'Jakkula'**
  String get jakkula;

  /// No description provided for @jalari.
  ///
  /// In en, this message translates to:
  /// **'Jalari'**
  String get jalari;

  /// No description provided for @jamaica.
  ///
  /// In en, this message translates to:
  /// **'Jamaica'**
  String get jamaica;

  /// No description provided for @jambuvulu.
  ///
  /// In en, this message translates to:
  /// **'JAMBUVULU'**
  String get jambuvulu;

  /// No description provided for @jammukashmir.
  ///
  /// In en, this message translates to:
  /// **'JAMMU & KASHMIR'**
  String get jammukashmir;

  /// No description provided for @jandra.
  ///
  /// In en, this message translates to:
  /// **'JANDRA'**
  String get jandra;

  /// No description provided for @jangam.
  ///
  /// In en, this message translates to:
  /// **'JANGAM'**
  String get jangam;

  /// No description provided for @jangaon.
  ///
  /// In en, this message translates to:
  /// **'JANGAON'**
  String get jangaon;

  /// No description provided for @japan.
  ///
  /// In en, this message translates to:
  /// **'Japan'**
  String get japan;

  /// No description provided for @japanese.
  ///
  /// In en, this message translates to:
  /// **'JAPANESE'**
  String get japanese;

  /// No description provided for @jat.
  ///
  /// In en, this message translates to:
  /// **'Jat'**
  String get jat;

  /// No description provided for @jatapus.
  ///
  /// In en, this message translates to:
  /// **'JATAPUS'**
  String get jatapus;

  /// No description provided for @jayashankarbhoopalpally.
  ///
  /// In en, this message translates to:
  /// **'JAYASHANKAR BHOOPALPALLY'**
  String get jayashankarbhoopalpally;

  /// No description provided for @jehovahswitnesses.
  ///
  /// In en, this message translates to:
  /// **'JEHOVAH\'S WITNESSES'**
  String get jehovahswitnesses;

  /// No description provided for @jewish.
  ///
  /// In en, this message translates to:
  /// **'JEWISH'**
  String get jewish;

  /// No description provided for @jharkand.
  ///
  /// In en, this message translates to:
  /// **'JHARKAND'**
  String get jharkand;

  /// No description provided for @jingara.
  ///
  /// In en, this message translates to:
  /// **'Jingara'**
  String get jingara;

  /// No description provided for @job.
  ///
  /// In en, this message translates to:
  /// **'Job'**
  String get job;

  /// No description provided for @jogi.
  ///
  /// In en, this message translates to:
  /// **'JOGI'**
  String get jogi;

  /// No description provided for @jogulambagadwal.
  ///
  /// In en, this message translates to:
  /// **'JOGULAMBA-GADWAL'**
  String get jogulambagadwal;

  /// No description provided for @jointfamily.
  ///
  /// In en, this message translates to:
  /// **'Joint Family'**
  String get jointfamily;

  /// No description provided for @jointhefamilyandbeginyourjourneyateenadupellipandiri.
  ///
  /// In en, this message translates to:
  /// **'Join the family and Begin your journey at Eenadu Pellipandiri'**
  String get jointhefamilyandbeginyourjourneyateenadupellipandiri;

  /// No description provided for @jointhefamilytobeasuccessfulstoryateenadupellipandiri.
  ///
  /// In en, this message translates to:
  /// **'Join the family to be a successful story at Eenadu Pellipandiri'**
  String get jointhefamilytobeasuccessfulstoryateenadupellipandiri;

  /// No description provided for @jordan.
  ///
  /// In en, this message translates to:
  /// **'Jordan'**
  String get jordan;

  /// No description provided for @joshinadiwalas.
  ///
  /// In en, this message translates to:
  /// **'Joshinadiwalas'**
  String get joshinadiwalas;

  /// No description provided for @joshinandiwala.
  ///
  /// In en, this message translates to:
  /// **'JOSHINANDIWALA'**
  String get joshinandiwala;

  /// No description provided for @journalist.
  ///
  /// In en, this message translates to:
  /// **'JOURNALIST'**
  String get journalist;

  /// No description provided for @jyestakettai.
  ///
  /// In en, this message translates to:
  /// **'Jyesta/Kettai'**
  String get jyestakettai;

  /// No description provided for @kachi.
  ///
  /// In en, this message translates to:
  /// **'KACHI'**
  String get kachi;

  /// No description provided for @kadavapatel.
  ///
  /// In en, this message translates to:
  /// **'KadavaPatel'**
  String get kadavapatel;

  /// No description provided for @kaibarta.
  ///
  /// In en, this message translates to:
  /// **'Kaibarta'**
  String get kaibarta;

  /// No description provided for @kaikadi.
  ///
  /// In en, this message translates to:
  /// **'KAIKADI'**
  String get kaikadi;

  /// No description provided for @kaikala.
  ///
  /// In en, this message translates to:
  /// **'Kaikala'**
  String get kaikala;

  /// No description provided for @kaikolankaikala_sengundamsengunther.
  ///
  /// In en, this message translates to:
  /// **'KAIKOLAN / KAIKALA (SENGUNDAM / SENGUNTHER)'**
  String get kaikolankaikala_sengundamsengunther;

  /// No description provided for @kakinada.
  ///
  /// In en, this message translates to:
  /// **'KAKINADA'**
  String get kakinada;

  /// No description provided for @kalalee.
  ///
  /// In en, this message translates to:
  /// **'KALALEE'**
  String get kalalee;

  /// No description provided for @kalavanthula.
  ///
  /// In en, this message translates to:
  /// **'Kalavanthula'**
  String get kalavanthula;

  /// No description provided for @kalinga.
  ///
  /// In en, this message translates to:
  /// **'KALINGA'**
  String get kalinga;

  /// No description provided for @kalingakomatikalingavysya.
  ///
  /// In en, this message translates to:
  /// **'KALINGA KOMATI / KALINGA VYSYA'**
  String get kalingakomatikalingavysya;

  /// No description provided for @kalwar.
  ///
  /// In en, this message translates to:
  /// **'Kalwar'**
  String get kalwar;

  /// No description provided for @kalyanathilakam.
  ///
  /// In en, this message translates to:
  /// **'Kalyana Thilakam'**
  String get kalyanathilakam;

  /// No description provided for @kalyanathilakamnew.
  ///
  /// In en, this message translates to:
  /// **'Kalyana\nThilakam'**
  String get kalyanathilakamnew;

  /// No description provided for @kalyanatilakam.
  ///
  /// In en, this message translates to:
  /// **'Kalyana Tilakam'**
  String get kalyanatilakam;

  /// No description provided for @kamareddy.
  ///
  /// In en, this message translates to:
  /// **'KAMAREDDY'**
  String get kamareddy;

  /// No description provided for @kamma.
  ///
  /// In en, this message translates to:
  /// **'KAMMA'**
  String get kamma;

  /// No description provided for @kammari.
  ///
  /// In en, this message translates to:
  /// **'KAMMARI'**
  String get kammari;

  /// No description provided for @kamsali.
  ///
  /// In en, this message translates to:
  /// **'Kamsali'**
  String get kamsali;

  /// No description provided for @kanchari.
  ///
  /// In en, this message translates to:
  /// **'Kanchari'**
  String get kanchari;

  /// No description provided for @kandra.
  ///
  /// In en, this message translates to:
  /// **'KANDRA'**
  String get kandra;

  /// No description provided for @kanjarabhatta.
  ///
  /// In en, this message translates to:
  /// **'KANJARA-BHATTA'**
  String get kanjarabhatta;

  /// No description provided for @kannada.
  ///
  /// In en, this message translates to:
  /// **'KANNADA'**
  String get kannada;

  /// No description provided for @kapu.
  ///
  /// In en, this message translates to:
  /// **'Kapu'**
  String get kapu;

  /// No description provided for @kapunaidutelaga.
  ///
  /// In en, this message translates to:
  /// **'KAPU / NAIDU / TELAGA'**
  String get kapunaidutelaga;

  /// No description provided for @karana.
  ///
  /// In en, this message translates to:
  /// **'Karana'**
  String get karana;

  /// No description provided for @karikalabhakthula.
  ///
  /// In en, this message translates to:
  /// **'KARIKALABHAKTHULA'**
  String get karikalabhakthula;

  /// No description provided for @karimnagar.
  ///
  /// In en, this message translates to:
  /// **'KARIMNAGAR'**
  String get karimnagar;

  /// No description provided for @karnabhakthulu.
  ///
  /// In en, this message translates to:
  /// **'KARNABHAKTHULU'**
  String get karnabhakthulu;

  /// No description provided for @karnataka.
  ///
  /// In en, this message translates to:
  /// **'KARNATAKA'**
  String get karnataka;

  /// No description provided for @karuneegar.
  ///
  /// In en, this message translates to:
  /// **'Karuneegar'**
  String get karuneegar;

  /// No description provided for @kashmiri.
  ///
  /// In en, this message translates to:
  /// **'KASHMIRI'**
  String get kashmiri;

  /// No description provided for @kasikapadi.
  ///
  /// In en, this message translates to:
  /// **'Kasi Kapadi'**
  String get kasikapadi;

  /// No description provided for @kasikapadikasikapudi.
  ///
  /// In en, this message translates to:
  /// **'KASIKAPADI / KASIKAPUDI'**
  String get kasikapadikasikapudi;

  /// No description provided for @katika.
  ///
  /// In en, this message translates to:
  /// **'Katika'**
  String get katika;

  /// No description provided for @katipapala.
  ///
  /// In en, this message translates to:
  /// **'KATIPAPALA'**
  String get katipapala;

  /// No description provided for @kattunayakan.
  ///
  /// In en, this message translates to:
  /// **'KATTUNAYAKAN'**
  String get kattunayakan;

  /// No description provided for @kavalipalaekari.
  ///
  /// In en, this message translates to:
  /// **'KAVALI PALA-EKARI'**
  String get kavalipalaekari;

  /// No description provided for @kayastha.
  ///
  /// In en, this message translates to:
  /// **'Kayastha'**
  String get kayastha;

  /// No description provided for @kazakhstan.
  ///
  /// In en, this message translates to:
  /// **'Kazakhstan'**
  String get kazakhstan;

  /// No description provided for @keepyourfamilywellinformed.
  ///
  /// In en, this message translates to:
  /// **'Keep Your Family Well-Informed'**
  String get keepyourfamilywellinformed;

  /// No description provided for @kenya.
  ///
  /// In en, this message translates to:
  /// **'Kenya'**
  String get kenya;

  /// No description provided for @kepmarereddika.
  ///
  /// In en, this message translates to:
  /// **'KEPMARE / REDDIKA'**
  String get kepmarereddika;

  /// No description provided for @kerala.
  ///
  /// In en, this message translates to:
  /// **'KERALA'**
  String get kerala;

  /// No description provided for @keutakevutokeviti.
  ///
  /// In en, this message translates to:
  /// **'KEUTA / KEVUTO / KEVITI'**
  String get keutakevutokeviti;

  /// No description provided for @khammam.
  ///
  /// In en, this message translates to:
  /// **'KHAMMAM'**
  String get khammam;

  /// No description provided for @khandayat.
  ///
  /// In en, this message translates to:
  /// **'Khandayat'**
  String get khandayat;

  /// No description provided for @khandelwal.
  ///
  /// In en, this message translates to:
  /// **'Khandelwal'**
  String get khandelwal;

  /// No description provided for @khasi.
  ///
  /// In en, this message translates to:
  /// **'Khasi'**
  String get khasi;

  /// No description provided for @khatri.
  ///
  /// In en, this message translates to:
  /// **'Khatri'**
  String get khatri;

  /// No description provided for @khoja.
  ///
  /// In en, this message translates to:
  /// **'KHOJA'**
  String get khoja;

  /// No description provided for @kinthalakalinga.
  ///
  /// In en, this message translates to:
  /// **'Kinthala Kalinga'**
  String get kinthalakalinga;

  /// No description provided for @kiribati.
  ///
  /// In en, this message translates to:
  /// **'Kiribati'**
  String get kiribati;

  /// No description provided for @knanaya.
  ///
  /// In en, this message translates to:
  /// **'Knanaya'**
  String get knanaya;

  /// No description provided for @knanayacatholic.
  ///
  /// In en, this message translates to:
  /// **'KnanayaCatholic'**
  String get knanayacatholic;

  /// No description provided for @kochi.
  ///
  /// In en, this message translates to:
  /// **'Kochi'**
  String get kochi;

  /// No description provided for @kolamkolawar.
  ///
  /// In en, this message translates to:
  /// **'KOLAM / KOLAWAR'**
  String get kolamkolawar;

  /// No description provided for @koli.
  ///
  /// In en, this message translates to:
  /// **'Koli'**
  String get koli;

  /// No description provided for @kolupulvandlupambadapambandapambala.
  ///
  /// In en, this message translates to:
  /// **'KOLUPULVANDLU / PAMBADA / PAMBANDA / PAMBALA'**
  String get kolupulvandlupambadapambandapambala;

  /// No description provided for @komarambheemasifabad.
  ///
  /// In en, this message translates to:
  /// **'KOMARAM BHEEM ASIFABAD'**
  String get komarambheemasifabad;

  /// No description provided for @konaseema.
  ///
  /// In en, this message translates to:
  /// **'KONA SEEMA'**
  String get konaseema;

  /// No description provided for @kondadhoraskubi.
  ///
  /// In en, this message translates to:
  /// **'KONDA DHORAS / KUBI'**
  String get kondadhoraskubi;

  /// No description provided for @kondakapus.
  ///
  /// In en, this message translates to:
  /// **'KONDA KAPUS'**
  String get kondakapus;

  /// No description provided for @kondareddis.
  ///
  /// In en, this message translates to:
  /// **'KONDAREDDIS'**
  String get kondareddis;

  /// No description provided for @kondhsdesayadongriakuttiyatikiriaye.
  ///
  /// In en, this message translates to:
  /// **'KONDHS - DESAYA / DONGRIA / KUTTIYA / TIKIRIA / YE'**
  String get kondhsdesayadongriakuttiyatikiriaye;

  /// No description provided for @konkani.
  ///
  /// In en, this message translates to:
  /// **'Konkani'**
  String get konkani;

  /// No description provided for @koppulavelama.
  ///
  /// In en, this message translates to:
  /// **'KOPPULAVELAMA'**
  String get koppulavelama;

  /// No description provided for @koracha.
  ///
  /// In en, this message translates to:
  /// **'Koracha'**
  String get koracha;

  /// No description provided for @korcha.
  ///
  /// In en, this message translates to:
  /// **'KORCHA'**
  String get korcha;

  /// No description provided for @korea.
  ///
  /// In en, this message translates to:
  /// **'Korea'**
  String get korea;

  /// No description provided for @korean.
  ///
  /// In en, this message translates to:
  /// **'KOREAN'**
  String get korean;

  /// No description provided for @kori.
  ///
  /// In en, this message translates to:
  /// **'Kori'**
  String get kori;

  /// No description provided for @koshti.
  ///
  /// In en, this message translates to:
  /// **'KOSHTI'**
  String get koshti;

  /// No description provided for @kotiabenthooriyabartikaduliaholvas.
  ///
  /// In en, this message translates to:
  /// **'KOTIA / BENTHO ORIYA / BARTIKA / DULIA / HOLVA / S'**
  String get kotiabenthooriyabartikaduliaholvas;

  /// No description provided for @koya.
  ///
  /// In en, this message translates to:
  /// **'KOYA'**
  String get koya;

  /// No description provided for @krishna.
  ///
  /// In en, this message translates to:
  /// **'KRISHNA'**
  String get krishna;

  /// No description provided for @krishnabalija.
  ///
  /// In en, this message translates to:
  /// **'Krishnabalija'**
  String get krishnabalija;

  /// No description provided for @krishnabalijadasaribukka.
  ///
  /// In en, this message translates to:
  /// **'KRISHNABALIJA / DASARI / BUKKA'**
  String get krishnabalijadasaribukka;

  /// No description provided for @krithikakarthika.
  ///
  /// In en, this message translates to:
  /// **'Krithika/Karthika'**
  String get krithikakarthika;

  /// No description provided for @kshatriya.
  ///
  /// In en, this message translates to:
  /// **'KSHATRIYA'**
  String get kshatriya;

  /// No description provided for @kuki.
  ///
  /// In en, this message translates to:
  /// **'Kuki'**
  String get kuki;

  /// No description provided for @kulalar.
  ///
  /// In en, this message translates to:
  /// **'Kulalar'**
  String get kulalar;

  /// No description provided for @kulia.
  ///
  /// In en, this message translates to:
  /// **'KULIA'**
  String get kulia;

  /// No description provided for @kumbhar.
  ///
  /// In en, this message translates to:
  /// **'Kumbhar'**
  String get kumbhar;

  /// No description provided for @kumhar.
  ///
  /// In en, this message translates to:
  /// **'Kumhar'**
  String get kumhar;

  /// No description provided for @kummarasalivahanakummarasalivahana.
  ///
  /// In en, this message translates to:
  /// **'KUMMARA / SALIVAHANA KUMMARA / SALIVAHANA'**
  String get kummarasalivahanakummarasalivahana;

  /// No description provided for @kummari.
  ///
  /// In en, this message translates to:
  /// **'KUMMARI'**
  String get kummari;

  /// No description provided for @kunapuli.
  ///
  /// In en, this message translates to:
  /// **'KUNAPULI'**
  String get kunapuli;

  /// No description provided for @kunbi.
  ///
  /// In en, this message translates to:
  /// **'Kunbi'**
  String get kunbi;

  /// No description provided for @kunchitivakkaligavakkaligarakunchitiga.
  ///
  /// In en, this message translates to:
  /// **'KUNCHITI VAKKALIGA / VAKKALIGARA / KUNCHITIGA'**
  String get kunchitivakkaligavakkaligarakunchitiga;

  /// No description provided for @kurakula.
  ///
  /// In en, this message translates to:
  /// **'KURAKULA'**
  String get kurakula;

  /// No description provided for @kurmikshatriya.
  ///
  /// In en, this message translates to:
  /// **'KurmiKshatriya'**
  String get kurmikshatriya;

  /// No description provided for @kurnool.
  ///
  /// In en, this message translates to:
  /// **'KURNOOL'**
  String get kurnool;

  /// No description provided for @kurubakurumakuruva.
  ///
  /// In en, this message translates to:
  /// **'KURUBA / KURUMA / KURUVA'**
  String get kurubakurumakuruva;

  /// No description provided for @kuruhinashetty.
  ///
  /// In en, this message translates to:
  /// **'KuruhinaShetty'**
  String get kuruhinashetty;

  /// No description provided for @kuruma.
  ///
  /// In en, this message translates to:
  /// **'Kuruma'**
  String get kuruma;

  /// No description provided for @kurumbar.
  ///
  /// In en, this message translates to:
  /// **'Kurumbar'**
  String get kurumbar;

  /// No description provided for @kuruva.
  ///
  /// In en, this message translates to:
  /// **'Kuruva'**
  String get kuruva;

  /// No description provided for @kuwait.
  ///
  /// In en, this message translates to:
  /// **'Kuwait'**
  String get kuwait;

  /// No description provided for @kyrgyzstan.
  ///
  /// In en, this message translates to:
  /// **'Kyrgyzstan'**
  String get kyrgyzstan;

  /// No description provided for @labbilabbailabbonlabba.
  ///
  /// In en, this message translates to:
  /// **'LABBI / LABBAI / LABBON / LABBA'**
  String get labbilabbailabbonlabba;

  /// No description provided for @laddaf.
  ///
  /// In en, this message translates to:
  /// **'LADDAF'**
  String get laddaf;

  /// No description provided for @lakh.
  ///
  /// In en, this message translates to:
  /// **'Lakh'**
  String get lakh;

  /// No description provided for @lakhs.
  ///
  /// In en, this message translates to:
  /// **'Lakhs'**
  String get lakhs;

  /// No description provided for @lakkamarikapu.
  ///
  /// In en, this message translates to:
  /// **'LAKKAMARIKAPU'**
  String get lakkamarikapu;

  /// No description provided for @lakshadeep.
  ///
  /// In en, this message translates to:
  /// **'LAKSHADEEP'**
  String get lakshadeep;

  /// No description provided for @lambadi.
  ///
  /// In en, this message translates to:
  /// **'LAMBADI'**
  String get lambadi;

  /// No description provided for @languagesknown.
  ///
  /// In en, this message translates to:
  /// **'Languages Known'**
  String get languagesknown;

  /// No description provided for @language.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get language;

  /// No description provided for @laos.
  ///
  /// In en, this message translates to:
  /// **'Laos'**
  String get laos;

  /// No description provided for @latincatholic.
  ///
  /// In en, this message translates to:
  /// **'LATIN CATHOLIC'**
  String get latincatholic;

  /// No description provided for @latterdaysaints.
  ///
  /// In en, this message translates to:
  /// **'LATTER DAY SAINTS'**
  String get latterdaysaints;

  /// No description provided for @latvia.
  ///
  /// In en, this message translates to:
  /// **'Latvia'**
  String get latvia;

  /// No description provided for @lawyer.
  ///
  /// In en, this message translates to:
  /// **'LAWYER'**
  String get lawyer;

  /// No description provided for @leavemessage.
  ///
  /// In en, this message translates to:
  /// **'Leave Message'**
  String get leavemessage;

  /// No description provided for @leavemessagecustomersupport.
  ///
  /// In en, this message translates to:
  /// **'Leave Message / Customer Support'**
  String get leavemessagecustomersupport;

  /// No description provided for @lebbai.
  ///
  /// In en, this message translates to:
  /// **'Lebbai'**
  String get lebbai;

  /// No description provided for @lecturer.
  ///
  /// In en, this message translates to:
  /// **'LECTURER'**
  String get lecturer;

  /// No description provided for @legalprofessional.
  ///
  /// In en, this message translates to:
  /// **'LEGAL PROFESSIONAL'**
  String get legalprofessional;

  /// No description provided for @leo.
  ///
  /// In en, this message translates to:
  /// **'Leo'**
  String get leo;

  /// No description provided for @lesotho.
  ///
  /// In en, this message translates to:
  /// **'Lesotho'**
  String get lesotho;

  /// No description provided for @lessthanhighschool.
  ///
  /// In en, this message translates to:
  /// **'LESS THAN HIGH SCHOOL'**
  String get lessthanhighschool;

  /// No description provided for @levapatil.
  ///
  /// In en, this message translates to:
  /// **'Levapatil'**
  String get levapatil;

  /// No description provided for @liberia.
  ///
  /// In en, this message translates to:
  /// **'Liberia'**
  String get liberia;

  /// No description provided for @libra.
  ///
  /// In en, this message translates to:
  /// **'Libra'**
  String get libra;

  /// No description provided for @libya.
  ///
  /// In en, this message translates to:
  /// **'Libya'**
  String get libya;

  /// No description provided for @liechtenstein.
  ///
  /// In en, this message translates to:
  /// **'Liechtenstein'**
  String get liechtenstein;

  /// No description provided for @lifestyle.
  ///
  /// In en, this message translates to:
  /// **'Life - Style'**
  String get lifestyle;

  /// No description provided for @lifestyleinterests.
  ///
  /// In en, this message translates to:
  /// **'Life Style & Interests'**
  String get lifestyleinterests;

  /// No description provided for @lifestyleinterestscontactinfo.
  ///
  /// In en, this message translates to:
  /// **'Life style Interests & Contact Info'**
  String get lifestyleinterestscontactinfo;

  /// No description provided for @lingayatveerashaivalingayatlingabalija.
  ///
  /// In en, this message translates to:
  /// **'LINGAYAT / VEERASHAIVA LINGAYAT / LINGABALIJA'**
  String get lingayatveerashaivalingayatlingabalija;

  /// No description provided for @linkedin.
  ///
  /// In en, this message translates to:
  /// **'Linkedin'**
  String get linkedin;

  /// No description provided for @lithuania.
  ///
  /// In en, this message translates to:
  /// **'Lithuania'**
  String get lithuania;

  /// No description provided for @livingin.
  ///
  /// In en, this message translates to:
  /// **'Living in'**
  String get livingin;

  /// No description provided for @location.
  ///
  /// In en, this message translates to:
  /// **'Location'**
  String get location;

  /// No description provided for @locationinformation.
  ///
  /// In en, this message translates to:
  /// **'Location Information'**
  String get locationinformation;

  /// No description provided for @lodh.
  ///
  /// In en, this message translates to:
  /// **'LODH'**
  String get lodh;

  /// No description provided for @lodha.
  ///
  /// In en, this message translates to:
  /// **'LODHA'**
  String get lodha;

  /// No description provided for @lodhi.
  ///
  /// In en, this message translates to:
  /// **'LODHI'**
  String get lodhi;

  /// No description provided for @login.
  ///
  /// In en, this message translates to:
  /// **'LOGIN'**
  String get login;

  /// No description provided for @loginwithotp.
  ///
  /// In en, this message translates to:
  /// **'Login With OTP'**
  String get loginwithotp;

  /// No description provided for @logout.
  ///
  /// In en, this message translates to:
  /// **'Logout'**
  String get logout;

  /// No description provided for @lohana.
  ///
  /// In en, this message translates to:
  /// **'Lohana'**
  String get lohana;

  /// No description provided for @lookingfor.
  ///
  /// In en, this message translates to:
  /// **'Looking For'**
  String get lookingfor;

  /// No description provided for @lubana.
  ///
  /// In en, this message translates to:
  /// **'Lubana'**
  String get lubana;

  /// No description provided for @lutheran.
  ///
  /// In en, this message translates to:
  /// **'LUTHERAN'**
  String get lutheran;

  /// No description provided for @luxembourg.
  ///
  /// In en, this message translates to:
  /// **'Luxembourg'**
  String get luxembourg;

  /// No description provided for @macaosar.
  ///
  /// In en, this message translates to:
  /// **'Macao SAR'**
  String get macaosar;

  /// No description provided for @macedonia.
  ///
  /// In en, this message translates to:
  /// **'Macedonia'**
  String get macedonia;

  /// No description provided for @madagascar.
  ///
  /// In en, this message translates to:
  /// **'Madagascar'**
  String get madagascar;

  /// No description provided for @madasikuruvamadarikuruva.
  ///
  /// In en, this message translates to:
  /// **'MADASI KURUVA / MADARI KURUVA'**
  String get madasikuruvamadarikuruva;

  /// No description provided for @madhyapradesh.
  ///
  /// In en, this message translates to:
  /// **'MADHYA PRADESH'**
  String get madhyapradesh;

  /// No description provided for @madiga.
  ///
  /// In en, this message translates to:
  /// **'MADIGA'**
  String get madiga;

  /// No description provided for @madigadasumashteen.
  ///
  /// In en, this message translates to:
  /// **'MADIGA DASU / MASHTEEN'**
  String get madigadasumashteen;

  /// No description provided for @mahabubabad.
  ///
  /// In en, this message translates to:
  /// **'MAHABUBABAD'**
  String get mahabubabad;

  /// No description provided for @mahabubnagar.
  ///
  /// In en, this message translates to:
  /// **'MAHABUBNAGAR'**
  String get mahabubnagar;

  /// No description provided for @mahajan.
  ///
  /// In en, this message translates to:
  /// **'Mahajan'**
  String get mahajan;

  /// No description provided for @mahar.
  ///
  /// In en, this message translates to:
  /// **'Mahar'**
  String get mahar;

  /// No description provided for @maharashtra.
  ///
  /// In en, this message translates to:
  /// **'MAHARASHTRA'**
  String get maharashtra;

  /// No description provided for @mahendra.
  ///
  /// In en, this message translates to:
  /// **'Mahendra'**
  String get mahendra;

  /// No description provided for @maheshwari.
  ///
  /// In en, this message translates to:
  /// **'Maheshwari'**
  String get maheshwari;

  /// No description provided for @mahishya.
  ///
  /// In en, this message translates to:
  /// **'Mahishya'**
  String get mahishya;

  /// No description provided for @mailid.
  ///
  /// In en, this message translates to:
  /// **'Mail ID'**
  String get mailid;

  /// No description provided for @makesuretouploadyourbestpicturesastheyleaveahugeimpacttocontactyouimmediately.
  ///
  /// In en, this message translates to:
  /// **'Make sure to upload your best pictures as they leave a huge impact to contact you Immediately.'**
  String
      get makesuretouploadyourbestpicturesastheyleaveahugeimpacttocontactyouimmediately;

  /// No description provided for @makesuretouploadyouridproofbothfrontandbacksidewithgoodqualityandyouwillbegivenatrustbadge.
  ///
  /// In en, this message translates to:
  /// **'Make sure to upload your Id proof both front and backside with good quality and you will be given a Trust Badge'**
  String
      get makesuretouploadyouridproofbothfrontandbacksidewithgoodqualityandyouwillbegivenatrustbadge;

  /// No description provided for @makesureyouuploadtheentiredocument.
  ///
  /// In en, this message translates to:
  /// **'Make sure you upload the entire document.'**
  String get makesureyouuploadtheentiredocument;

  /// No description provided for @makeuphairstylist.
  ///
  /// In en, this message translates to:
  /// **'MAKEUP/HAIR STYLIST'**
  String get makeuphairstylist;

  /// No description provided for @makhamagam.
  ///
  /// In en, this message translates to:
  /// **'MAKHA/MAGAM(ముఖ)'**
  String get makhamagam;

  /// No description provided for @makhamagammoolammoola.
  ///
  /// In en, this message translates to:
  /// **'Makha/MagamMoolam/Moola'**
  String get makhamagammoolammoola;

  /// No description provided for @mala.
  ///
  /// In en, this message translates to:
  /// **'MALA'**
  String get mala;

  /// No description provided for @maladasari.
  ///
  /// In en, this message translates to:
  /// **'MALA DASARI'**
  String get maladasari;

  /// No description provided for @maladasu.
  ///
  /// In en, this message translates to:
  /// **'MALA DASU'**
  String get maladasu;

  /// No description provided for @malahannai.
  ///
  /// In en, this message translates to:
  /// **'MALA HANNAI'**
  String get malahannai;

  /// No description provided for @malajangam.
  ///
  /// In en, this message translates to:
  /// **'MALA JANGAM'**
  String get malajangam;

  /// No description provided for @malamasti.
  ///
  /// In en, this message translates to:
  /// **'MALA MASTI'**
  String get malamasti;

  /// No description provided for @malankara.
  ///
  /// In en, this message translates to:
  /// **'MALANKARA'**
  String get malankara;

  /// No description provided for @malasalenetkani.
  ///
  /// In en, this message translates to:
  /// **'MALA SALE / NETKANI'**
  String get malasalenetkani;

  /// No description provided for @malasanyasi.
  ///
  /// In en, this message translates to:
  /// **'MALA SANYASI'**
  String get malasanyasi;

  /// No description provided for @malawi.
  ///
  /// In en, this message translates to:
  /// **'Malawi'**
  String get malawi;

  /// No description provided for @malay.
  ///
  /// In en, this message translates to:
  /// **'MALAY'**
  String get malay;

  /// No description provided for @malayalam.
  ///
  /// In en, this message translates to:
  /// **'MALAYALAM'**
  String get malayalam;

  /// No description provided for @malaysia.
  ///
  /// In en, this message translates to:
  /// **'Malaysia'**
  String get malaysia;

  /// No description provided for @maldives.
  ///
  /// In en, this message translates to:
  /// **'Maldives'**
  String get maldives;

  /// No description provided for @male.
  ///
  /// In en, this message translates to:
  /// **'Male'**
  String get male;

  /// No description provided for @mali.
  ///
  /// In en, this message translates to:
  /// **'Mali'**
  String get mali;

  /// No description provided for @malik.
  ///
  /// In en, this message translates to:
  /// **'Malik'**
  String get malik;

  /// No description provided for @malimalis.
  ///
  /// In en, this message translates to:
  /// **'MALI / MALIS'**
  String get malimalis;

  /// No description provided for @malla.
  ///
  /// In en, this message translates to:
  /// **'Malla'**
  String get malla;

  /// No description provided for @malta.
  ///
  /// In en, this message translates to:
  /// **'Malta'**
  String get malta;

  /// No description provided for @manager.
  ///
  /// In en, this message translates to:
  /// **'MANAGER'**
  String get manager;

  /// No description provided for @mancherial.
  ///
  /// In en, this message translates to:
  /// **'MANCHERIAL'**
  String get mancherial;

  /// No description provided for @mandula.
  ///
  /// In en, this message translates to:
  /// **'MANDULA'**
  String get mandula;

  /// No description provided for @mang.
  ///
  /// In en, this message translates to:
  /// **'MANG'**
  String get mang;

  /// No description provided for @mangala.
  ///
  /// In en, this message translates to:
  /// **'MANGALA'**
  String get mangala;

  /// No description provided for @mangali.
  ///
  /// In en, this message translates to:
  /// **'Mangali'**
  String get mangali;

  /// No description provided for @mangalorean.
  ///
  /// In en, this message translates to:
  /// **'Mangalorean'**
  String get mangalorean;

  /// No description provided for @manggarodi.
  ///
  /// In en, this message translates to:
  /// **'MANG GARODI'**
  String get manggarodi;

  /// No description provided for @manglikmangalkujadosha.
  ///
  /// In en, this message translates to:
  /// **'Manglik/Mangal/Kuja Dosha'**
  String get manglikmangalkujadosha;

  /// No description provided for @manipur.
  ///
  /// In en, this message translates to:
  /// **'MANIPUR'**
  String get manipur;

  /// No description provided for @mannadhora.
  ///
  /// In en, this message translates to:
  /// **'MANNA DHORA'**
  String get mannadhora;

  /// No description provided for @manne.
  ///
  /// In en, this message translates to:
  /// **'MANNE'**
  String get manne;

  /// No description provided for @manyam.
  ///
  /// In en, this message translates to:
  /// **'MANYAM'**
  String get manyam;

  /// No description provided for @mapila.
  ///
  /// In en, this message translates to:
  /// **'MAPILA'**
  String get mapila;

  /// No description provided for @maraicar.
  ///
  /// In en, this message translates to:
  /// **'MARAICAR'**
  String get maraicar;

  /// No description provided for @maratha.
  ///
  /// In en, this message translates to:
  /// **'Maratha'**
  String get maratha;

  /// No description provided for @marathi.
  ///
  /// In en, this message translates to:
  /// **'MARATHI'**
  String get marathi;

  /// No description provided for @maritalstatus.
  ///
  /// In en, this message translates to:
  /// **'Marital Status'**
  String get maritalstatus;

  /// No description provided for @marketingprofessional.
  ///
  /// In en, this message translates to:
  /// **'MARKETING PROFESSIONAL'**
  String get marketingprofessional;

  /// No description provided for @marketingsales.
  ///
  /// In en, this message translates to:
  /// **'MARKETING/SALES'**
  String get marketingsales;

  /// No description provided for @marriagedate.
  ///
  /// In en, this message translates to:
  /// **'Marriage Date'**
  String get marriagedate;

  /// No description provided for @marriagefixedthrougheenadupellipandirinet.
  ///
  /// In en, this message translates to:
  /// **'Marriage fixed through Eenadupellipandiri.net'**
  String get marriagefixedthrougheenadupellipandirinet;

  /// No description provided for @marriagefixedthroughothermatrimonialsites.
  ///
  /// In en, this message translates to:
  /// **'Marriage fixed through other matrimonial sites'**
  String get marriagefixedthroughothermatrimonialsites;

  /// No description provided for @marriagefixedthroughothermediumsources.
  ///
  /// In en, this message translates to:
  /// **'Marriage fixed through other medium/sources'**
  String get marriagefixedthroughothermediumsources;

  /// No description provided for @married.
  ///
  /// In en, this message translates to:
  /// **'Married'**
  String get married;

  /// No description provided for @marthoma.
  ///
  /// In en, this message translates to:
  /// **'MARTHOMA'**
  String get marthoma;

  /// No description provided for @martinique.
  ///
  /// In en, this message translates to:
  /// **'Martinique'**
  String get martinique;

  /// No description provided for @marwari.
  ///
  /// In en, this message translates to:
  /// **'MARWARI'**
  String get marwari;

  /// No description provided for @mashti.
  ///
  /// In en, this message translates to:
  /// **'MASHTI'**
  String get mashti;

  /// No description provided for @masterspostgraduation.
  ///
  /// In en, this message translates to:
  /// **'MASTERS / POST GRADUATION'**
  String get masterspostgraduation;

  /// No description provided for @matang.
  ///
  /// In en, this message translates to:
  /// **'MATANG'**
  String get matang;

  /// No description provided for @matches.
  ///
  /// In en, this message translates to:
  /// **'Matches'**
  String get matches;

  /// No description provided for @matchingcriteria.
  ///
  /// In en, this message translates to:
  /// **'Matching criteria'**
  String get matchingcriteria;

  /// No description provided for @matchingpercentagecriteria.
  ///
  /// In en, this message translates to:
  /// **'Matching Percentage Criteria'**
  String get matchingpercentagecriteria;

  /// No description provided for @mathura.
  ///
  /// In en, this message translates to:
  /// **'MATHURA'**
  String get mathura;

  /// No description provided for @mauritania.
  ///
  /// In en, this message translates to:
  /// **'Mauritania'**
  String get mauritania;

  /// No description provided for @mauritius.
  ///
  /// In en, this message translates to:
  /// **'Mauritius'**
  String get mauritius;

  /// No description provided for @max.
  ///
  /// In en, this message translates to:
  /// **'Max'**
  String get max;

  /// No description provided for @maximum2000charecters.
  ///
  /// In en, this message translates to:
  /// **'Maximum 2000 charecters'**
  String get maximum2000charecters;

  /// No description provided for @mayotte.
  ///
  /// In en, this message translates to:
  /// **'Mayotte'**
  String get mayotte;

  /// No description provided for @mba.
  ///
  /// In en, this message translates to:
  /// **'MBA'**
  String get mba;

  /// No description provided for @mbbsbds.
  ///
  /// In en, this message translates to:
  /// **'MBBS / BDS'**
  String get mbbsbds;

  /// No description provided for @mca.
  ///
  /// In en, this message translates to:
  /// **'MCA'**
  String get mca;

  /// No description provided for @medak.
  ///
  /// In en, this message translates to:
  /// **'MEDAK'**
  String get medak;

  /// No description provided for @medarimahendra.
  ///
  /// In en, this message translates to:
  /// **'MEDARI / MAHENDRA'**
  String get medarimahendra;

  /// No description provided for @medchal.
  ///
  /// In en, this message translates to:
  /// **'MEDCHAL'**
  String get medchal;

  /// No description provided for @mediacoverage.
  ///
  /// In en, this message translates to:
  /// **'Media Coverage'**
  String get mediacoverage;

  /// No description provided for @mediaentertainment.
  ///
  /// In en, this message translates to:
  /// **'Media & Entertainment'**
  String get mediaentertainment;

  /// No description provided for @mediaprofessional.
  ///
  /// In en, this message translates to:
  /// **'MEDIA PROFESSIONAL'**
  String get mediaprofessional;

  /// No description provided for @medicalhealthcare.
  ///
  /// In en, this message translates to:
  /// **'Medical & Health Care'**
  String get medicalhealthcare;

  /// No description provided for @medicalprofessional.
  ///
  /// In en, this message translates to:
  /// **'MEDICAL PROFESSIONAL'**
  String get medicalprofessional;

  /// No description provided for @medicaltranscriptionist.
  ///
  /// In en, this message translates to:
  /// **'MEDICAL TRANSCRIPTIONIST'**
  String get medicaltranscriptionist;

  /// No description provided for @meena.
  ///
  /// In en, this message translates to:
  /// **'Meena'**
  String get meena;

  /// No description provided for @meghalaya.
  ///
  /// In en, this message translates to:
  /// **'MEGHALAYA'**
  String get meghalaya;

  /// No description provided for @mehra.
  ///
  /// In en, this message translates to:
  /// **'Mehra'**
  String get mehra;

  /// No description provided for @mehtar.
  ///
  /// In en, this message translates to:
  /// **'MEHTAR'**
  String get mehtar;

  /// No description provided for @mehtar_muslim.
  ///
  /// In en, this message translates to:
  /// **'MEHTAR (MUSLIM)'**
  String get mehtar_muslim;

  /// No description provided for @melkite.
  ///
  /// In en, this message translates to:
  /// **'MELKITE'**
  String get melkite;

  /// No description provided for @memberentersfalseinfoabouteducationetc.
  ///
  /// In en, this message translates to:
  /// **'Member enters false information about their education, profession, income, family etc'**
  String get memberentersfalseinfoabouteducationetc;

  /// No description provided for @memberinformation.
  ///
  /// In en, this message translates to:
  /// **'Member Information'**
  String get memberinformation;

  /// No description provided for @membership.
  ///
  /// In en, this message translates to:
  /// **'Membership'**
  String get membership;

  /// No description provided for @membersyoumaylike.
  ///
  /// In en, this message translates to:
  /// **'Members you may like'**
  String get membersyoumaylike;

  /// No description provided for @memon.
  ///
  /// In en, this message translates to:
  /// **'MEMON'**
  String get memon;

  /// No description provided for @mennonite.
  ///
  /// In en, this message translates to:
  /// **'MENNONITE'**
  String get mennonite;

  /// No description provided for @mera.
  ///
  /// In en, this message translates to:
  /// **'Mera'**
  String get mera;

  /// No description provided for @merchantnavalofficer.
  ///
  /// In en, this message translates to:
  /// **'MERCHANT NAVAL OFFICER'**
  String get merchantnavalofficer;

  /// No description provided for @merudarji.
  ///
  /// In en, this message translates to:
  /// **'MERUDARJI'**
  String get merudarji;

  /// No description provided for @message.
  ///
  /// In en, this message translates to:
  /// **'Message'**
  String get message;

  /// No description provided for @messagesreceived.
  ///
  /// In en, this message translates to:
  /// **'Messages - Received'**
  String get messagesreceived;

  /// No description provided for @messagessent.
  ///
  /// In en, this message translates to:
  /// **'Messages - Sent'**
  String get messagessent;

  /// No description provided for @methodist.
  ///
  /// In en, this message translates to:
  /// **'METHODIST'**
  String get methodist;

  /// No description provided for @mexico.
  ///
  /// In en, this message translates to:
  /// **'Mexico'**
  String get mexico;

  /// No description provided for @micronesia.
  ///
  /// In en, this message translates to:
  /// **'Micronesia'**
  String get micronesia;

  /// No description provided for @min.
  ///
  /// In en, this message translates to:
  /// **'Min'**
  String get min;

  /// No description provided for @min60tomax100.
  ///
  /// In en, this message translates to:
  /// **'Min 60 to Max 100'**
  String get min60tomax100;

  /// No description provided for @mithaayyalvar.
  ///
  /// In en, this message translates to:
  /// **'MITHA AYYALVAR'**
  String get mithaayyalvar;

  /// No description provided for @mizo.
  ///
  /// In en, this message translates to:
  /// **'Mizo'**
  String get mizo;

  /// No description provided for @mizoram.
  ///
  /// In en, this message translates to:
  /// **'MIZORAM'**
  String get mizoram;

  /// No description provided for @mobile.
  ///
  /// In en, this message translates to:
  /// **'Mobile'**
  String get mobile;

  /// No description provided for @mobileno.
  ///
  /// In en, this message translates to:
  /// **'Mobile No'**
  String get mobileno;

  /// No description provided for @mobilenovisitors.
  ///
  /// In en, this message translates to:
  /// **'Mobile No. Visitors'**
  String get mobilenovisitors;

  /// No description provided for @mobilenumber.
  ///
  /// In en, this message translates to:
  /// **'Mobile Number'**
  String get mobilenumber;

  /// No description provided for @mobilephotohoroscopeprivacy.
  ///
  /// In en, this message translates to:
  /// **'Mobile/Photo/Horoscope Privacy'**
  String get mobilephotohoroscopeprivacy;

  /// No description provided for @mobileprivacy.
  ///
  /// In en, this message translates to:
  /// **'Mobile Privacy'**
  String get mobileprivacy;

  /// No description provided for @mobileverification.
  ///
  /// In en, this message translates to:
  /// **'Mobile Verification'**
  String get mobileverification;

  /// No description provided for @mobileverificationnote.
  ///
  /// In en, this message translates to:
  /// **'Enter Mobile number OTP details and verify your mobile number'**
  String get mobileverificationnote;

  /// No description provided for @mochi.
  ///
  /// In en, this message translates to:
  /// **'Mochi'**
  String get mochi;

  /// No description provided for @modak.
  ///
  /// In en, this message translates to:
  /// **'Modak'**
  String get modak;

  /// No description provided for @moldova.
  ///
  /// In en, this message translates to:
  /// **'Moldova'**
  String get moldova;

  /// No description provided for @monaco.
  ///
  /// In en, this message translates to:
  /// **'Monaco'**
  String get monaco;

  /// No description provided for @mondibanda.
  ///
  /// In en, this message translates to:
  /// **'MONDIBANDA'**
  String get mondibanda;

  /// No description provided for @mondipatla.
  ///
  /// In en, this message translates to:
  /// **'MONDIPATLA'**
  String get mondipatla;

  /// No description provided for @mondipatta.
  ///
  /// In en, this message translates to:
  /// **'Mondipatta'**
  String get mondipatta;

  /// No description provided for @mondipattamondipatla.
  ///
  /// In en, this message translates to:
  /// **'MONDIPATTA / MONDIPATLA'**
  String get mondipattamondipatla;

  /// No description provided for @mondivaru.
  ///
  /// In en, this message translates to:
  /// **'MONDIVARU'**
  String get mondivaru;

  /// No description provided for @mongolia.
  ///
  /// In en, this message translates to:
  /// **'Mongolia'**
  String get mongolia;

  /// No description provided for @months.
  ///
  /// In en, this message translates to:
  /// **'Months'**
  String get months;

  /// No description provided for @montserrat.
  ///
  /// In en, this message translates to:
  /// **'Montserrat'**
  String get montserrat;

  /// No description provided for @moolammoola.
  ///
  /// In en, this message translates to:
  /// **'MOOLAM/MOOLA (మూల)'**
  String get moolammoola;

  /// No description provided for @moravian.
  ///
  /// In en, this message translates to:
  /// **'MORAVIAN'**
  String get moravian;

  /// No description provided for @more.
  ///
  /// In en, this message translates to:
  /// **'More'**
  String get more;

  /// No description provided for @morocco.
  ///
  /// In en, this message translates to:
  /// **'Morocco'**
  String get morocco;

  /// No description provided for @mother.
  ///
  /// In en, this message translates to:
  /// **'Mother'**
  String get mother;

  /// No description provided for @mothername.
  ///
  /// In en, this message translates to:
  /// **'Mother Name'**
  String get mothername;

  /// No description provided for @mothersoccupation.
  ///
  /// In en, this message translates to:
  /// **'Mother\'s Occupation'**
  String get mothersoccupation;

  /// No description provided for @mothertongue.
  ///
  /// In en, this message translates to:
  /// **'Mother Tongue'**
  String get mothertongue;

  /// No description provided for @movies.
  ///
  /// In en, this message translates to:
  /// **'MOVIES'**
  String get movies;

  /// No description provided for @mozambique.
  ///
  /// In en, this message translates to:
  /// **'Mozambique'**
  String get mozambique;

  /// No description provided for @mpharmacy.
  ///
  /// In en, this message translates to:
  /// **'M.Pharmacy'**
  String get mpharmacy;

  /// No description provided for @mrigasiramakayiram.
  ///
  /// In en, this message translates to:
  /// **'Mrigasira/Makayiram'**
  String get mrigasiramakayiram;

  /// No description provided for @msmd.
  ///
  /// In en, this message translates to:
  /// **'MS/MD'**
  String get msmd;

  /// No description provided for @mtech.
  ///
  /// In en, this message translates to:
  /// **'M.Tech'**
  String get mtech;

  /// No description provided for @mudaliyar.
  ///
  /// In en, this message translates to:
  /// **'MUDALIYAR'**
  String get mudaliyar;

  /// No description provided for @mudiraj.
  ///
  /// In en, this message translates to:
  /// **'Mudiraj'**
  String get mudiraj;

  /// No description provided for @mudirajmutrasitenugollu.
  ///
  /// In en, this message translates to:
  /// **'MUDIRAJ / MUTRASI / TENUGOLLU'**
  String get mudirajmutrasitenugollu;

  /// No description provided for @mughal.
  ///
  /// In en, this message translates to:
  /// **'MUGHAL'**
  String get mughal;

  /// No description provided for @mukhadhoranookadhora.
  ///
  /// In en, this message translates to:
  /// **'MUKHA DHORA / NOOKA DHORA'**
  String get mukhadhoranookadhora;

  /// No description provided for @mukkulathor.
  ///
  /// In en, this message translates to:
  /// **'Mukkulathor'**
  String get mukkulathor;

  /// No description provided for @mukkuvar.
  ///
  /// In en, this message translates to:
  /// **'Mukkuvar'**
  String get mukkuvar;

  /// No description provided for @mulugu.
  ///
  /// In en, this message translates to:
  /// **'MULUGU'**
  String get mulugu;

  /// No description provided for @mundala.
  ///
  /// In en, this message translates to:
  /// **'MUNDALA'**
  String get mundala;

  /// No description provided for @munnurukapu.
  ///
  /// In en, this message translates to:
  /// **'MUNNURUKAPU'**
  String get munnurukapu;

  /// No description provided for @music.
  ///
  /// In en, this message translates to:
  /// **'MUSIC'**
  String get music;

  /// No description provided for @musician.
  ///
  /// In en, this message translates to:
  /// **'MUSICIAN'**
  String get musician;

  /// No description provided for @muslim.
  ///
  /// In en, this message translates to:
  /// **'Muslim'**
  String get muslim;

  /// No description provided for @muslimkatikakhatikmuslim.
  ///
  /// In en, this message translates to:
  /// **'MUSLIM KATIKA / KHATIK MUSLIM'**
  String get muslimkatikakhatikmuslim;

  /// No description provided for @muthuraja.
  ///
  /// In en, this message translates to:
  /// **'Muthuraja'**
  String get muthuraja;

  /// No description provided for @mutrasi.
  ///
  /// In en, this message translates to:
  /// **'Mutrasi'**
  String get mutrasi;

  /// No description provided for @mutyalammavandlu.
  ///
  /// In en, this message translates to:
  /// **'MUTYALAMMAVANDLU'**
  String get mutyalammavandlu;

  /// No description provided for @myanmar.
  ///
  /// In en, this message translates to:
  /// **'Myanmar'**
  String get myanmar;

  /// No description provided for @myblocklist.
  ///
  /// In en, this message translates to:
  /// **'My Block List'**
  String get myblocklist;

  /// No description provided for @mymatches.
  ///
  /// In en, this message translates to:
  /// **'My Matches'**
  String get mymatches;

  /// No description provided for @mymembership.
  ///
  /// In en, this message translates to:
  /// **'My Membership'**
  String get mymembership;

  /// No description provided for @mymembershipdetails.
  ///
  /// In en, this message translates to:
  /// **'My Membership Details'**
  String get mymembershipdetails;

  /// No description provided for @mymessages.
  ///
  /// In en, this message translates to:
  /// **'My Messages'**
  String get mymessages;

  /// No description provided for @myprofile.
  ///
  /// In en, this message translates to:
  /// **'My Profile'**
  String get myprofile;

  /// No description provided for @myrequestsreceived.
  ///
  /// In en, this message translates to:
  /// **'My Requests - Received'**
  String get myrequestsreceived;

  /// No description provided for @myrequestssent.
  ///
  /// In en, this message translates to:
  /// **'My Requests - Sent'**
  String get myrequestssent;

  /// No description provided for @na.
  ///
  /// In en, this message translates to:
  /// **'N/A'**
  String get na;

  /// No description provided for @nadar.
  ///
  /// In en, this message translates to:
  /// **'Nadar'**
  String get nadar;

  /// No description provided for @naga.
  ///
  /// In en, this message translates to:
  /// **'Naga'**
  String get naga;

  /// No description provided for @nagaland.
  ///
  /// In en, this message translates to:
  /// **'NAGALAND'**
  String get nagaland;

  /// No description provided for @nagaralu.
  ///
  /// In en, this message translates to:
  /// **'NAGARALU'**
  String get nagaralu;

  /// No description provided for @nagarkurnool.
  ///
  /// In en, this message translates to:
  /// **'NAGARKURNOOL'**
  String get nagarkurnool;

  /// No description provided for @nagavaddilu.
  ///
  /// In en, this message translates to:
  /// **'NAGAVADDILU'**
  String get nagavaddilu;

  /// No description provided for @nagavamsa.
  ///
  /// In en, this message translates to:
  /// **'NAGAVAMSA'**
  String get nagavamsa;

  /// No description provided for @nai.
  ///
  /// In en, this message translates to:
  /// **'Nai'**
  String get nai;

  /// No description provided for @naicker.
  ///
  /// In en, this message translates to:
  /// **'Naicker'**
  String get naicker;

  /// No description provided for @naidu.
  ///
  /// In en, this message translates to:
  /// **'Naidu'**
  String get naidu;

  /// No description provided for @naik.
  ///
  /// In en, this message translates to:
  /// **'Naik'**
  String get naik;

  /// No description provided for @nair.
  ///
  /// In en, this message translates to:
  /// **'Nair'**
  String get nair;

  /// No description provided for @nakhasaryakshatriyanakhas.
  ///
  /// In en, this message translates to:
  /// **'NAKHAS ARYAKSHATRIYA / NAKHAS'**
  String get nakhasaryakshatriyanakhas;

  /// No description provided for @nakkala.
  ///
  /// In en, this message translates to:
  /// **'NAKKALA'**
  String get nakkala;

  /// No description provided for @nalgonda.
  ///
  /// In en, this message translates to:
  /// **'NALGONDA'**
  String get nalgonda;

  /// No description provided for @namaste.
  ///
  /// In en, this message translates to:
  /// **'Namaste'**
  String get namaste;

  /// No description provided for @name.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get name;

  /// No description provided for @nameautofill.
  ///
  /// In en, this message translates to:
  /// **'Name auto fill'**
  String get nameautofill;

  /// No description provided for @namibia.
  ///
  /// In en, this message translates to:
  /// **'Namibia'**
  String get namibia;

  /// No description provided for @nandyal.
  ///
  /// In en, this message translates to:
  /// **'NANDYAL'**
  String get nandyal;

  /// No description provided for @napit.
  ///
  /// In en, this message translates to:
  /// **'Napit'**
  String get napit;

  /// No description provided for @narayanpet.
  ///
  /// In en, this message translates to:
  /// **'NARAYANPET'**
  String get narayanpet;

  /// No description provided for @nauru.
  ///
  /// In en, this message translates to:
  /// **'Nauru'**
  String get nauru;

  /// No description provided for @navy.
  ///
  /// In en, this message translates to:
  /// **'NAVY'**
  String get navy;

  /// No description provided for @nayaka.
  ///
  /// In en, this message translates to:
  /// **'Nayaka'**
  String get nayaka;

  /// No description provided for @nayaks.
  ///
  /// In en, this message translates to:
  /// **'NAYAKS'**
  String get nayaks;

  /// No description provided for @nayanivaru.
  ///
  /// In en, this message translates to:
  /// **'NAYANIVARU'**
  String get nayanivaru;

  /// No description provided for @nayeelu.
  ///
  /// In en, this message translates to:
  /// **'NAYEELU'**
  String get nayeelu;

  /// No description provided for @nayibrahminmangali.
  ///
  /// In en, this message translates to:
  /// **'NAYI-BRAHMIN / MANGALI'**
  String get nayibrahminmangali;

  /// No description provided for @nbspno.
  ///
  /// In en, this message translates to:
  /// **'No'**
  String get nbspno;

  /// No description provided for @nbspyes.
  ///
  /// In en, this message translates to:
  /// **'Yes'**
  String get nbspyes;

  /// No description provided for @neelakanthi.
  ///
  /// In en, this message translates to:
  /// **'NEELAKANTHI'**
  String get neelakanthi;

  /// No description provided for @neeli.
  ///
  /// In en, this message translates to:
  /// **'NEELI'**
  String get neeli;

  /// No description provided for @nepal.
  ///
  /// In en, this message translates to:
  /// **'Nepal'**
  String get nepal;

  /// No description provided for @nepali.
  ///
  /// In en, this message translates to:
  /// **'NEPALI'**
  String get nepali;

  /// No description provided for @nessikurni.
  ///
  /// In en, this message translates to:
  /// **'NESSI / KURNI'**
  String get nessikurni;

  /// No description provided for @netherlands.
  ///
  /// In en, this message translates to:
  /// **'Netherlands'**
  String get netherlands;

  /// No description provided for @netherlandsantilles.
  ///
  /// In en, this message translates to:
  /// **'Netherlands Antilles'**
  String get netherlandsantilles;

  /// No description provided for @newcaledonia.
  ///
  /// In en, this message translates to:
  /// **'New Caledonia'**
  String get newcaledonia;

  /// No description provided for @newpassword.
  ///
  /// In en, this message translates to:
  /// **'New Password'**
  String get newpassword;

  /// No description provided for @newphoneno.
  ///
  /// In en, this message translates to:
  /// **'New Phone No'**
  String get newphoneno;

  /// No description provided for @newzealand.
  ///
  /// In en, this message translates to:
  /// **'New Zealand'**
  String get newzealand;

  /// No description provided for @next.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get next;

  /// No description provided for @neyyala.
  ///
  /// In en, this message translates to:
  /// **'Neyyala'**
  String get neyyala;

  /// No description provided for @nicaragua.
  ///
  /// In en, this message translates to:
  /// **'Nicaragua'**
  String get nicaragua;

  /// No description provided for @niger.
  ///
  /// In en, this message translates to:
  /// **'Niger'**
  String get niger;

  /// No description provided for @nigeria.
  ///
  /// In en, this message translates to:
  /// **'Nigeria'**
  String get nigeria;

  /// No description provided for @nirmal.
  ///
  /// In en, this message translates to:
  /// **'NIRMAL'**
  String get nirmal;

  /// No description provided for @niue.
  ///
  /// In en, this message translates to:
  /// **'Niue'**
  String get niue;

  /// No description provided for @nizamabad.
  ///
  /// In en, this message translates to:
  /// **'NIZAMABAD'**
  String get nizamabad;

  /// No description provided for @no.
  ///
  /// In en, this message translates to:
  /// **'No'**
  String get no;

  /// No description provided for @nohabbit.
  ///
  /// In en, this message translates to:
  /// **'NO'**
  String get nohabbit;

  /// No description provided for @nokkar.
  ///
  /// In en, this message translates to:
  /// **'NOKKAR'**
  String get nokkar;

  /// No description provided for @nonbsp.
  ///
  /// In en, this message translates to:
  /// **'NO'**
  String get nonbsp;

  /// No description provided for @none.
  ///
  /// In en, this message translates to:
  /// **'NONE'**
  String get none;

  /// No description provided for @nonmainstreamprofessional.
  ///
  /// In en, this message translates to:
  /// **'NON-MAINSTREAM PROFESSIONAL'**
  String get nonmainstreamprofessional;

  /// No description provided for @nonvegetarian.
  ///
  /// In en, this message translates to:
  /// **'Non vegetarian'**
  String get nonvegetarian;

  /// No description provided for @noofchildren.
  ///
  /// In en, this message translates to:
  /// **'No Of Children'**
  String get noofchildren;

  /// No description provided for @noofchildrensifany.
  ///
  /// In en, this message translates to:
  /// **'No of children\'s ,if any?'**
  String get noofchildrensifany;

  /// No description provided for @norfolkisland.
  ///
  /// In en, this message translates to:
  /// **'Norfolk Island'**
  String get norfolkisland;

  /// No description provided for @normal.
  ///
  /// In en, this message translates to:
  /// **'Normal'**
  String get normal;

  /// No description provided for @northkorea.
  ///
  /// In en, this message translates to:
  /// **'North Korea'**
  String get northkorea;

  /// No description provided for @norway.
  ///
  /// In en, this message translates to:
  /// **'Norway'**
  String get norway;

  /// No description provided for @nossi.
  ///
  /// In en, this message translates to:
  /// **'Nossi'**
  String get nossi;

  /// No description provided for @noteclickonanymessagetoreadfull.
  ///
  /// In en, this message translates to:
  /// **'Note: Click on any message to read full'**
  String get noteclickonanymessagetoreadfull;

  /// No description provided for @noteoncethedocumentisverifiedbyourteamyoucannotdeleteyourdocument.
  ///
  /// In en, this message translates to:
  /// **'Note: Once the Document is verified by our team, you cannot delete your Document'**
  String get noteoncethedocumentisverifiedbyourteamyoucannotdeleteyourdocument;

  /// No description provided for @noteonceyouhideyourprofileyourdetailswillnotbevisibletoanymembersyoucanhideyourprofileforsomedaysormonthsoryearandretainbackyouraccount.
  ///
  /// In en, this message translates to:
  /// **'Note: Once you hide your profile your details will not be visible to any members. You can hide your profile for some days (or) months (or) year and retain back your account.'**
  String
      get noteonceyouhideyourprofileyourdetailswillnotbevisibletoanymembersyoucanhideyourprofileforsomedaysormonthsoryearandretainbackyouraccount;

  /// No description provided for @notepasswordshouldbeminimum6characters.
  ///
  /// In en, this message translates to:
  /// **'Note: Password should be minimum 6 characters.'**
  String get notepasswordshouldbeminimum6characters;

  /// No description provided for @noteprofileoncedeletedcannotberestored.
  ///
  /// In en, this message translates to:
  /// **'Note: Profile once Deleted cannot be Restored.'**
  String get noteprofileoncedeletedcannotberestored;

  /// No description provided for @notgettingresponse.
  ///
  /// In en, this message translates to:
  /// **'Not getting response'**
  String get notgettingresponse;

  /// No description provided for @notread.
  ///
  /// In en, this message translates to:
  /// **'Not Read'**
  String get notread;

  /// No description provided for @notreplied.
  ///
  /// In en, this message translates to:
  /// **'Not Replied'**
  String get notreplied;

  /// No description provided for @notworking.
  ///
  /// In en, this message translates to:
  /// **'Not Working'**
  String get notworking;

  /// No description provided for @ntrdistrict.
  ///
  /// In en, this message translates to:
  /// **'NTR DISTRICT'**
  String get ntrdistrict;

  /// No description provided for @nuclearfamily.
  ///
  /// In en, this message translates to:
  /// **'Nuclear Family'**
  String get nuclearfamily;

  /// No description provided for @numberoffamilymembers.
  ///
  /// In en, this message translates to:
  /// **'Number of family members'**
  String get numberoffamilymembers;

  /// No description provided for @nurse.
  ///
  /// In en, this message translates to:
  /// **'NURSE'**
  String get nurse;

  /// No description provided for @o.
  ///
  /// In en, this message translates to:
  /// **'O-'**
  String get o;

  /// No description provided for @occasionally.
  ///
  /// In en, this message translates to:
  /// **'Occasionally'**
  String get occasionally;

  /// No description provided for @occasionallynonvegetarian.
  ///
  /// In en, this message translates to:
  /// **'Occasionally non vegetarian'**
  String get occasionallynonvegetarian;

  /// No description provided for @occupation.
  ///
  /// In en, this message translates to:
  /// **'Occupation'**
  String get occupation;

  /// No description provided for @occupationaltherapist.
  ///
  /// In en, this message translates to:
  /// **'OCCUPATIONAL THERAPIST'**
  String get occupationaltherapist;

  /// No description provided for @odde.
  ///
  /// In en, this message translates to:
  /// **'Odde'**
  String get odde;

  /// No description provided for @offline.
  ///
  /// In en, this message translates to:
  /// **'Offline'**
  String get offline;

  /// No description provided for @offlinecenterssupport.
  ///
  /// In en, this message translates to:
  /// **'Offline Centers Support'**
  String get offlinecenterssupport;

  /// No description provided for @okcontinue.
  ///
  /// In en, this message translates to:
  /// **'Ok, Continue'**
  String get okcontinue;

  /// No description provided for @ok.
  ///
  /// In en, this message translates to:
  /// **'Ok'**
  String get ok;

  /// No description provided for @oman.
  ///
  /// In en, this message translates to:
  /// **'Oman'**
  String get oman;

  /// No description provided for @online.
  ///
  /// In en, this message translates to:
  /// **'Online'**
  String get online;

  /// No description provided for @optician.
  ///
  /// In en, this message translates to:
  /// **'OPTICIAN'**
  String get optician;

  /// No description provided for @or.
  ///
  /// In en, this message translates to:
  /// **'(OR)'**
  String get or;

  /// No description provided for @orissa.
  ///
  /// In en, this message translates to:
  /// **'ORISSA'**
  String get orissa;

  /// No description provided for @oriya.
  ///
  /// In en, this message translates to:
  /// **'ORIYA'**
  String get oriya;

  /// No description provided for @orthodox.
  ///
  /// In en, this message translates to:
  /// **'ORTHODOX'**
  String get orthodox;

  /// No description provided for @oswal.
  ///
  /// In en, this message translates to:
  /// **'Oswal'**
  String get oswal;

  /// No description provided for @other.
  ///
  /// In en, this message translates to:
  /// **'Other'**
  String get other;

  /// No description provided for @othercastes.
  ///
  /// In en, this message translates to:
  /// **'Other Castes'**
  String get othercastes;

  /// No description provided for @othercities.
  ///
  /// In en, this message translates to:
  /// **'Other Cities'**
  String get othercities;

  /// No description provided for @othercontactpersonrelationtobridegroom.
  ///
  /// In en, this message translates to:
  /// **'Other Contact person relation to bride /groom'**
  String get othercontactpersonrelationtobridegroom;

  /// No description provided for @othercontactpersonrelationtobrideorgroom.
  ///
  /// In en, this message translates to:
  /// **'Other Contact person relation to bride /groom'**
  String get othercontactpersonrelationtobrideorgroom;

  /// No description provided for @othercountries.
  ///
  /// In en, this message translates to:
  /// **'Other Countries'**
  String get othercountries;

  /// No description provided for @otherdetails.
  ///
  /// In en, this message translates to:
  /// **'Other Details'**
  String get otherdetails;

  /// No description provided for @otherprofessions.
  ///
  /// In en, this message translates to:
  /// **'Other Professions'**
  String get otherprofessions;

  /// No description provided for @otherreasons.
  ///
  /// In en, this message translates to:
  /// **'Other reasons'**
  String get otherreasons;

  /// No description provided for @others.
  ///
  /// In en, this message translates to:
  /// **'Others'**
  String get others;

  /// No description provided for @otherstates.
  ///
  /// In en, this message translates to:
  /// **'Other States'**
  String get otherstates;

  /// No description provided for @otherwaystoupload.
  ///
  /// In en, this message translates to:
  /// **'Other ways to Upload'**
  String get otherwaystoupload;

  /// No description provided for @otp.
  ///
  /// In en, this message translates to:
  /// **'OTP'**
  String get otp;

  /// No description provided for @otpexpired.
  ///
  /// In en, this message translates to:
  /// **'OTP EXPIRED'**
  String get otpexpired;

  /// No description provided for @otpsenttoregisteredmail.
  ///
  /// In en, this message translates to:
  /// **'(OTP sent to registered mail)'**
  String get otpsenttoregisteredmail;

  /// No description provided for @otpsenttoregisteredmobilenumber.
  ///
  /// In en, this message translates to:
  /// **'OTP sent to registered mobile number'**
  String get otpsenttoregisteredmobilenumber;

  /// No description provided for @otpverifiedsuccessfully.
  ///
  /// In en, this message translates to:
  /// **'OTP Verified Successfully'**
  String get otpverifiedsuccessfully;

  /// No description provided for @otpwillexpirein3min.
  ///
  /// In en, this message translates to:
  /// **'(OTP will Expire in 1Min)'**
  String get otpwillexpirein3min;

  /// No description provided for @ourrepresentativewillscreenthesuitableprofilesforwardthemtotheuserandfacilitatesmeetingsbetweenparties.
  ///
  /// In en, this message translates to:
  /// **'Our representative will screen the suitable profiles, forward them to the user and facilitates meetings between parties.'**
  String
      get ourrepresentativewillscreenthesuitableprofilesforwardthemtotheuserandfacilitatesmeetingsbetweenparties;

  /// No description provided for @ourrepresentativewillscreethesuitableprofilesforwardthemtotheuserandfacilitatesmeetingsbetweenparties.
  ///
  /// In en, this message translates to:
  /// **'Our representative will scree the suitable profiles, forward them to the user and facilitates meetings between parties.'**
  String
      get ourrepresentativewillscreethesuitableprofilesforwardthemtotheuserandfacilitatesmeetingsbetweenparties;

  /// No description provided for @ownsacar.
  ///
  /// In en, this message translates to:
  /// **'OWNS A CAR'**
  String get ownsacar;

  /// No description provided for @ownsahouse.
  ///
  /// In en, this message translates to:
  /// **'OWNS A HOUSE'**
  String get ownsahouse;

  /// No description provided for @ownslands.
  ///
  /// In en, this message translates to:
  /// **'OWNS LANDS'**
  String get ownslands;

  /// No description provided for @packageamount.
  ///
  /// In en, this message translates to:
  /// **'Package Amount'**
  String get packageamount;

  /// No description provided for @packagebenefits.
  ///
  /// In en, this message translates to:
  /// **'Package Benefits'**
  String get packagebenefits;

  /// No description provided for @packagecontactsleftmore.
  ///
  /// In en, this message translates to:
  /// **'Package Contacts Left More'**
  String get packagecontactsleftmore;

  /// No description provided for @packagecontactslimit.
  ///
  /// In en, this message translates to:
  /// **'Package Contacts Limit'**
  String get packagecontactslimit;

  /// No description provided for @packageexpirydate.
  ///
  /// In en, this message translates to:
  /// **'Package Expiry Date'**
  String get packageexpirydate;

  /// No description provided for @packagename.
  ///
  /// In en, this message translates to:
  /// **'Package Name'**
  String get packagename;

  /// No description provided for @packages.
  ///
  /// In en, this message translates to:
  /// **'Packages'**
  String get packages;

  /// No description provided for @padmasalisalipattusalisenapathulu.
  ///
  /// In en, this message translates to:
  /// **'PADMASALI / SALI / PATTUSALI / SENAPATHULU'**
  String get padmasalisalipattusalisenapathulu;

  /// No description provided for @padmashali.
  ///
  /// In en, this message translates to:
  /// **'Padmashali'**
  String get padmashali;

  /// No description provided for @paid.
  ///
  /// In en, this message translates to:
  /// **'Paid'**
  String get paid;

  /// No description provided for @painting.
  ///
  /// In en, this message translates to:
  /// **'PAINTING'**
  String get painting;

  /// No description provided for @pakeerlaborewaledeeraphakirlubonthala.
  ///
  /// In en, this message translates to:
  /// **'PAKEERLA / BOREWALE / DEERA PHAKIRLU / BONTHALA'**
  String get pakeerlaborewaledeeraphakirlubonthala;

  /// No description provided for @pakistan.
  ///
  /// In en, this message translates to:
  /// **'Pakistan'**
  String get pakistan;

  /// No description provided for @pakymotithoti.
  ///
  /// In en, this message translates to:
  /// **'PAKY / MOTI / THOTI'**
  String get pakymotithoti;

  /// No description provided for @pal.
  ///
  /// In en, this message translates to:
  /// **'Pal'**
  String get pal;

  /// No description provided for @palaekari.
  ///
  /// In en, this message translates to:
  /// **'PalaEkari'**
  String get palaekari;

  /// No description provided for @palegaru.
  ///
  /// In en, this message translates to:
  /// **'PALEGARU'**
  String get palegaru;

  /// No description provided for @palli.
  ///
  /// In en, this message translates to:
  /// **'PALLI'**
  String get palli;

  /// No description provided for @pallikapu.
  ///
  /// In en, this message translates to:
  /// **'Pallikapu'**
  String get pallikapu;

  /// No description provided for @pallireddy.
  ///
  /// In en, this message translates to:
  /// **'Pallireddy'**
  String get pallireddy;

  /// No description provided for @palnadu.
  ///
  /// In en, this message translates to:
  /// **'PALNADU'**
  String get palnadu;

  /// No description provided for @pamidi.
  ///
  /// In en, this message translates to:
  /// **'PAMIDI'**
  String get pamidi;

  /// No description provided for @pamula.
  ///
  /// In en, this message translates to:
  /// **'PAMULA'**
  String get pamula;

  /// No description provided for @panama.
  ///
  /// In en, this message translates to:
  /// **'Panama'**
  String get panama;

  /// No description provided for @pancard.
  ///
  /// In en, this message translates to:
  /// **'Pan Card'**
  String get pancard;

  /// No description provided for @panchal.
  ///
  /// In en, this message translates to:
  /// **'Panchal'**
  String get panchal;

  /// No description provided for @panchamapariah.
  ///
  /// In en, this message translates to:
  /// **'PANCHAMA / PARIAH'**
  String get panchamapariah;

  /// No description provided for @pandirikalinga.
  ///
  /// In en, this message translates to:
  /// **'Pandiri Kalinga'**
  String get pandirikalinga;

  /// No description provided for @panicker.
  ///
  /// In en, this message translates to:
  /// **'Panicker'**
  String get panicker;

  /// No description provided for @papuanewguinea.
  ///
  /// In en, this message translates to:
  /// **'Papua New Guinea'**
  String get papuanewguinea;

  /// No description provided for @paraguay.
  ///
  /// In en, this message translates to:
  /// **'Paraguay'**
  String get paraguay;

  /// No description provided for @pardhan.
  ///
  /// In en, this message translates to:
  /// **'PARDHAN'**
  String get pardhan;

  /// No description provided for @pardhi.
  ///
  /// In en, this message translates to:
  /// **'PARDHI'**
  String get pardhi;

  /// No description provided for @parents.
  ///
  /// In en, this message translates to:
  /// **'Parents'**
  String get parents;

  /// No description provided for @parichayavedika.
  ///
  /// In en, this message translates to:
  /// **'Parichaya Vedika'**
  String get parichayavedika;

  /// No description provided for @parichayavedikaphotosgallery.
  ///
  /// In en, this message translates to:
  /// **'Parichaya Vedika Photos Gallery'**
  String get parichayavedikaphotosgallery;

  /// No description provided for @parikimuggula.
  ///
  /// In en, this message translates to:
  /// **'PARIKI MUGGULA'**
  String get parikimuggula;

  /// No description provided for @partnerpreferences.
  ///
  /// In en, this message translates to:
  /// **'PARTNER PREFERENCES'**
  String get partnerpreferences;

  /// No description provided for @partners.
  ///
  /// In en, this message translates to:
  /// **'Partners'**
  String get partners;

  /// No description provided for @pasi.
  ///
  /// In en, this message translates to:
  /// **'Pasi'**
  String get pasi;

  /// No description provided for @passi.
  ///
  /// In en, this message translates to:
  /// **'PASSI'**
  String get passi;

  /// No description provided for @passport.
  ///
  /// In en, this message translates to:
  /// **'PASSPORT'**
  String get passport;

  /// No description provided for @password.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get password;

  /// No description provided for @passworddidnotmatch.
  ///
  /// In en, this message translates to:
  /// **'Password did not Match'**
  String get passworddidnotmatch;

  /// No description provided for @passwordmatched.
  ///
  /// In en, this message translates to:
  /// **'Password Matched'**
  String get passwordmatched;

  /// No description provided for @passwordshouldbeminimum6charachersandcombinationsmustbe_azaz19.
  ///
  /// In en, this message translates to:
  /// **'password should be minimum 6 charachers and combinations must be (a-z,a-z,1-9,@-!@#\$%^&*)'**
  String get passwordshouldbeminimum6charachersandcombinationsmustbe_azaz19;

  /// No description provided for @pasupuparani.
  ///
  /// In en, this message translates to:
  /// **'Pasupu Parani'**
  String get pasupuparani;

  /// No description provided for @pasupuparaninew.
  ///
  /// In en, this message translates to:
  /// **'Pasupu\nParani'**
  String get pasupuparaninew;

  /// No description provided for @pasupuparanipackagebenefits.
  ///
  /// In en, this message translates to:
  /// **'Pasupu Parani Package benefits+'**
  String get pasupuparanipackagebenefits;

  /// No description provided for @patel.
  ///
  /// In en, this message translates to:
  /// **'Patel'**
  String get patel;

  /// No description provided for @pathan.
  ///
  /// In en, this message translates to:
  /// **'Pathan'**
  String get pathan;

  /// No description provided for @pathankhan.
  ///
  /// In en, this message translates to:
  /// **'PATHAN / KHAN'**
  String get pathankhan;

  /// No description provided for @patkarkhatri.
  ///
  /// In en, this message translates to:
  /// **'PATKAR / KHATRI'**
  String get patkarkhatri;

  /// No description provided for @patnaick.
  ///
  /// In en, this message translates to:
  /// **'Patnaick'**
  String get patnaick;

  /// No description provided for @patra.
  ///
  /// In en, this message translates to:
  /// **'PATRA'**
  String get patra;

  /// No description provided for @pattapu.
  ///
  /// In en, this message translates to:
  /// **'PATTAPU'**
  String get pattapu;

  /// No description provided for @peddammavandlu.
  ///
  /// In en, this message translates to:
  /// **'PEDDAMMAVANDLU'**
  String get peddammavandlu;

  /// No description provided for @peddapalle.
  ///
  /// In en, this message translates to:
  /// **'PEDDAPALLE'**
  String get peddapalle;

  /// No description provided for @pellipandiribranches.
  ///
  /// In en, this message translates to:
  /// **'Pellipandiri Branches'**
  String get pellipandiribranches;

  /// No description provided for @pentacostal.
  ///
  /// In en, this message translates to:
  /// **'Pentacostal'**
  String get pentacostal;

  /// No description provided for @pentecostal.
  ///
  /// In en, this message translates to:
  /// **'PENTECOSTAL'**
  String get pentecostal;

  /// No description provided for @perikabalija.
  ///
  /// In en, this message translates to:
  /// **'PERIKA BALIJA'**
  String get perikabalija;

  /// No description provided for @perikaperikabalijapuragirikshatriya.
  ///
  /// In en, this message translates to:
  /// **'PERIKA / PERIKA BALIJA/ PURAGIRI KSHATRIYA'**
  String get perikaperikabalijapuragirikshatriya;

  /// No description provided for @permanentaddress.
  ///
  /// In en, this message translates to:
  /// **'Permanent Address'**
  String get permanentaddress;

  /// No description provided for @permanentaddresssameascurrent.
  ///
  /// In en, this message translates to:
  /// **'Permanent Address Same As Current'**
  String get permanentaddresssameascurrent;

  /// No description provided for @permanentresident.
  ///
  /// In en, this message translates to:
  /// **'PERMANENT RESIDENT'**
  String get permanentresident;

  /// No description provided for @personalised.
  ///
  /// In en, this message translates to:
  /// **'Personalised'**
  String get personalised;

  /// No description provided for @personalizedmessages.
  ///
  /// In en, this message translates to:
  /// **'Personalized Messages'**
  String get personalizedmessages;

  /// No description provided for @personalreasons.
  ///
  /// In en, this message translates to:
  /// **'Personal reasons'**
  String get personalreasons;

  /// No description provided for @personmobileno.
  ///
  /// In en, this message translates to:
  /// **'Person Mobile no'**
  String get personmobileno;

  /// No description provided for @personname.
  ///
  /// In en, this message translates to:
  /// **'Person Name'**
  String get personname;

  /// No description provided for @peru.
  ///
  /// In en, this message translates to:
  /// **'Peru'**
  String get peru;

  /// No description provided for @pharmacist.
  ///
  /// In en, this message translates to:
  /// **'PHARMACIST'**
  String get pharmacist;

  /// No description provided for @philippines.
  ///
  /// In en, this message translates to:
  /// **'Philippines'**
  String get philippines;

  /// No description provided for @phone.
  ///
  /// In en, this message translates to:
  /// **'Phone'**
  String get phone;

  /// No description provided for @phoneno.
  ///
  /// In en, this message translates to:
  /// **'Phone No'**
  String get phoneno;

  /// No description provided for @phonenumber.
  ///
  /// In en, this message translates to:
  /// **'Phone Number'**
  String get phonenumber;

  /// No description provided for @photo.
  ///
  /// In en, this message translates to:
  /// **'Photo'**
  String get photo;

  /// No description provided for @photoprivacy.
  ///
  /// In en, this message translates to:
  /// **'Photo Privacy'**
  String get photoprivacy;

  /// No description provided for @photorequest.
  ///
  /// In en, this message translates to:
  /// **'Photo Request'**
  String get photorequest;

  /// No description provided for @photosanddocumentsuploading.
  ///
  /// In en, this message translates to:
  /// **'Photos & Documents Uploading'**
  String get photosanddocumentsuploading;

  /// No description provided for @photosdocumentsuploads.
  ///
  /// In en, this message translates to:
  /// **'Photos - Documents Uploads'**
  String get photosdocumentsuploads;

  /// No description provided for @physicalstatus.
  ///
  /// In en, this message translates to:
  /// **'Physical Status'**
  String get physicalstatus;

  /// No description provided for @physician.
  ///
  /// In en, this message translates to:
  /// **'PHYSICIAN'**
  String get physician;

  /// No description provided for @physicist.
  ///
  /// In en, this message translates to:
  /// **'PHYSICIST'**
  String get physicist;

  /// No description provided for @physiotherapist.
  ///
  /// In en, this message translates to:
  /// **'PHYSIOTHERAPIST'**
  String get physiotherapist;

  /// No description provided for @pillai.
  ///
  /// In en, this message translates to:
  /// **'Pillai'**
  String get pillai;

  /// No description provided for @pilot.
  ///
  /// In en, this message translates to:
  /// **'PILOT'**
  String get pilot;

  /// No description provided for @pincode.
  ///
  /// In en, this message translates to:
  /// **'Pincode'**
  String get pincode;

  /// No description provided for @pinjarinoorbash.
  ///
  /// In en, this message translates to:
  /// **'PINJARI/NOORBASH'**
  String get pinjarinoorbash;

  /// No description provided for @pisces.
  ///
  /// In en, this message translates to:
  /// **'Pisces'**
  String get pisces;

  /// No description provided for @pitcairnislands.
  ///
  /// In en, this message translates to:
  /// **'Pitcairn Islands'**
  String get pitcairnislands;

  /// No description provided for @pitchigunta.
  ///
  /// In en, this message translates to:
  /// **'Pitchigunta'**
  String get pitchigunta;

  /// No description provided for @placeofbirth.
  ///
  /// In en, this message translates to:
  /// **'Place Of Birth'**
  String get placeofbirth;

  /// No description provided for @placeofstudy.
  ///
  /// In en, this message translates to:
  /// **'Place of Study'**
  String get placeofstudy;

  /// No description provided for @plansubscription.
  ///
  /// In en, this message translates to:
  /// **'Plan Subscription'**
  String get plansubscription;

  /// No description provided for @pleasechecktermsandconditions.
  ///
  /// In en, this message translates to:
  /// **'Please Check Terms & Conditions.'**
  String get pleasechecktermsandconditions;

  /// No description provided for @pleasechecktermsconditions.
  ///
  /// In en, this message translates to:
  /// **'Please Check Terms & Conditions'**
  String get pleasechecktermsconditions;

  /// No description provided for @pleaseenter.
  ///
  /// In en, this message translates to:
  /// **'Please enter'**
  String get pleaseenter;

  /// No description provided for @pleaseenteremail.
  ///
  /// In en, this message translates to:
  /// **'Please enter Email'**
  String get pleaseenteremail;

  /// No description provided for @pleaseenteremployment.
  ///
  /// In en, this message translates to:
  /// **'Please enter Employment'**
  String get pleaseenteremployment;

  /// No description provided for @pleaseenterfamilytype.
  ///
  /// In en, this message translates to:
  /// **'కుటుంబ తరహను ఎంచుకోండి'**
  String get pleaseenterfamilytype;

  /// No description provided for @pleaseentermobileno.
  ///
  /// In en, this message translates to:
  /// **'Please enter Mobile no'**
  String get pleaseentermobileno;

  /// No description provided for @pleaseenternumber.
  ///
  /// In en, this message translates to:
  /// **'Please Enter Number'**
  String get pleaseenternumber;

  /// No description provided for @pleaseenterpassword.
  ///
  /// In en, this message translates to:
  /// **'Please Enter Password'**
  String get pleaseenterpassword;

  /// No description provided for @pleaseenterpincode.
  ///
  /// In en, this message translates to:
  /// **'Please enter Pin Code'**
  String get pleaseenterpincode;

  /// No description provided for @pleaseenterplaceofbirth.
  ///
  /// In en, this message translates to:
  /// **'Please enter Place Of Birth'**
  String get pleaseenterplaceofbirth;

  /// No description provided for @pleaseenterplaceofstudy.
  ///
  /// In en, this message translates to:
  /// **'Please enter Place of Study'**
  String get pleaseenterplaceofstudy;

  /// No description provided for @pleaseenterprofileidmobile.
  ///
  /// In en, this message translates to:
  /// **'Please Enter PROFILE ID / MOBILE'**
  String get pleaseenterprofileidmobile;

  /// No description provided for @pleaseenterqualification.
  ///
  /// In en, this message translates to:
  /// **'Please enter Qualification'**
  String get pleaseenterqualification;

  /// No description provided for @pleaseenterschoolcollege.
  ///
  /// In en, this message translates to:
  /// **'Please enter School / College'**
  String get pleaseenterschoolcollege;

  /// No description provided for @pleaseenterweight.
  ///
  /// In en, this message translates to:
  /// **'Please enter Weight'**
  String get pleaseenterweight;

  /// No description provided for @pleasefillalldetials.
  ///
  /// In en, this message translates to:
  /// **'Please fill all detials'**
  String get pleasefillalldetials;

  /// No description provided for @pleaseprovideannual.
  ///
  /// In en, this message translates to:
  /// **'Please Provide Annual'**
  String get pleaseprovideannual;

  /// No description provided for @pleaseprovidecompanyname.
  ///
  /// In en, this message translates to:
  /// **'Please provide Company name'**
  String get pleaseprovidecompanyname;

  /// No description provided for @pleaseprovidevaliddata.
  ///
  /// In en, this message translates to:
  /// **'Please provide valid details'**
  String get pleaseprovidevaliddata;

  /// No description provided for @pleasereenterpassword.
  ///
  /// In en, this message translates to:
  /// **'Please Re-Enter Password'**
  String get pleasereenterpassword;

  /// No description provided for @pleaseselect.
  ///
  /// In en, this message translates to:
  /// **'Please select'**
  String get pleaseselect;

  /// No description provided for @pleaseselectannualincome.
  ///
  /// In en, this message translates to:
  /// **'Please select Annual Income'**
  String get pleaseselectannualincome;

  /// No description provided for @pleaseselectassets.
  ///
  /// In en, this message translates to:
  /// **'Please select Assets'**
  String get pleaseselectassets;

  /// No description provided for @pleaseselectbrothers.
  ///
  /// In en, this message translates to:
  /// **'Please select Brothers'**
  String get pleaseselectbrothers;

  /// No description provided for @pleaseselectcaste.
  ///
  /// In en, this message translates to:
  /// **'Please select caste'**
  String get pleaseselectcaste;

  /// No description provided for @pleaseselectcitizenship.
  ///
  /// In en, this message translates to:
  /// **'Please select Citizenship'**
  String get pleaseselectcitizenship;

  /// No description provided for @pleaseselectcomplexion.
  ///
  /// In en, this message translates to:
  /// **'Please select Complexion'**
  String get pleaseselectcomplexion;

  /// No description provided for @pleaseselectcountry.
  ///
  /// In en, this message translates to:
  /// **'Please select country'**
  String get pleaseselectcountry;

  /// No description provided for @pleaseselectcountrylivingin.
  ///
  /// In en, this message translates to:
  /// **'Please select Country Living in'**
  String get pleaseselectcountrylivingin;

  /// No description provided for @pleaseselectdesignation.
  ///
  /// In en, this message translates to:
  /// **'Please select Designation'**
  String get pleaseselectdesignation;

  /// No description provided for @pleaseselecteducation.
  ///
  /// In en, this message translates to:
  /// **'Please select Education'**
  String get pleaseselecteducation;

  /// No description provided for @pleaseselectemployment.
  ///
  /// In en, this message translates to:
  /// **'Please select Employment'**
  String get pleaseselectemployment;

  /// No description provided for @pleaseselectemploymentstatus.
  ///
  /// In en, this message translates to:
  /// **'Please select Employment Status'**
  String get pleaseselectemploymentstatus;

  /// No description provided for @pleaseselectfamilytype.
  ///
  /// In en, this message translates to:
  /// **'Please select Family Type'**
  String get pleaseselectfamilytype;

  /// No description provided for @pleaseselectfoodhabits.
  ///
  /// In en, this message translates to:
  /// **'Please select Food Habits'**
  String get pleaseselectfoodhabits;

  /// No description provided for @pleaseselectgender.
  ///
  /// In en, this message translates to:
  /// **'Please select Gender'**
  String get pleaseselectgender;

  /// No description provided for @pleaseselectheight.
  ///
  /// In en, this message translates to:
  /// **'Please select Height'**
  String get pleaseselectheight;

  /// No description provided for @pleaseselecthobbiesinterests.
  ///
  /// In en, this message translates to:
  /// **'Please select Hobbies/Interests'**
  String get pleaseselecthobbiesinterests;

  /// No description provided for @pleaseselectidprooftypetouploadit.
  ///
  /// In en, this message translates to:
  /// **'Please select id proof type to upload it.'**
  String get pleaseselectidprooftypetouploadit;

  /// No description provided for @pleaseselectmaritalstatus.
  ///
  /// In en, this message translates to:
  /// **'Please select Marital status'**
  String get pleaseselectmaritalstatus;

  /// No description provided for @pleaseselectmaxage.
  ///
  /// In en, this message translates to:
  /// **'Please select max Age'**
  String get pleaseselectmaxage;

  /// No description provided for @pleaseselectmaxheight.
  ///
  /// In en, this message translates to:
  /// **'Please select max Height'**
  String get pleaseselectmaxheight;

  /// No description provided for @pleaseselectminage.
  ///
  /// In en, this message translates to:
  /// **'Please select min Age'**
  String get pleaseselectminage;

  /// No description provided for @pleaseselectminheight.
  ///
  /// In en, this message translates to:
  /// **'Please select min Height'**
  String get pleaseselectminheight;

  /// No description provided for @pleaseselectmothertongue.
  ///
  /// In en, this message translates to:
  /// **'Please select Mother Tongue'**
  String get pleaseselectmothertongue;

  /// No description provided for @pleaseselectregisteredby.
  ///
  /// In en, this message translates to:
  /// **'Please select Registered by'**
  String get pleaseselectregisteredby;

  /// No description provided for @pleaseselectreligion.
  ///
  /// In en, this message translates to:
  /// **'Please select Religion'**
  String get pleaseselectreligion;

  /// No description provided for @pleaseselectresidentstatus.
  ///
  /// In en, this message translates to:
  /// **'Please select Resident Status'**
  String get pleaseselectresidentstatus;

  /// No description provided for @pleaseselectresiding.
  ///
  /// In en, this message translates to:
  /// **'Please select Residing'**
  String get pleaseselectresiding;

  /// No description provided for @pleaseselectsisters.
  ///
  /// In en, this message translates to:
  /// **'Please select Sisters'**
  String get pleaseselectsisters;

  /// No description provided for @pleaseselectstate.
  ///
  /// In en, this message translates to:
  /// **'Please select State'**
  String get pleaseselectstate;

  /// No description provided for @pleaseselectstateanddistricttogetdetials.
  ///
  /// In en, this message translates to:
  /// **'Please select state and District to get Detials'**
  String get pleaseselectstateanddistricttogetdetials;

  /// No description provided for @pleaseuploadphotowithin10mbsize.
  ///
  /// In en, this message translates to:
  /// **'(Please upload photo with in 10MB Size)'**
  String get pleaseuploadphotowithin10mbsize;

  /// No description provided for @pngorjpgonlyallowed.
  ///
  /// In en, this message translates to:
  /// **'(png or jpg only allowed)'**
  String get pngorjpgonlyallowed;

  /// No description provided for @poland.
  ///
  /// In en, this message translates to:
  /// **'Poland'**
  String get poland;

  /// No description provided for @police.
  ///
  /// In en, this message translates to:
  /// **'POLICE'**
  String get police;

  /// No description provided for @polinativelamas.
  ///
  /// In en, this message translates to:
  /// **'POLINATIVELAMAS'**
  String get polinativelamas;

  /// No description provided for @politician.
  ///
  /// In en, this message translates to:
  /// **'POLITICIAN'**
  String get politician;

  /// No description provided for @pondara.
  ///
  /// In en, this message translates to:
  /// **'PONDARA'**
  String get pondara;

  /// No description provided for @pondicherry.
  ///
  /// In en, this message translates to:
  /// **'PONDICHERRY'**
  String get pondicherry;

  /// No description provided for @poorvabadrapadapuratathi.
  ///
  /// In en, this message translates to:
  /// **'Poorvabadrapada/Puratathi'**
  String get poorvabadrapadapuratathi;

  /// No description provided for @poorvapalgunipurampubbhe.
  ///
  /// In en, this message translates to:
  /// **'Poorvapalguni/Puram/Pubbhe'**
  String get poorvapalgunipurampubbhe;

  /// No description provided for @poorvashadapooradam.
  ///
  /// In en, this message translates to:
  /// **'Poorvashada/Pooradam'**
  String get poorvashadapooradam;

  /// No description provided for @poosala.
  ///
  /// In en, this message translates to:
  /// **'POOSALA'**
  String get poosala;

  /// No description provided for @porjaparangiperja.
  ///
  /// In en, this message translates to:
  /// **'PORJA / PARANGIPERJA'**
  String get porjaparangiperja;

  /// No description provided for @portugal.
  ///
  /// In en, this message translates to:
  /// **'Portugal'**
  String get portugal;

  /// No description provided for @porwal.
  ///
  /// In en, this message translates to:
  /// **'Porwal'**
  String get porwal;

  /// No description provided for @postgraduation.
  ///
  /// In en, this message translates to:
  /// **'Post Graduation'**
  String get postgraduation;

  /// No description provided for @pounds.
  ///
  /// In en, this message translates to:
  /// **'POUNDS'**
  String get pounds;

  /// No description provided for @poweredbymargadarsicomputers.
  ///
  /// In en, this message translates to:
  /// **'Powered by Margadarsi Computers.'**
  String get poweredbymargadarsicomputers;

  /// No description provided for @pr.
  ///
  /// In en, this message translates to:
  /// **'PR'**
  String get pr;

  /// No description provided for @prakasam.
  ///
  /// In en, this message translates to:
  /// **'PRAKASAM'**
  String get prakasam;

  /// No description provided for @premiumbadge.
  ///
  /// In en, this message translates to:
  /// **'Premium Badge'**
  String get premiumbadge;

  /// No description provided for @premiumbadgewillbegivenfortheaccount.
  ///
  /// In en, this message translates to:
  /// **'Premium Badge will be given for the account.'**
  String get premiumbadgewillbegivenfortheaccount;

  /// No description provided for @premiummatches.
  ///
  /// In en, this message translates to:
  /// **'Premium matches'**
  String get premiummatches;

  /// No description provided for @premiumprofiles.
  ///
  /// In en, this message translates to:
  /// **'Premium Profiles'**
  String get premiumprofiles;

  /// No description provided for @presbyterian.
  ///
  /// In en, this message translates to:
  /// **'PRESBYTERIAN'**
  String get presbyterian;

  /// No description provided for @presentlynotinterestedinmarriage.
  ///
  /// In en, this message translates to:
  /// **'Presently not interested in marriage'**
  String get presentlynotinterestedinmarriage;

  /// No description provided for @previous.
  ///
  /// In en, this message translates to:
  /// **'Previous'**
  String get previous;

  /// No description provided for @price.
  ///
  /// In en, this message translates to:
  /// **'Price'**
  String get price;

  /// No description provided for @printmedia_eenadu.
  ///
  /// In en, this message translates to:
  /// **'Print Media (Eenadu)'**
  String get printmedia_eenadu;

  /// No description provided for @privacypolicy.
  ///
  /// In en, this message translates to:
  /// **'Privacy Policy'**
  String get privacypolicy;

  /// No description provided for @privacysettings.
  ///
  /// In en, this message translates to:
  /// **'Privacy settings'**
  String get privacysettings;

  /// No description provided for @productionprofessional.
  ///
  /// In en, this message translates to:
  /// **'PRODUCTION PROFESSIONAL'**
  String get productionprofessional;

  /// No description provided for @profession.
  ///
  /// In en, this message translates to:
  /// **'Profession'**
  String get profession;

  /// No description provided for @professor.
  ///
  /// In en, this message translates to:
  /// **'PROFESSOR'**
  String get professor;

  /// No description provided for @profilecompleteness.
  ///
  /// In en, this message translates to:
  /// **'Profile Completeness'**
  String get profilecompleteness;

  /// No description provided for @profilehighlighter.
  ///
  /// In en, this message translates to:
  /// **'Profile Highlighter'**
  String get profilehighlighter;

  /// No description provided for @profileid.
  ///
  /// In en, this message translates to:
  /// **'Profile Id'**
  String get profileid;

  /// No description provided for @profileidmobileno.
  ///
  /// In en, this message translates to:
  /// **'Profile ID / Mobile no'**
  String get profileidmobileno;

  /// No description provided for @profilelistontopofsearch.
  ///
  /// In en, this message translates to:
  /// **'Profile list on top of search'**
  String get profilelistontopofsearch;

  /// No description provided for @profilelistsontopofsearch.
  ///
  /// In en, this message translates to:
  /// **'Profile lists on top of search'**
  String get profilelistsontopofsearch;

  /// No description provided for @profilelocking.
  ///
  /// In en, this message translates to:
  /// **'Profile locking'**
  String get profilelocking;

  /// No description provided for @profileswithoutpicturesdonotgetmuchresponses.
  ///
  /// In en, this message translates to:
  /// **'Profiles without pictures do not get much responses.'**
  String get profileswithoutpicturesdonotgetmuchresponses;

  /// No description provided for @profileswithoutpicturesdonotgetmuchresponsesnote.
  ///
  /// In en, this message translates to:
  /// **'Profiles without pictures do not get much responses. Make sure to upload your best pictures as they leave a huge impact to contact you Immediately. Upload maximium Of 3 pics which covers head to toe, close up view and family pictures.'**
  String get profileswithoutpicturesdonotgetmuchresponsesnote;

  /// No description provided for @profilevisitors.
  ///
  /// In en, this message translates to:
  /// **'Profile Visitors'**
  String get profilevisitors;

  /// No description provided for @profilewillbehighlightedonwebsitehomepageforgreaterresponses.
  ///
  /// In en, this message translates to:
  /// **'Profile will be highlighted on website Homepage for greater Responses.'**
  String get profilewillbehighlightedonwebsitehomepageforgreaterresponses;

  /// No description provided for @profilewritingassistance.
  ///
  /// In en, this message translates to:
  /// **'Profile writing assistance'**
  String get profilewritingassistance;

  /// No description provided for @profilewritingservice.
  ///
  /// In en, this message translates to:
  /// **'Profile Writing Service'**
  String get profilewritingservice;

  /// No description provided for @protestant.
  ///
  /// In en, this message translates to:
  /// **'PROTESTANT'**
  String get protestant;

  /// No description provided for @psychologist.
  ///
  /// In en, this message translates to:
  /// **'PSYCHOLOGIST'**
  String get psychologist;

  /// No description provided for @publicrelationsprofessional.
  ///
  /// In en, this message translates to:
  /// **'PUBLIC RELATIONS PROFESSIONAL'**
  String get publicrelationsprofessional;

  /// No description provided for @puertorico.
  ///
  /// In en, this message translates to:
  /// **'Puerto Rico'**
  String get puertorico;

  /// No description provided for @punarvasupunarpusam.
  ///
  /// In en, this message translates to:
  /// **'Punarvasu/Punarpusam'**
  String get punarvasupunarpusam;

  /// No description provided for @punjab.
  ///
  /// In en, this message translates to:
  /// **'PUNJAB'**
  String get punjab;

  /// No description provided for @punjabi.
  ///
  /// In en, this message translates to:
  /// **'PUNJABI'**
  String get punjabi;

  /// No description provided for @puragirikshatriya.
  ///
  /// In en, this message translates to:
  /// **'PURAGIRI KSHATRIYA'**
  String get puragirikshatriya;

  /// No description provided for @purohit.
  ///
  /// In en, this message translates to:
  /// **'PUROHIT'**
  String get purohit;

  /// No description provided for @pushyapoosampooyam.
  ///
  /// In en, this message translates to:
  /// **'Pushya/Poosam/Pooyam'**
  String get pushyapoosampooyam;

  /// No description provided for @qatar.
  ///
  /// In en, this message translates to:
  /// **'Qatar'**
  String get qatar;

  /// No description provided for @qualification.
  ///
  /// In en, this message translates to:
  /// **'Qualification'**
  String get qualification;

  /// No description provided for @quickactions.
  ///
  /// In en, this message translates to:
  /// **'Quick Actions'**
  String get quickactions;

  /// No description provided for @quicksearch.
  ///
  /// In en, this message translates to:
  /// **'Quick Search'**
  String get quicksearch;

  /// No description provided for @qureshi.
  ///
  /// In en, this message translates to:
  /// **'QURESHI'**
  String get qureshi;

  /// No description provided for @qureshikureshikhasab.
  ///
  /// In en, this message translates to:
  /// **'QURESHI / KURESHI / KHASAB'**
  String get qureshikureshikhasab;

  /// No description provided for @raasimoonsign.
  ///
  /// In en, this message translates to:
  /// **'Raasi/Moon Sign'**
  String get raasimoonsign;

  /// No description provided for @raasizodiachint.
  ///
  /// In en, this message translates to:
  /// **'Rasi / Zodiac sign / Moon sign'**
  String get raasizodiachint;

  /// No description provided for @radio.
  ///
  /// In en, this message translates to:
  /// **'RADIO'**
  String get radio;

  /// No description provided for @rajakachakalivannar.
  ///
  /// In en, this message translates to:
  /// **'RAJAKA / CHAKALI / VANNAR'**
  String get rajakachakalivannar;

  /// No description provided for @rajannalarajannalu.
  ///
  /// In en, this message translates to:
  /// **'RAJANNALA / RAJANNALU'**
  String get rajannalarajannalu;

  /// No description provided for @rajannasircilla.
  ///
  /// In en, this message translates to:
  /// **'RAJANNA SIRCILLA'**
  String get rajannasircilla;

  /// No description provided for @rajastani.
  ///
  /// In en, this message translates to:
  /// **'Rajastani'**
  String get rajastani;

  /// No description provided for @rajasthan.
  ///
  /// In en, this message translates to:
  /// **'RAJASTHAN'**
  String get rajasthan;

  /// No description provided for @rajasthani.
  ///
  /// In en, this message translates to:
  /// **'RAJASTHANI'**
  String get rajasthani;

  /// No description provided for @rajamahendravaram.
  ///
  /// In en, this message translates to:
  /// **'Rajamahendravaram'**
  String get rajamahendravaram;

  /// No description provided for @rajput.
  ///
  /// In en, this message translates to:
  /// **'Rajput'**
  String get rajput;

  /// No description provided for @raju.
  ///
  /// In en, this message translates to:
  /// **'RAJU'**
  String get raju;

  /// No description provided for @ramojigroupisamultidimensionalbusinessconglomeratewithforayscoveringanarrayofbusinesssegmentswithahistoryofmorethanthreedecadesthegroupmadeaspecialmarkforitselfthroughinnovativeproductsandservicessettingindustrybenchmarksincustomersatisfaction.
  ///
  /// In en, this message translates to:
  /// **'Ramoji Group is a multi-dimensional business conglomerate with forays covering an array of business segments. With a history of more than three decades, the Group made a special mark for itself through innovative products and services setting industrybenchmarks in customer satisfaction.\n Ramoji Group today spans a broad section of business enterprises including.'**
  String
      get ramojigroupisamultidimensionalbusinessconglomeratewithforayscoveringanarrayofbusinesssegmentswithahistoryofmorethanthreedecadesthegroupmadeaspecialmarkforitselfthroughinnovativeproductsandservicessettingindustrybenchmarksincustomersatisfaction;

  /// No description provided for @ramojigrouptodayspansabroadsectionofbusinessenterprisesincluding.
  ///
  /// In en, this message translates to:
  /// **'Ramoji Group today spans a broad section of business enterprises including'**
  String get ramojigrouptodayspansabroadsectionofbusinessenterprisesincluding;

  /// No description provided for @rangareddy.
  ///
  /// In en, this message translates to:
  /// **'RANGA REDDY'**
  String get rangareddy;

  /// No description provided for @rangarez.
  ///
  /// In en, this message translates to:
  /// **'Rangarez'**
  String get rangarez;

  /// No description provided for @rangrej.
  ///
  /// In en, this message translates to:
  /// **'Rangrej'**
  String get rangrej;

  /// No description provided for @rasizodiacsignmoonsign.
  ///
  /// In en, this message translates to:
  /// **'Rasi / Zodiac sign / Moon sign'**
  String get rasizodiacsignmoonsign;

  /// No description provided for @rawat.
  ///
  /// In en, this message translates to:
  /// **'Rawat'**
  String get rawat;

  /// No description provided for @read.
  ///
  /// In en, this message translates to:
  /// **'Read'**
  String get read;

  /// No description provided for @readmore.
  ///
  /// In en, this message translates to:
  /// **'Read More'**
  String get readmore;

  /// No description provided for @realestateprofessional.
  ///
  /// In en, this message translates to:
  /// **'REAL ESTATE PROFESSIONAL'**
  String get realestateprofessional;

  /// No description provided for @reason.
  ///
  /// In en, this message translates to:
  /// **'Reason'**
  String get reason;

  /// No description provided for @recentlyjoined.
  ///
  /// In en, this message translates to:
  /// **'Recently Joined'**
  String get recentlyjoined;

  /// No description provided for @recentlyjoinedprofiles.
  ///
  /// In en, this message translates to:
  /// **'Recently - Joined Profiles'**
  String get recentlyjoinedprofiles;

  /// No description provided for @reddidhoras.
  ///
  /// In en, this message translates to:
  /// **'REDDI DHORAS'**
  String get reddidhoras;

  /// No description provided for @reddy.
  ///
  /// In en, this message translates to:
  /// **'REDDY'**
  String get reddy;

  /// No description provided for @reenterpassword.
  ///
  /// In en, this message translates to:
  /// **'Re-Enter Password'**
  String get reenterpassword;

  /// No description provided for @region.
  ///
  /// In en, this message translates to:
  /// **'Region'**
  String get region;

  /// No description provided for @register.
  ///
  /// In en, this message translates to:
  /// **'REGISTER'**
  String get register;

  /// No description provided for @registeredaddress.
  ///
  /// In en, this message translates to:
  /// **'Registered Address'**
  String get registeredaddress;

  /// No description provided for @registeredby.
  ///
  /// In en, this message translates to:
  /// **'Registered by'**
  String get registeredby;

  /// No description provided for @registerforfree.
  ///
  /// In en, this message translates to:
  /// **'Register for Free'**
  String get registerforfree;

  /// No description provided for @registerfree.
  ///
  /// In en, this message translates to:
  /// **'REGISTER FREE'**
  String get registerfree;

  /// No description provided for @registeryourprofileforfree.
  ///
  /// In en, this message translates to:
  /// **'Register Your Profile for free'**
  String get registeryourprofileforfree;

  /// No description provided for @registration.
  ///
  /// In en, this message translates to:
  /// **'Registration'**
  String get registration;

  /// No description provided for @regular.
  ///
  /// In en, this message translates to:
  /// **'Regular'**
  String get regular;

  /// No description provided for @relationshipmanagerassistance.
  ///
  /// In en, this message translates to:
  /// **'Relationship Manager Assistance'**
  String get relationshipmanagerassistance;

  /// No description provided for @relatives.
  ///
  /// In en, this message translates to:
  /// **'Relatives'**
  String get relatives;

  /// No description provided for @religion.
  ///
  /// In en, this message translates to:
  /// **'Religion'**
  String get religion;

  /// No description provided for @relli.
  ///
  /// In en, this message translates to:
  /// **'RELLI'**
  String get relli;

  /// No description provided for @replied.
  ///
  /// In en, this message translates to:
  /// **'Replied'**
  String get replied;

  /// No description provided for @reportfraud.
  ///
  /// In en, this message translates to:
  /// **'Report Fraud'**
  String get reportfraud;

  /// No description provided for @reportfraudgrievance.
  ///
  /// In en, this message translates to:
  /// **'Report Fraud / Grievance'**
  String get reportfraudgrievance;

  /// No description provided for @reportgrievance.
  ///
  /// In en, this message translates to:
  /// **'Report Grievance'**
  String get reportgrievance;

  /// No description provided for @requestotp.
  ///
  /// In en, this message translates to:
  /// **'Request OTP'**
  String get requestotp;

  /// No description provided for @requestphoto.
  ///
  /// In en, this message translates to:
  /// **'Request Photo'**
  String get requestphoto;

  /// No description provided for @requestreceived.
  ///
  /// In en, this message translates to:
  /// **'Request Received'**
  String get requestreceived;

  /// No description provided for @requestsent.
  ///
  /// In en, this message translates to:
  /// **'Request Sent'**
  String get requestsent;

  /// No description provided for @researchscholar.
  ///
  /// In en, this message translates to:
  /// **'RESEARCH SCHOLAR'**
  String get researchscholar;

  /// No description provided for @resend.
  ///
  /// In en, this message translates to:
  /// **'RESEND'**
  String get resend;

  /// No description provided for @resendotp.
  ///
  /// In en, this message translates to:
  /// **'RESEND OTP'**
  String get resendotp;

  /// No description provided for @resetpassword.
  ///
  /// In en, this message translates to:
  /// **'Reset Password'**
  String get resetpassword;

  /// No description provided for @resetpasswordsuccessfull.
  ///
  /// In en, this message translates to:
  /// **'Reset Password Successfull'**
  String get resetpasswordsuccessfull;

  /// No description provided for @residencystatus.
  ///
  /// In en, this message translates to:
  /// **'Residency Status'**
  String get residencystatus;

  /// No description provided for @residentstatus.
  ///
  /// In en, this message translates to:
  /// **'Resident Status'**
  String get residentstatus;

  /// No description provided for @residingcitydistrict.
  ///
  /// In en, this message translates to:
  /// **'Residing City / District'**
  String get residingcitydistrict;

  /// No description provided for @retail_kalanjali.
  ///
  /// In en, this message translates to:
  /// **'Retail (Kalanjali)'**
  String get retail_kalanjali;

  /// No description provided for @retailprofessional.
  ///
  /// In en, this message translates to:
  /// **'RETAIL PROFESSIONAL'**
  String get retailprofessional;

  /// No description provided for @retiredperson.
  ///
  /// In en, this message translates to:
  /// **'RETIRED PERSON'**
  String get retiredperson;

  /// No description provided for @reunion.
  ///
  /// In en, this message translates to:
  /// **'Reunion'**
  String get reunion;

  /// No description provided for @revathi.
  ///
  /// In en, this message translates to:
  /// **'Revathi'**
  String get revathi;

  /// No description provided for @rohini.
  ///
  /// In en, this message translates to:
  /// **'Rohini'**
  String get rohini;

  /// No description provided for @romancatholic.
  ///
  /// In en, this message translates to:
  /// **'RomanCatholic'**
  String get romancatholic;

  /// No description provided for @romania.
  ///
  /// In en, this message translates to:
  /// **'Romania'**
  String get romania;

  /// No description provided for @ronarena.
  ///
  /// In en, this message translates to:
  /// **'RONA / RENA'**
  String get ronarena;

  /// No description provided for @rowther.
  ///
  /// In en, this message translates to:
  /// **'ROWTHER'**
  String get rowther;

  /// No description provided for @russia.
  ///
  /// In en, this message translates to:
  /// **'Russia'**
  String get russia;

  /// No description provided for @russian.
  ///
  /// In en, this message translates to:
  /// **'RUSSIAN'**
  String get russian;

  /// No description provided for @rwanda.
  ///
  /// In en, this message translates to:
  /// **'Rwanda'**
  String get rwanda;

  /// No description provided for @sadarasadaru.
  ///
  /// In en, this message translates to:
  /// **'SADARA / SADARU'**
  String get sadarasadaru;

  /// No description provided for @sadgope.
  ///
  /// In en, this message translates to:
  /// **'Sadgope'**
  String get sadgope;

  /// No description provided for @sadhuandh.
  ///
  /// In en, this message translates to:
  /// **'SADHU ANDH'**
  String get sadhuandh;

  /// No description provided for @sadhuchetty.
  ///
  /// In en, this message translates to:
  /// **'SADHUCHETTY'**
  String get sadhuchetty;

  /// No description provided for @sagara.
  ///
  /// In en, this message translates to:
  /// **'Sagara'**
  String get sagara;

  /// No description provided for @sagittarius.
  ///
  /// In en, this message translates to:
  /// **'Sagittarius'**
  String get sagittarius;

  /// No description provided for @saha.
  ///
  /// In en, this message translates to:
  /// **'Saha'**
  String get saha;

  /// No description provided for @sahu.
  ///
  /// In en, this message translates to:
  /// **'Sahu'**
  String get sahu;

  /// No description provided for @salesprofessional.
  ///
  /// In en, this message translates to:
  /// **'SALES PROFESSIONAL'**
  String get salesprofessional;

  /// No description provided for @sali.
  ///
  /// In en, this message translates to:
  /// **'Sali'**
  String get sali;

  /// No description provided for @salivahana.
  ///
  /// In en, this message translates to:
  /// **'Salivahana'**
  String get salivahana;

  /// No description provided for @saliya.
  ///
  /// In en, this message translates to:
  /// **'Saliya'**
  String get saliya;

  /// No description provided for @samagara.
  ///
  /// In en, this message translates to:
  /// **'SAMAGARA'**
  String get samagara;

  /// No description provided for @samanthulasountia.
  ///
  /// In en, this message translates to:
  /// **'SAMANTHULA / SOUNTIA'**
  String get samanthulasountia;

  /// No description provided for @samban.
  ///
  /// In en, this message translates to:
  /// **'SAMBAN'**
  String get samban;

  /// No description provided for @samoa.
  ///
  /// In en, this message translates to:
  /// **'Samoa'**
  String get samoa;

  /// No description provided for @sangareddy.
  ///
  /// In en, this message translates to:
  /// **'SANGAREDDY'**
  String get sangareddy;

  /// No description provided for @sanmarino.
  ///
  /// In en, this message translates to:
  /// **'SanMarino'**
  String get sanmarino;

  /// No description provided for @sanskrit.
  ///
  /// In en, this message translates to:
  /// **'SANSKRIT'**
  String get sanskrit;

  /// No description provided for @saotomeandprincipe.
  ///
  /// In en, this message translates to:
  /// **'SaoTome and Principe'**
  String get saotomeandprincipe;

  /// No description provided for @sapru.
  ///
  /// In en, this message translates to:
  /// **'SAPRU'**
  String get sapru;

  /// No description provided for @sarollu.
  ///
  /// In en, this message translates to:
  /// **'Sarollu'**
  String get sarollu;

  /// No description provided for @satani.
  ///
  /// In en, this message translates to:
  /// **'Satani'**
  String get satani;

  /// No description provided for @saudiarabia.
  ///
  /// In en, this message translates to:
  /// **'Saudi Arabia'**
  String get saudiarabia;

  /// No description provided for @savaraskapusavarasmaliyasavaraskhuttos.
  ///
  /// In en, this message translates to:
  /// **'SAVARAS - KAPU SAVARAS / MALIYA SAVARAS / KHUTTO S'**
  String get savaraskapusavarasmaliyasavaraskhuttos;

  /// No description provided for @save.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get save;

  /// No description provided for @sc.
  ///
  /// In en, this message translates to:
  /// **'SC'**
  String get sc;

  /// No description provided for @schoolcollege.
  ///
  /// In en, this message translates to:
  /// **'School / College'**
  String get schoolcollege;

  /// No description provided for @schoolorcollege.
  ///
  /// In en, this message translates to:
  /// **'School / College'**
  String get schoolorcollege;

  /// No description provided for @scientist.
  ///
  /// In en, this message translates to:
  /// **'SCIENTIST'**
  String get scientist;

  /// No description provided for @scorpio.
  ///
  /// In en, this message translates to:
  /// **'Scorpio'**
  String get scorpio;

  /// No description provided for @search.
  ///
  /// In en, this message translates to:
  /// **'Search'**
  String get search;

  /// No description provided for @searchbyannualincome.
  ///
  /// In en, this message translates to:
  /// **'Search By Annual Income'**
  String get searchbyannualincome;

  /// No description provided for @searchbycommunity.
  ///
  /// In en, this message translates to:
  /// **'Search By Community'**
  String get searchbycommunity;

  /// No description provided for @searchbyeducation.
  ///
  /// In en, this message translates to:
  /// **'Search By Education'**
  String get searchbyeducation;

  /// No description provided for @searchbyprofession.
  ///
  /// In en, this message translates to:
  /// **'Search By Profession'**
  String get searchbyprofession;

  /// No description provided for @searchbyprofileid.
  ///
  /// In en, this message translates to:
  /// **'Search by Profile Id'**
  String get searchbyprofileid;

  /// No description provided for @searchbystarraasi.
  ///
  /// In en, this message translates to:
  /// **'Search By Star & Raasi'**
  String get searchbystarraasi;

  /// No description provided for @searchbystatecity.
  ///
  /// In en, this message translates to:
  /// **'Search By State & City'**
  String get searchbystatecity;

  /// No description provided for @searchpreference.
  ///
  /// In en, this message translates to:
  /// **'Search Preference'**
  String get searchpreference;

  /// No description provided for @searchprofiles.
  ///
  /// In en, this message translates to:
  /// **'Search Profiles'**
  String get searchprofiles;

  /// No description provided for @sec.
  ///
  /// In en, this message translates to:
  /// **'Sec'**
  String get sec;

  /// No description provided for @seconds.
  ///
  /// In en, this message translates to:
  /// **'Seconds'**
  String get seconds;

  /// No description provided for @secureconfidential.
  ///
  /// In en, this message translates to:
  /// **'Secure & Confidential'**
  String get secureconfidential;

  /// No description provided for @segidi.
  ///
  /// In en, this message translates to:
  /// **'SEGIDI'**
  String get segidi;

  /// No description provided for @select.
  ///
  /// In en, this message translates to:
  /// **'SELECT'**
  String get select;

  /// No description provided for @selectall.
  ///
  /// In en, this message translates to:
  /// **'Select All'**
  String get selectall;

  /// No description provided for @selectdistrict.
  ///
  /// In en, this message translates to:
  /// **'Select District'**
  String get selectdistrict;

  /// No description provided for @selectreason.
  ///
  /// In en, this message translates to:
  /// **'Select Reason'**
  String get selectreason;

  /// No description provided for @selectstate.
  ///
  /// In en, this message translates to:
  /// **'Select State'**
  String get selectstate;

  /// No description provided for @selectlanguage.
  ///
  /// In en, this message translates to:
  /// **'Select Language'**
  String get selectlanguage;

  /// No description provided for @self.
  ///
  /// In en, this message translates to:
  /// **'Self'**
  String get self;

  /// No description provided for @selfemployedperson.
  ///
  /// In en, this message translates to:
  /// **'SELF-EMPLOYED PERSON'**
  String get selfemployedperson;

  /// No description provided for @send.
  ///
  /// In en, this message translates to:
  /// **'Sent box'**
  String get send;

  /// No description provided for @sendinterest.
  ///
  /// In en, this message translates to:
  /// **'Send Interest'**
  String get sendinterest;

  /// No description provided for @sendmessages.
  ///
  /// In en, this message translates to:
  /// **'Send Messages'**
  String get sendmessages;

  /// No description provided for @sendotp.
  ///
  /// In en, this message translates to:
  /// **'Send OTP'**
  String get sendotp;

  /// No description provided for @sendpersonalizedmessages.
  ///
  /// In en, this message translates to:
  /// **'Send personalized messages'**
  String get sendpersonalizedmessages;

  /// No description provided for @senegal.
  ///
  /// In en, this message translates to:
  /// **'Senegal'**
  String get senegal;

  /// No description provided for @serbiaandmontenegro.
  ///
  /// In en, this message translates to:
  /// **'Serbia and Montenegro'**
  String get serbiaandmontenegro;

  /// No description provided for @setdefault.
  ///
  /// In en, this message translates to:
  /// **'Set Default'**
  String get setdefault;

  /// No description provided for @setthenewpasswordforyouraccountsoyoucanloginandaccessallthefeatures.
  ///
  /// In en, this message translates to:
  /// **'Set the new Password for your account so you can login and access all the features'**
  String
      get setthenewpasswordforyouraccountsoyoucanloginandaccessallthefeatures;

  /// No description provided for @settibalija.
  ///
  /// In en, this message translates to:
  /// **'SETTIBALIJA'**
  String get settibalija;

  /// No description provided for @seventhdayadventist.
  ///
  /// In en, this message translates to:
  /// **'SEVENTH-DAY ADVENTIST'**
  String get seventhdayadventist;

  /// No description provided for @seychelles.
  ///
  /// In en, this message translates to:
  /// **'Seychelles'**
  String get seychelles;

  /// No description provided for @shafi.
  ///
  /// In en, this message translates to:
  /// **'SHAFI'**
  String get shafi;

  /// No description provided for @shaiksheikh.
  ///
  /// In en, this message translates to:
  /// **'SHAIK/ SHEIKH'**
  String get shaiksheikh;

  /// No description provided for @sharetowhatsapp.
  ///
  /// In en, this message translates to:
  /// **'Share to Whatsapp'**
  String get sharetowhatsapp;

  /// No description provided for @shareyoursuccessstory.
  ///
  /// In en, this message translates to:
  /// **'Share Your Success Story'**
  String get shareyoursuccessstory;

  /// No description provided for @shatatarakasadayamsatabishek.
  ///
  /// In en, this message translates to:
  /// **'Shatataraka/Sadayam/Satabishek'**
  String get shatatarakasadayamsatabishek;

  /// No description provided for @sheikh.
  ///
  /// In en, this message translates to:
  /// **'SHEIKH'**
  String get sheikh;

  /// No description provided for @shetty.
  ///
  /// In en, this message translates to:
  /// **'Shetty'**
  String get shetty;

  /// No description provided for @shia.
  ///
  /// In en, this message translates to:
  /// **'SHIA'**
  String get shia;

  /// No description provided for @shimpi.
  ///
  /// In en, this message translates to:
  /// **'Shimpi'**
  String get shimpi;

  /// No description provided for @shopping.
  ///
  /// In en, this message translates to:
  /// **'SHOPPING'**
  String get shopping;

  /// No description provided for @showmobilenumberonlytopaidmembersfrommycommunity.
  ///
  /// In en, this message translates to:
  /// **'Show mobile number only to paid members from my community'**
  String get showmobilenumberonlytopaidmembersfrommycommunity;

  /// No description provided for @showmobilenumbertopaidmembers.
  ///
  /// In en, this message translates to:
  /// **'Show mobile number to paid members'**
  String get showmobilenumbertopaidmembers;

  /// No description provided for @showmobilenumbertopaidmemberswhomihavecontacedresponded.
  ///
  /// In en, this message translates to:
  /// **'Show mobile number to paid members whom i have contaced/ responded'**
  String get showmobilenumbertopaidmemberswhomihavecontacedresponded;

  /// No description provided for @showmobilenumbertopaidmemberswhomihavecontactedresponded.
  ///
  /// In en, this message translates to:
  /// **'Show mobile number to paid members whom i have contacted/ responded'**
  String get showmobilenumbertopaidmemberswhomihavecontactedresponded;

  /// No description provided for @showmyhoroscopetopaidmemberswhomihavecontacedresponded.
  ///
  /// In en, this message translates to:
  /// **'Show My Horoscope to paid members whom i have contaced/ responded'**
  String get showmyhoroscopetopaidmemberswhomihavecontacedresponded;

  /// No description provided for @showmyhoroscopetopaidmemberswhomihavecontactedresponded.
  ///
  /// In en, this message translates to:
  /// **'Show My Horoscope to paid members whom i have contacted/ responded'**
  String get showmyhoroscopetopaidmemberswhomihavecontactedresponded;

  /// No description provided for @showpassword.
  ///
  /// In en, this message translates to:
  /// **'Show Password'**
  String get showpassword;

  /// No description provided for @shravanthiruvonam.
  ///
  /// In en, this message translates to:
  /// **'Shravan/Thiruvonam'**
  String get shravanthiruvonam;

  /// No description provided for @siblings.
  ///
  /// In en, this message translates to:
  /// **'Siblings'**
  String get siblings;

  /// No description provided for @siddipet.
  ///
  /// In en, this message translates to:
  /// **'SIDDIPET'**
  String get siddipet;

  /// No description provided for @siddiqui.
  ///
  /// In en, this message translates to:
  /// **'SIDDIQUI'**
  String get siddiqui;

  /// No description provided for @siddiyabahabshijasi.
  ///
  /// In en, this message translates to:
  /// **'SIDDI / YABA / HABSHI / JASI'**
  String get siddiyabahabshijasi;

  /// No description provided for @siddula.
  ///
  /// In en, this message translates to:
  /// **'SIDDULA'**
  String get siddula;

  /// No description provided for @sierraleone.
  ///
  /// In en, this message translates to:
  /// **'Sierra Leone'**
  String get sierraleone;

  /// No description provided for @sikkim.
  ///
  /// In en, this message translates to:
  /// **'SIKKIM'**
  String get sikkim;

  /// No description provided for @sikligarsaikilgar.
  ///
  /// In en, this message translates to:
  /// **'SIKLIGAR/ SAIKILGAR'**
  String get sikligarsaikilgar;

  /// No description provided for @sindhihyderabadi.
  ///
  /// In en, this message translates to:
  /// **'SindhiHyderabadi'**
  String get sindhihyderabadi;

  /// No description provided for @sindholluchindollu.
  ///
  /// In en, this message translates to:
  /// **'SINDHOLLU / CHINDOLLU'**
  String get sindholluchindollu;

  /// No description provided for @singalisingamvallu.
  ///
  /// In en, this message translates to:
  /// **'SINGALI / SINGAMVALLU'**
  String get singalisingamvallu;

  /// No description provided for @singapore.
  ///
  /// In en, this message translates to:
  /// **'Singapore'**
  String get singapore;

  /// No description provided for @sistakaranampatnaik.
  ///
  /// In en, this message translates to:
  /// **'SISTAKARANAM / PATNAIK'**
  String get sistakaranampatnaik;

  /// No description provided for @sister.
  ///
  /// In en, this message translates to:
  /// **'Sister'**
  String get sister;

  /// No description provided for @sisters.
  ///
  /// In en, this message translates to:
  /// **'Sisters'**
  String get sisters;

  /// No description provided for @skiplogin.
  ///
  /// In en, this message translates to:
  /// **'Skip Login'**
  String get skiplogin;

  /// No description provided for @slim.
  ///
  /// In en, this message translates to:
  /// **'SLIM'**
  String get slim;

  /// No description provided for @slovakia.
  ///
  /// In en, this message translates to:
  /// **'Slovakia'**
  String get slovakia;

  /// No description provided for @slovenia.
  ///
  /// In en, this message translates to:
  /// **'Slovenia'**
  String get slovenia;

  /// No description provided for @smoke.
  ///
  /// In en, this message translates to:
  /// **'Smoke'**
  String get smoke;

  /// No description provided for @socialmediaaccountsinfo.
  ///
  /// In en, this message translates to:
  /// **'Social Media Accounts Info'**
  String get socialmediaaccountsinfo;

  /// No description provided for @socialworker.
  ///
  /// In en, this message translates to:
  /// **'SOCIAL WORKER'**
  String get socialworker;

  /// No description provided for @socialworkerngo.
  ///
  /// In en, this message translates to:
  /// **'SOCIAL WORKER/NGO'**
  String get socialworkerngo;

  /// No description provided for @socioreligiousbackground.
  ///
  /// In en, this message translates to:
  /// **'Socio - Religious Background'**
  String get socioreligiousbackground;

  /// No description provided for @socioreligiousinformation.
  ///
  /// In en, this message translates to:
  /// **'Socio - Religious information'**
  String get socioreligiousinformation;

  /// No description provided for @socioreligiouslocationinfo.
  ///
  /// In en, this message translates to:
  /// **'Socio-Religious & Location Info'**
  String get socioreligiouslocationinfo;

  /// No description provided for @softwareconsultant.
  ///
  /// In en, this message translates to:
  /// **'SOFTWARE CONSULTANT'**
  String get softwareconsultant;

  /// No description provided for @softwaredeveloperprogrammer.
  ///
  /// In en, this message translates to:
  /// **'SOFTWARE DEVELOPER/PROGRAMMER'**
  String get softwaredeveloperprogrammer;

  /// No description provided for @solomonislands.
  ///
  /// In en, this message translates to:
  /// **'Solomon Islands'**
  String get solomonislands;

  /// No description provided for @somajiguda.
  ///
  /// In en, this message translates to:
  /// **'Somajiguda'**
  String get somajiguda;

  /// No description provided for @somalia.
  ///
  /// In en, this message translates to:
  /// **'Somalia'**
  String get somalia;

  /// No description provided for @sonar.
  ///
  /// In en, this message translates to:
  /// **'Sonar'**
  String get sonar;

  /// No description provided for @sondisundi.
  ///
  /// In en, this message translates to:
  /// **'SONDI / SUNDI'**
  String get sondisundi;

  /// No description provided for @soni.
  ///
  /// In en, this message translates to:
  /// **'Soni'**
  String get soni;

  /// No description provided for @southafrica.
  ///
  /// In en, this message translates to:
  /// **'South Africa'**
  String get southafrica;

  /// No description provided for @spain.
  ///
  /// In en, this message translates to:
  /// **'Spain'**
  String get spain;

  /// No description provided for @spanish.
  ///
  /// In en, this message translates to:
  /// **'SPANISH'**
  String get spanish;

  /// No description provided for @specialization.
  ///
  /// In en, this message translates to:
  /// **'Specialization'**
  String get specialization;

  /// No description provided for @sports.
  ///
  /// In en, this message translates to:
  /// **'SPORTS'**
  String get sports;

  /// No description provided for @sportsperson.
  ///
  /// In en, this message translates to:
  /// **'SPORTS PERSON'**
  String get sportsperson;

  /// No description provided for @spsrnellore.
  ///
  /// In en, this message translates to:
  /// **'SPSR NELLORE'**
  String get spsrnellore;

  /// No description provided for @sribalaji.
  ///
  /// In en, this message translates to:
  /// **'SRI BALAJI'**
  String get sribalaji;

  /// No description provided for @srikakulam.
  ///
  /// In en, this message translates to:
  /// **'SRIKAKULAM'**
  String get srikakulam;

  /// No description provided for @srilanka.
  ///
  /// In en, this message translates to:
  /// **'SriLanka'**
  String get srilanka;

  /// No description provided for @srisatyasai.
  ///
  /// In en, this message translates to:
  /// **'SRI SATYASAI'**
  String get srisatyasai;

  /// No description provided for @srisayana.
  ///
  /// In en, this message translates to:
  /// **'Srisayana'**
  String get srisayana;

  /// No description provided for @sschighschool.
  ///
  /// In en, this message translates to:
  /// **'SSC / HIGH SCHOOL'**
  String get sschighschool;

  /// No description provided for @st.
  ///
  /// In en, this message translates to:
  /// **'ST'**
  String get st;

  /// No description provided for @star.
  ///
  /// In en, this message translates to:
  /// **'Star'**
  String get star;

  /// No description provided for @state.
  ///
  /// In en, this message translates to:
  /// **'State'**
  String get state;

  /// No description provided for @stateofresidence.
  ///
  /// In en, this message translates to:
  /// **'State of Residence'**
  String get stateofresidence;

  /// No description provided for @sthelena.
  ///
  /// In en, this message translates to:
  /// **'St.Helena'**
  String get sthelena;

  /// No description provided for @stkittsandnevis.
  ///
  /// In en, this message translates to:
  /// **'St.Kitts and Nevis'**
  String get stkittsandnevis;

  /// No description provided for @stlucia.
  ///
  /// In en, this message translates to:
  /// **'St.Lucia'**
  String get stlucia;

  /// No description provided for @stpierreandmiquelon.
  ///
  /// In en, this message translates to:
  /// **'St.Pierre and Miquelon'**
  String get stpierreandmiquelon;

  /// No description provided for @student.
  ///
  /// In en, this message translates to:
  /// **'STUDENT'**
  String get student;

  /// No description provided for @studentvisa.
  ///
  /// In en, this message translates to:
  /// **'STUDENT VISA'**
  String get studentvisa;

  /// No description provided for @stvincentgrenadines.
  ///
  /// In en, this message translates to:
  /// **'St.Vincent & Grenadines'**
  String get stvincentgrenadines;

  /// No description provided for @subcaste.
  ///
  /// In en, this message translates to:
  /// **'Sub-caste'**
  String get subcaste;

  /// No description provided for @subhasankalpam.
  ///
  /// In en, this message translates to:
  /// **'Subha Sankalpam'**
  String get subhasankalpam;

  /// No description provided for @subhasankalpamnew.
  ///
  /// In en, this message translates to:
  /// **'Subha\nKalyanam'**
  String get subhasankalpamnew;

  /// No description provided for @submit.
  ///
  /// In en, this message translates to:
  /// **'Submit'**
  String get submit;

  /// No description provided for @subscribetopellipandiriblognote.
  ///
  /// In en, this message translates to:
  /// **'Subscribe to Pellipandiri Blog, so that we will notify you whenever our new stories are published'**
  String get subscribetopellipandiriblognote;

  /// No description provided for @subsect.
  ///
  /// In en, this message translates to:
  /// **'Subsect'**
  String get subsect;

  /// No description provided for @successstories.
  ///
  /// In en, this message translates to:
  /// **'Success Stories'**
  String get successstories;

  /// No description provided for @successstory.
  ///
  /// In en, this message translates to:
  /// **'Success Story'**
  String get successstory;

  /// No description provided for @sudan.
  ///
  /// In en, this message translates to:
  /// **'Sudan'**
  String get sudan;

  /// No description provided for @suitablematches.
  ///
  /// In en, this message translates to:
  /// **'Suitable Matches'**
  String get suitablematches;

  /// No description provided for @sunni.
  ///
  /// In en, this message translates to:
  /// **'SUNNI'**
  String get sunni;

  /// No description provided for @supervisor.
  ///
  /// In en, this message translates to:
  /// **'SUPERVISOR'**
  String get supervisor;

  /// No description provided for @surabhinatakalavallu.
  ///
  /// In en, this message translates to:
  /// **'SURABHI NATAKALAVALLU'**
  String get surabhinatakalavallu;

  /// No description provided for @suriname.
  ///
  /// In en, this message translates to:
  /// **'Suriname'**
  String get suriname;

  /// No description provided for @suryabalijakalavanthulaganika.
  ///
  /// In en, this message translates to:
  /// **'SURYA BALIJA / KALAVANTHULA / GANIKA'**
  String get suryabalijakalavanthulaganika;

  /// No description provided for @suryapet.
  ///
  /// In en, this message translates to:
  /// **'SURYAPET'**
  String get suryapet;

  /// No description provided for @swakulasali.
  ///
  /// In en, this message translates to:
  /// **'SWAKULASALI'**
  String get swakulasali;

  /// No description provided for @swatichothi.
  ///
  /// In en, this message translates to:
  /// **'Swati/Chothi'**
  String get swatichothi;

  /// No description provided for @swaziland.
  ///
  /// In en, this message translates to:
  /// **'Swaziland'**
  String get swaziland;

  /// No description provided for @sweden.
  ///
  /// In en, this message translates to:
  /// **'Sweden'**
  String get sweden;

  /// No description provided for @switzerland.
  ///
  /// In en, this message translates to:
  /// **'Switzerland'**
  String get switzerland;

  /// No description provided for @syed.
  ///
  /// In en, this message translates to:
  /// **'SYED'**
  String get syed;

  /// No description provided for @syedsayyed.
  ///
  /// In en, this message translates to:
  /// **'SYED / SAYYED'**
  String get syedsayyed;

  /// No description provided for @syria.
  ///
  /// In en, this message translates to:
  /// **'Syria'**
  String get syria;

  /// No description provided for @syriancatholic.
  ///
  /// In en, this message translates to:
  /// **'SYRIAN CATHOLIC'**
  String get syriancatholic;

  /// No description provided for @syrianjacobite.
  ///
  /// In en, this message translates to:
  /// **'SyrianJacobite'**
  String get syrianjacobite;

  /// No description provided for @syrianorthodox.
  ///
  /// In en, this message translates to:
  /// **'SyrianOrthodox'**
  String get syrianorthodox;

  /// No description provided for @syromalabar.
  ///
  /// In en, this message translates to:
  /// **'SYRO MALABAR'**
  String get syromalabar;

  /// No description provided for @tailor.
  ///
  /// In en, this message translates to:
  /// **'TAILOR'**
  String get tailor;

  /// No description provided for @taiwan.
  ///
  /// In en, this message translates to:
  /// **'Taiwan'**
  String get taiwan;

  /// No description provided for @tajikistan.
  ///
  /// In en, this message translates to:
  /// **'Tajikistan'**
  String get tajikistan;

  /// No description provided for @talayari.
  ///
  /// In en, this message translates to:
  /// **'TALAYARI'**
  String get talayari;

  /// No description provided for @tamboli.
  ///
  /// In en, this message translates to:
  /// **'Tamboli'**
  String get tamboli;

  /// No description provided for @tamil.
  ///
  /// In en, this message translates to:
  /// **'TAMIL'**
  String get tamil;

  /// No description provided for @tamilnadu.
  ///
  /// In en, this message translates to:
  /// **'TAMIL NADU'**
  String get tamilnadu;

  /// No description provided for @tammali.
  ///
  /// In en, this message translates to:
  /// **'TAMMALI'**
  String get tammali;

  /// No description provided for @tantubai.
  ///
  /// In en, this message translates to:
  /// **'Tantubai'**
  String get tantubai;

  /// No description provided for @tanzania.
  ///
  /// In en, this message translates to:
  /// **'Tanzania'**
  String get tanzania;

  /// No description provided for @taurus.
  ///
  /// In en, this message translates to:
  /// **'Taurus'**
  String get taurus;

  /// No description provided for @teacher.
  ///
  /// In en, this message translates to:
  /// **'TEACHER'**
  String get teacher;

  /// No description provided for @technician.
  ///
  /// In en, this message translates to:
  /// **'TECHNICIAN'**
  String get technician;

  /// No description provided for @telaga.
  ///
  /// In en, this message translates to:
  /// **'Telaga'**
  String get telaga;

  /// No description provided for @telangana.
  ///
  /// In en, this message translates to:
  /// **'TELANGANA'**
  String get telangana;

  /// No description provided for @teli.
  ///
  /// In en, this message translates to:
  /// **'Teli'**
  String get teli;

  /// No description provided for @telikula.
  ///
  /// In en, this message translates to:
  /// **'TELIKULA'**
  String get telikula;

  /// No description provided for @tellssomefalsestoriesandasksyoutogetmarriedquickly.
  ///
  /// In en, this message translates to:
  /// **'Tells some false stories and asks you to get married quickly'**
  String get tellssomefalsestoriesandasksyoutogetmarriedquickly;

  /// No description provided for @telugu.
  ///
  /// In en, this message translates to:
  /// **'Telugu'**
  String get telugu;

  /// No description provided for @temporaryvisa.
  ///
  /// In en, this message translates to:
  /// **'TEMPORARY VISA'**
  String get temporaryvisa;

  /// No description provided for @tenugollu.
  ///
  /// In en, this message translates to:
  /// **'Tenugollu'**
  String get tenugollu;

  /// No description provided for @termsandconditions.
  ///
  /// In en, this message translates to:
  /// **'Terms and Conditions'**
  String get termsandconditions;

  /// No description provided for @termsconditions.
  ///
  /// In en, this message translates to:
  /// **'Terms & Conditions'**
  String get termsconditions;

  /// No description provided for @thailand.
  ///
  /// In en, this message translates to:
  /// **'Thailand'**
  String get thailand;

  /// No description provided for @thakkar.
  ///
  /// In en, this message translates to:
  /// **'Thakkar'**
  String get thakkar;

  /// No description provided for @thakur.
  ///
  /// In en, this message translates to:
  /// **'Thakur'**
  String get thakur;

  /// No description provided for @thememberiscautionedaboutsomeofthepossiblefraudulentactivities.
  ///
  /// In en, this message translates to:
  /// **'The member is cautioned about some of the possible fraudulent activities:'**
  String get thememberiscautionedaboutsomeofthepossiblefraudulentactivities;

  /// No description provided for @theministryofhomeaffairstip.
  ///
  /// In en, this message translates to:
  /// **'The Ministry of Home Affairs has also adviced the users to report such incidents on its dedicated Cyber Crime Portal'**
  String get theministryofhomeaffairstip;

  /// No description provided for @thigala.
  ///
  /// In en, this message translates to:
  /// **'Thigala'**
  String get thigala;

  /// No description provided for @thissectionhassomeautofilleddetailsforbetteruserexperiencestillyoucanmakemodificationsonyourownchoice.
  ///
  /// In en, this message translates to:
  /// **'This section has some auto filled details for better user experience. Still you can make modifications on your own choice'**
  String
      get thissectionhassomeautofilleddetailsforbetteruserexperiencestillyoucanmakemodificationsonyourownchoice;

  /// No description provided for @thiyya.
  ///
  /// In en, this message translates to:
  /// **'Thiyya'**
  String get thiyya;

  /// No description provided for @thogatasali.
  ///
  /// In en, this message translates to:
  /// **'Thogata Sali'**
  String get thogatasali;

  /// No description provided for @thogataveerakshatriya.
  ///
  /// In en, this message translates to:
  /// **'Thogata Veerakshatriya'**
  String get thogataveerakshatriya;

  /// No description provided for @thogataveerakshatriyathogata.
  ///
  /// In en, this message translates to:
  /// **'THOGATA / VEERAKSHATRIYA THOGATA'**
  String get thogataveerakshatriyathogata;

  /// No description provided for @timeofbirth.
  ///
  /// In en, this message translates to:
  /// **'Time of Birth'**
  String get timeofbirth;

  /// No description provided for @tirupati.
  ///
  /// In en, this message translates to:
  /// **'Tirupati'**
  String get tirupati;

  /// No description provided for @to.
  ///
  /// In en, this message translates to:
  /// **'To'**
  String get to;

  /// No description provided for @togo.
  ///
  /// In en, this message translates to:
  /// **'Togo'**
  String get togo;

  /// No description provided for @tohideyourprofile.
  ///
  /// In en, this message translates to:
  /// **'To Hide your Profile'**
  String get tohideyourprofile;

  /// No description provided for @tokelau.
  ///
  /// In en, this message translates to:
  /// **'Tokelau'**
  String get tokelau;

  /// No description provided for @tolagari.
  ///
  /// In en, this message translates to:
  /// **'TOLAGARI'**
  String get tolagari;

  /// No description provided for @tonga.
  ///
  /// In en, this message translates to:
  /// **'Tonga'**
  String get tonga;

  /// No description provided for @topermanentlydeleteyourprofile.
  ///
  /// In en, this message translates to:
  /// **'To Permanently Delete Your Profile'**
  String get topermanentlydeleteyourprofile;

  /// No description provided for @toponsearch.
  ///
  /// In en, this message translates to:
  /// **'Top on Search'**
  String get toponsearch;

  /// No description provided for @toregisterforourevents.
  ///
  /// In en, this message translates to:
  /// **'To Register For Our Events'**
  String get toregisterforourevents;

  /// No description provided for @totalworkexperience.
  ///
  /// In en, this message translates to:
  /// **'Total Work Experience'**
  String get totalworkexperience;

  /// No description provided for @tounhideyourprofile.
  ///
  /// In en, this message translates to:
  /// **'To Unhide your Profile'**
  String get tounhideyourprofile;

  /// No description provided for @tradeschool.
  ///
  /// In en, this message translates to:
  /// **'TRADE SCHOOL'**
  String get tradeschool;

  /// No description provided for @trainingprofessional.
  ///
  /// In en, this message translates to:
  /// **'TRAINING PROFESSIONAL'**
  String get trainingprofessional;

  /// No description provided for @transportationprofessional.
  ///
  /// In en, this message translates to:
  /// **'TRANSPORTATION PROFESSIONAL'**
  String get transportationprofessional;

  /// No description provided for @travelling.
  ///
  /// In en, this message translates to:
  /// **'TRAVELLING'**
  String get travelling;

  /// No description provided for @travelmanagement.
  ///
  /// In en, this message translates to:
  /// **'TRAVEL MANAGEMENT'**
  String get travelmanagement;

  /// No description provided for @trinidadandtobago.
  ///
  /// In en, this message translates to:
  /// **'Trinidad and Tobago'**
  String get trinidadandtobago;

  /// No description provided for @tripura.
  ///
  /// In en, this message translates to:
  /// **'TRIPURA'**
  String get tripura;

  /// No description provided for @trytofillallthedetailsitwillevaluateyourprofileinfindingthe.
  ///
  /// In en, this message translates to:
  /// **'Try to fill all the details. It will evaluate your profile in finding the'**
  String get trytofillallthedetailsitwillevaluateyourprofileinfindingthe;

  /// No description provided for @trytofillallthedetailsitwillevaluteyourprofile.
  ///
  /// In en, this message translates to:
  /// **'Try to fill all the details. It will evaluate your profile in finding the better matches'**
  String get trytofillallthedetailsitwillevaluteyourprofile;

  /// No description provided for @tunisia.
  ///
  /// In en, this message translates to:
  /// **'Tunisia'**
  String get tunisia;

  /// No description provided for @turkey.
  ///
  /// In en, this message translates to:
  /// **'Turkey'**
  String get turkey;

  /// No description provided for @turkmenistan.
  ///
  /// In en, this message translates to:
  /// **'Turkmenistan'**
  String get turkmenistan;

  /// No description provided for @turksandcaicos.
  ///
  /// In en, this message translates to:
  /// **'Turks and Caicos'**
  String get turksandcaicos;

  /// No description provided for @turupukapus.
  ///
  /// In en, this message translates to:
  /// **'TURUPUKAPUS'**
  String get turupukapus;

  /// No description provided for @tuvalu.
  ///
  /// In en, this message translates to:
  /// **'Tuvalu'**
  String get tuvalu;

  /// No description provided for @typeofdisability.
  ///
  /// In en, this message translates to:
  /// **'Type of Disability'**
  String get typeofdisability;

  /// No description provided for @typeofdisabilty.
  ///
  /// In en, this message translates to:
  /// **'Type Of Disabilty'**
  String get typeofdisabilty;

  /// No description provided for @uganda.
  ///
  /// In en, this message translates to:
  /// **'Uganda'**
  String get uganda;

  /// No description provided for @ukraine.
  ///
  /// In en, this message translates to:
  /// **'Ukraine'**
  String get ukraine;

  /// No description provided for @unblock.
  ///
  /// In en, this message translates to:
  /// **'Unblock'**
  String get unblock;

  /// No description provided for @uncleaunty.
  ///
  /// In en, this message translates to:
  /// **'Uncle/Aunty'**
  String get uncleaunty;

  /// No description provided for @unitedarabemirates.
  ///
  /// In en, this message translates to:
  /// **'United Arab Emirates'**
  String get unitedarabemirates;

  /// No description provided for @unitedkingdom.
  ///
  /// In en, this message translates to:
  /// **'United Kingdom'**
  String get unitedkingdom;

  /// No description provided for @unlock.
  ///
  /// In en, this message translates to:
  /// **'Unlock'**
  String get unlock;

  /// No description provided for @unlockedprofiles.
  ///
  /// In en, this message translates to:
  /// **'Unlocked Profiles'**
  String get unlockedprofiles;

  /// No description provided for @unmarried.
  ///
  /// In en, this message translates to:
  /// **'Unmarried'**
  String get unmarried;

  /// No description provided for @unspecified.
  ///
  /// In en, this message translates to:
  /// **'Unspecified'**
  String get unspecified;

  /// No description provided for @update.
  ///
  /// In en, this message translates to:
  /// **'Update'**
  String get update;

  /// No description provided for @updatedsuccessfully.
  ///
  /// In en, this message translates to:
  /// **'updated successfully'**
  String get updatedsuccessfully;

  /// No description provided for @updatephonenumber.
  ///
  /// In en, this message translates to:
  /// **'Update Phone Number'**
  String get updatephonenumber;

  /// No description provided for @updateprofile.
  ///
  /// In en, this message translates to:
  /// **'Update Profile'**
  String get updateprofile;

  /// No description provided for @upgrade.
  ///
  /// In en, this message translates to:
  /// **'Upgrade'**
  String get upgrade;

  /// No description provided for @upgradebuynow.
  ///
  /// In en, this message translates to:
  /// **'Upgrade/Buy Now'**
  String get upgradebuynow;

  /// No description provided for @upgradetopackagesforbetterbenefits.
  ///
  /// In en, this message translates to:
  /// **'Upgrade to Packages for better benefits'**
  String get upgradetopackagesforbetterbenefits;

  /// No description provided for @upgradetopaidmembership.
  ///
  /// In en, this message translates to:
  /// **'Upgrade to Paid Membership'**
  String get upgradetopaidmembership;

  /// No description provided for @upgradetopaidmembershipforbetterfeaturesandbenefits.
  ///
  /// In en, this message translates to:
  /// **'Upgrade to paid membership for better features and benefits.'**
  String get upgradetopaidmembershipforbetterfeaturesandbenefits;

  /// No description provided for @upload.
  ///
  /// In en, this message translates to:
  /// **'Upload'**
  String get upload;

  /// No description provided for @uploadanderifydocuments.
  ///
  /// In en, this message translates to:
  /// **'Upload /Verify Documents'**
  String get uploadanderifydocuments;

  /// No description provided for @uploadaphotowhichshowsyourcompletepersonality.
  ///
  /// In en, this message translates to:
  /// **'Upload a photo which shows your complete personality.'**
  String get uploadaphotowhichshowsyourcompletepersonality;

  /// No description provided for @uploadbridegroomphoto.
  ///
  /// In en, this message translates to:
  /// **'Upload Bride / Groom Photo'**
  String get uploadbridegroomphoto;

  /// No description provided for @uploadedithoroscope.
  ///
  /// In en, this message translates to:
  /// **'Upload / Edit Horoscope'**
  String get uploadedithoroscope;

  /// No description provided for @uploadeditidproof.
  ///
  /// In en, this message translates to:
  /// **'Upload / Edit ID Proof'**
  String get uploadeditidproof;

  /// No description provided for @uploadeditphotos.
  ///
  /// In en, this message translates to:
  /// **'Upload / Edit Photos'**
  String get uploadeditphotos;

  /// No description provided for @uploadidproofpopupnote.
  ///
  /// In en, this message translates to:
  /// **'Uploading Government Identity proof documents will bring you an verified account badge to get connected with trusted and genuine matches.'**
  String get uploadidproofpopupnote;

  /// No description provided for @uploadidproofs.
  ///
  /// In en, this message translates to:
  /// **'Upload ID Proofs'**
  String get uploadidproofs;

  /// No description provided for @uploadimagesdontsnotes.
  ///
  /// In en, this message translates to:
  /// **' 1. Don\'t upload edited pictures(Beauty App pictures). \n 2. Don\'t upload cropped/blur/Dark photos. \n 3. Don\'t upload Pictures with sunglasses, caps. \n 4. Don\'t upload photos which has a specific side of your face or not facing the camera at all or hidden behind your hair. \n 5. Don\'t upload old/group/childhood photograph.'**
  String get uploadimagesdontsnotes;

  /// No description provided for @uploadimagesdosnotes.
  ///
  /// In en, this message translates to:
  /// **'1. Upload the latest / recent photos. \n 2. Upload a photo which shows your complete personality. \n 3. Upload multiple photos with close ups as well as from a distant angle. \n 4.Upload with higher resolution with proper background. '**
  String get uploadimagesdosnotes;

  /// No description provided for @uploadmaximiumof3picswhichcoversheadtotoecloseupviewandfamilypictures.
  ///
  /// In en, this message translates to:
  /// **'Upload maximium Of 3 pics which covers head to toe, close up view and family pictures.'**
  String
      get uploadmaximiumof3picswhichcoversheadtotoecloseupviewandfamilypictures;

  /// No description provided for @uploadmultiplephotoswithcloseupsaswellasfromadistantangle.
  ///
  /// In en, this message translates to:
  /// **'Upload multiple photos with close ups as well as from a distant angle.'**
  String get uploadmultiplephotoswithcloseupsaswellasfromadistantangle;

  /// No description provided for @uploadphoto.
  ///
  /// In en, this message translates to:
  /// **'Upload Photo'**
  String get uploadphoto;

  /// No description provided for @uploadphotopopupnote.
  ///
  /// In en, this message translates to:
  /// **'First Impression is the last impression. So, upload your impressive profile photos and get more responses and request matches'**
  String get uploadphotopopupnote;

  /// No description provided for @uploadsuccessstory.
  ///
  /// In en, this message translates to:
  /// **'Upload Success Story'**
  String get uploadsuccessstory;

  /// No description provided for @uploadthelatestrecentphotos.
  ///
  /// In en, this message translates to:
  /// **'Upload the latest / recent photos.'**
  String get uploadthelatestrecentphotos;

  /// No description provided for @uploadwithhigherresolution.
  ///
  /// In en, this message translates to:
  /// **'Upload with higher resolution.'**
  String get uploadwithhigherresolution;

  /// No description provided for @uploadwithhigherresolutionwithproperbackground.
  ///
  /// In en, this message translates to:
  /// **'Upload with higher resolution with proper background.'**
  String get uploadwithhigherresolutionwithproperbackground;

  /// No description provided for @upparasagara.
  ///
  /// In en, this message translates to:
  /// **'UPPARA / SAGARA'**
  String get upparasagara;

  /// No description provided for @urdu.
  ///
  /// In en, this message translates to:
  /// **'Urdu'**
  String get urdu;

  /// No description provided for @uruguay.
  ///
  /// In en, this message translates to:
  /// **'Uruguay'**
  String get uruguay;

  /// No description provided for @usa.
  ///
  /// In en, this message translates to:
  /// **'USA'**
  String get usa;

  /// No description provided for @usd.
  ///
  /// In en, this message translates to:
  /// **'USD'**
  String get usd;

  /// No description provided for @usercanscreensearchtheprofilesontheirown.
  ///
  /// In en, this message translates to:
  /// **'User can screen & search the profiles on their own.'**
  String get usercanscreensearchtheprofilesontheirown;

  /// No description provided for @userneedtoscreensearchtheprofilesontheirown.
  ///
  /// In en, this message translates to:
  /// **'User need to screen & search the profiles on their own.'**
  String get userneedtoscreensearchtheprofilesontheirown;

  /// No description provided for @userneedtouploaddocuments.
  ///
  /// In en, this message translates to:
  /// **'(User need to upload Documents)'**
  String get userneedtouploaddocuments;

  /// No description provided for @usuallycallsfromdifferentphonenumbers.
  ///
  /// In en, this message translates to:
  /// **'Usually calls from different phone numbers'**
  String get usuallycallsfromdifferentphonenumbers;

  /// No description provided for @uttarabadrapadauthratadhi.
  ///
  /// In en, this message translates to:
  /// **'Uttarabadrapada/Uthratadhi'**
  String get uttarabadrapadauthratadhi;

  /// No description provided for @uttaranchal.
  ///
  /// In en, this message translates to:
  /// **'UTTARANCHAL'**
  String get uttaranchal;

  /// No description provided for @uttarapalguniuthram.
  ///
  /// In en, this message translates to:
  /// **'Uttarapalguni/Uthram'**
  String get uttarapalguniuthram;

  /// No description provided for @uttarashadauthradam.
  ///
  /// In en, this message translates to:
  /// **'Uttarashada/Uthradam'**
  String get uttarashadauthradam;

  /// No description provided for @uttarpradesh.
  ///
  /// In en, this message translates to:
  /// **'UTTAR PRADESH'**
  String get uttarpradesh;

  /// No description provided for @uzbekistan.
  ///
  /// In en, this message translates to:
  /// **'Uzbekistan'**
  String get uzbekistan;

  /// No description provided for @vadabalija.
  ///
  /// In en, this message translates to:
  /// **'VADABALIJA'**
  String get vadabalija;

  /// No description provided for @vaddelu.
  ///
  /// In en, this message translates to:
  /// **'Vaddelu'**
  String get vaddelu;

  /// No description provided for @vaddera_oddevaddabhovivadiyaraj.
  ///
  /// In en, this message translates to:
  /// **'VADDERA (ODDE, VADDABHOVI, VADIYARAJ)'**
  String get vaddera_oddevaddabhovivadiyaraj;

  /// No description provided for @vadla.
  ///
  /// In en, this message translates to:
  /// **'Vadla'**
  String get vadla;

  /// No description provided for @vadra.
  ///
  /// In en, this message translates to:
  /// **'Vadra'**
  String get vadra;

  /// No description provided for @vadrangivadlavadra.
  ///
  /// In en, this message translates to:
  /// **'VADRANGI / VADLA / VADRA'**
  String get vadrangivadlavadra;

  /// No description provided for @vaish.
  ///
  /// In en, this message translates to:
  /// **'Vaish'**
  String get vaish;

  /// No description provided for @vaishnava.
  ///
  /// In en, this message translates to:
  /// **'Vaishnava'**
  String get vaishnava;

  /// No description provided for @vaishya.
  ///
  /// In en, this message translates to:
  /// **'Vaishya'**
  String get vaishya;

  /// No description provided for @vaishyavani.
  ///
  /// In en, this message translates to:
  /// **'VaishyaVani'**
  String get vaishyavani;

  /// No description provided for @valluvan.
  ///
  /// In en, this message translates to:
  /// **'VALLUVAN'**
  String get valluvan;

  /// No description provided for @valmiki_scheduledareasofuttaraandhra.
  ///
  /// In en, this message translates to:
  /// **'VALMIKI (SCHEDULED AREAS OF UTTARA ANDHRA)'**
  String get valmiki_scheduledareasofuttaraandhra;

  /// No description provided for @vamsharajpitchiguntla.
  ///
  /// In en, this message translates to:
  /// **'VAMSHARAJ / PITCHIGUNTLA'**
  String get vamsharajpitchiguntla;

  /// No description provided for @vaniya.
  ///
  /// In en, this message translates to:
  /// **'Vaniya'**
  String get vaniya;

  /// No description provided for @vanjara.
  ///
  /// In en, this message translates to:
  /// **'VANJARA'**
  String get vanjara;

  /// No description provided for @vanjari.
  ///
  /// In en, this message translates to:
  /// **'Vanjari'**
  String get vanjari;

  /// No description provided for @vankar.
  ///
  /// In en, this message translates to:
  /// **'Vankar'**
  String get vankar;

  /// No description provided for @vannar.
  ///
  /// In en, this message translates to:
  /// **'Vannar'**
  String get vannar;

  /// No description provided for @vannereddy.
  ///
  /// In en, this message translates to:
  /// **'Vannereddy'**
  String get vannereddy;

  /// No description provided for @vanniakulakshatriyar.
  ///
  /// In en, this message translates to:
  /// **'VanniaKulaKshatriyar'**
  String get vanniakulakshatriyar;

  /// No description provided for @vanniar.
  ///
  /// In en, this message translates to:
  /// **'Vanniar'**
  String get vanniar;

  /// No description provided for @vanuatu.
  ///
  /// In en, this message translates to:
  /// **'Vanuatu'**
  String get vanuatu;

  /// No description provided for @vanyakulakshatriya_vannekapuvannereddipallika.
  ///
  /// In en, this message translates to:
  /// **'VANYAKULAKSHATRIYA (VANNEKAPU, VANNEREDDI, PALLIKA'**
  String get vanyakulakshatriya_vannekapuvannereddipallika;

  /// No description provided for @varala.
  ///
  /// In en, this message translates to:
  /// **'VARALA'**
  String get varala;

  /// No description provided for @veerabhadreeya.
  ///
  /// In en, this message translates to:
  /// **'VEERABHADREEYA'**
  String get veerabhadreeya;

  /// No description provided for @veeramushti.
  ///
  /// In en, this message translates to:
  /// **'VEERAMUSHTI'**
  String get veeramushti;

  /// No description provided for @veerasaivam.
  ///
  /// In en, this message translates to:
  /// **'VeeraSaivam'**
  String get veerasaivam;

  /// No description provided for @vegan.
  ///
  /// In en, this message translates to:
  /// **'Vegan'**
  String get vegan;

  /// No description provided for @vegetarian.
  ///
  /// In en, this message translates to:
  /// **'Vegetarian'**
  String get vegetarian;

  /// No description provided for @velama.
  ///
  /// In en, this message translates to:
  /// **'VELAMA'**
  String get velama;

  /// No description provided for @vellalar.
  ///
  /// In en, this message translates to:
  /// **'Vellalar'**
  String get vellalar;

  /// No description provided for @venezuela.
  ///
  /// In en, this message translates to:
  /// **'Venezuela'**
  String get venezuela;

  /// No description provided for @verificationcode.
  ///
  /// In en, this message translates to:
  /// **'Verification Code'**
  String get verificationcode;

  /// No description provided for @verifiedbadge.
  ///
  /// In en, this message translates to:
  /// **'Verified Badge'**
  String get verifiedbadge;

  /// No description provided for @verify.
  ///
  /// In en, this message translates to:
  /// **'Verify'**
  String get verify;

  /// No description provided for @verifyactivateyourprofile.
  ///
  /// In en, this message translates to:
  /// **'Verify & Activate your profile'**
  String get verifyactivateyourprofile;

  /// No description provided for @verifybadge.
  ///
  /// In en, this message translates to:
  /// **'Verify Badge'**
  String get verifybadge;

  /// No description provided for @verifycaptcha.
  ///
  /// In en, this message translates to:
  /// **'Verify captcha'**
  String get verifycaptcha;

  /// No description provided for @verifyemailpopupnote.
  ///
  /// In en, this message translates to:
  /// **'To get login OTP, Alerts, Notifications from Eenadu Pellipandiri, Please Verify your E-mail ID.'**
  String get verifyemailpopupnote;

  /// No description provided for @verifyotp.
  ///
  /// In en, this message translates to:
  /// **'Verify OTP'**
  String get verifyotp;

  /// No description provided for @verifyyouremail.
  ///
  /// In en, this message translates to:
  /// **'Verify Your Email'**
  String get verifyyouremail;

  /// No description provided for @verifyyourfeedbackbyenteringcaptcha.
  ///
  /// In en, this message translates to:
  /// **'Verify Your Feedback by entering captcha'**
  String get verifyyourfeedbackbyenteringcaptcha;

  /// No description provided for @verifyyourprofile.
  ///
  /// In en, this message translates to:
  /// **'Verify your Profile'**
  String get verifyyourprofile;

  /// No description provided for @veryfair.
  ///
  /// In en, this message translates to:
  /// **'Very Fair'**
  String get veryfair;

  /// No description provided for @veterinarydoctor.
  ///
  /// In en, this message translates to:
  /// **'VETERINARY DOCTOR'**
  String get veterinarydoctor;

  /// No description provided for @vietnam.
  ///
  /// In en, this message translates to:
  /// **'Vietnam'**
  String get vietnam;

  /// No description provided for @viewcontactdetails.
  ///
  /// In en, this message translates to:
  /// **'View contact details'**
  String get viewcontactdetails;

  /// No description provided for @viewmorestories.
  ///
  /// In en, this message translates to:
  /// **'View More Stories'**
  String get viewmorestories;

  /// No description provided for @viewprofile.
  ///
  /// In en, this message translates to:
  /// **'View Profile'**
  String get viewprofile;

  /// No description provided for @viewyourmembershipdetailsupgradeyourpackagedetails.
  ///
  /// In en, this message translates to:
  /// **'View Your Membership Details / Upgrade your Package Details'**
  String get viewyourmembershipdetailsupgradeyourpackagedetails;

  /// No description provided for @vijayawada.
  ///
  /// In en, this message translates to:
  /// **'Vijayawada'**
  String get vijayawada;

  /// No description provided for @vikarabad.
  ///
  /// In en, this message translates to:
  /// **'VIKARABAD'**
  String get vikarabad;

  /// No description provided for @virginislands.
  ///
  /// In en, this message translates to:
  /// **'Virgin Islands'**
  String get virginislands;

  /// No description provided for @virginislands_british.
  ///
  /// In en, this message translates to:
  /// **'Virgin Islands(British)'**
  String get virginislands_british;

  /// No description provided for @virgo.
  ///
  /// In en, this message translates to:
  /// **'Virgo'**
  String get virgo;

  /// No description provided for @visakhapatnam.
  ///
  /// In en, this message translates to:
  /// **'VISAKHAPATNAM'**
  String get visakhapatnam;

  /// No description provided for @vishakavishakam.
  ///
  /// In en, this message translates to:
  /// **'Vishaka/Vishakam'**
  String get vishakavishakam;

  /// No description provided for @visibletoall.
  ///
  /// In en, this message translates to:
  /// **'Visible to All'**
  String get visibletoall;

  /// No description provided for @visibletomembersofyourchoice.
  ///
  /// In en, this message translates to:
  /// **'Visible to members of your choice'**
  String get visibletomembersofyourchoice;

  /// No description provided for @visibletomembersyouhavecontactedacceptedandtoallpaidmembers.
  ///
  /// In en, this message translates to:
  /// **'Visible to members you have contacted/accepted and to all paid members'**
  String get visibletomembersyouhavecontactedacceptedandtoallpaidmembers;

  /// No description provided for @visitpellipandiriblog.
  ///
  /// In en, this message translates to:
  /// **'Visit Pellipandiri Blog'**
  String get visitpellipandiriblog;

  /// No description provided for @viswabrahmin.
  ///
  /// In en, this message translates to:
  /// **'Viswabrahmin'**
  String get viswabrahmin;

  /// No description provided for @viswakarma.
  ///
  /// In en, this message translates to:
  /// **'VISWAKARMA'**
  String get viswakarma;

  /// No description provided for @vizianagaram.
  ///
  /// In en, this message translates to:
  /// **'VIZIANAGARAM'**
  String get vizianagaram;

  /// No description provided for @vokkaliga.
  ///
  /// In en, this message translates to:
  /// **'Vokkaliga'**
  String get vokkaliga;

  /// No description provided for @volunteer.
  ///
  /// In en, this message translates to:
  /// **'VOLUNTEER'**
  String get volunteer;

  /// No description provided for @votercard.
  ///
  /// In en, this message translates to:
  /// **'VOTER CARD'**
  String get votercard;

  /// No description provided for @vyakula.
  ///
  /// In en, this message translates to:
  /// **'VYAKULA'**
  String get vyakula;

  /// No description provided for @vysya.
  ///
  /// In en, this message translates to:
  /// **'Vysya'**
  String get vysya;

  /// No description provided for @wallisandfutuna.
  ///
  /// In en, this message translates to:
  /// **'Wallis and Futuna'**
  String get wallisandfutuna;

  /// No description provided for @wanaparthy.
  ///
  /// In en, this message translates to:
  /// **'WANAPARTHY'**
  String get wanaparthy;

  /// No description provided for @warangal.
  ///
  /// In en, this message translates to:
  /// **'Warangal'**
  String get warangal;

  /// No description provided for @warangal_rural.
  ///
  /// In en, this message translates to:
  /// **'WARANGAL (RURAL)'**
  String get warangal_rural;

  /// No description provided for @warangal_urban.
  ///
  /// In en, this message translates to:
  /// **'WARANGAL (URBAN)'**
  String get warangal_urban;

  /// No description provided for @weaver.
  ///
  /// In en, this message translates to:
  /// **'WEAVER'**
  String get weaver;

  /// No description provided for @websiteappsocialmedia.
  ///
  /// In en, this message translates to:
  /// **'Website/App/Social Media.'**
  String get websiteappsocialmedia;

  /// No description provided for @weds.
  ///
  /// In en, this message translates to:
  /// **'Weds'**
  String get weds;

  /// No description provided for @weeklymatches.
  ///
  /// In en, this message translates to:
  /// **'Weekly Matches'**
  String get weeklymatches;

  /// No description provided for @wefoundyourprofiletobeagoodmatchpleasecontactustoproceedfurther.
  ///
  /// In en, this message translates to:
  /// **'We found your profile to be a good match. Please contact us to proceed further.'**
  String get wefoundyourprofiletobeagoodmatchpleasecontactustoproceedfurther;

  /// No description provided for @weight.
  ///
  /// In en, this message translates to:
  /// **'Weight(kgs)'**
  String get weight;

  /// No description provided for @welcome.
  ///
  /// In en, this message translates to:
  /// **'Welcome'**
  String get welcome;

  /// No description provided for @welcomesyou.
  ///
  /// In en, this message translates to:
  /// **'Welcomes You'**
  String get welcomesyou;

  /// No description provided for @welookforwardtoprovideserviceforyoutofindyoursuitableandpreferredpartnerwewillalwaysdoourbesttounderstandandevaluateyourpreferenceswhichwillhelpusineffectivematchmakingdeliveryseamlessservice.
  ///
  /// In en, this message translates to:
  /// **'We look forward to provide service for you to find your suitable and preferred partner. We will always do our best to understand and evaluate your preferences, which will help us in effective matchmaking delivery seamless service.'**
  String
      get welookforwardtoprovideserviceforyoutofindyoursuitableandpreferredpartnerwewillalwaysdoourbesttounderstandandevaluateyourpreferenceswhichwillhelpusineffectivematchmakingdeliveryseamlessservice;

  /// No description provided for @weprovideverifiedbadgeforverifiedprofilestip.
  ///
  /// In en, this message translates to:
  /// **' We provide verified badge for verified profiles that have gone through a thorough double check / background check by our team in the form of cross checking mobile, mail, photos and ID Proof. If you like any such profile, ideally you can take the conversation forward. But in case you have any doubt, you can always do your own background check'**
  String get weprovideverifiedbadgeforverifiedprofilestip;

  /// No description provided for @westbengal.
  ///
  /// In en, this message translates to:
  /// **'WEST BENGAL'**
  String get westbengal;

  /// No description provided for @westgodavari.
  ///
  /// In en, this message translates to:
  /// **'WEST GODAVARI'**
  String get westgodavari;

  /// No description provided for @wewillsendyouacodetoverifyyourmobilenumber.
  ///
  /// In en, this message translates to:
  /// **'We will send you a code to verify your mobile number.'**
  String get wewillsendyouacodetoverifyyourmobilenumber;

  /// No description provided for @whatsappyourphotosdocumentsto.
  ///
  /// In en, this message translates to:
  /// **'WhatsApp your Photos/Documents to'**
  String get whatsappyourphotosdocumentsto;

  /// No description provided for @whatsappyourphotosordocumentsto.
  ///
  /// In en, this message translates to:
  /// **'WhatsApp your Photos/Documents to'**
  String get whatsappyourphotosordocumentsto;

  /// No description provided for @whatyourparentssiblingsdo.
  ///
  /// In en, this message translates to:
  /// **'What your parents & Siblings do?'**
  String get whatyourparentssiblingsdo;

  /// No description provided for @wheatish.
  ///
  /// In en, this message translates to:
  /// **'Wheatish'**
  String get wheatish;

  /// No description provided for @whyeenadupellipandiri.
  ///
  /// In en, this message translates to:
  /// **'Why Eenadu Pellipandiri?'**
  String get whyeenadupellipandiri;

  /// No description provided for @widowwidower.
  ///
  /// In en, this message translates to:
  /// **'Widow/Widower'**
  String get widowwidower;

  /// No description provided for @willingtomarryothercaste.
  ///
  /// In en, this message translates to:
  /// **'Willing to marry other caste'**
  String get willingtomarryothercaste;

  /// No description provided for @willingtomarryothercasteandreligion.
  ///
  /// In en, this message translates to:
  /// **'Willing to marry other caste & religion'**
  String get willingtomarryothercasteandreligion;

  /// No description provided for @wishingyougoodluckforyourpartnersearch.
  ///
  /// In en, this message translates to:
  /// **'wishing you good luck for your partner search'**
  String get wishingyougoodluckforyourpartnersearch;

  /// No description provided for @withthereason.
  ///
  /// In en, this message translates to:
  /// **'With the Reason'**
  String get withthereason;

  /// No description provided for @working.
  ///
  /// In en, this message translates to:
  /// **'Working'**
  String get working;

  /// No description provided for @workpermit.
  ///
  /// In en, this message translates to:
  /// **'WORK PERMIT'**
  String get workpermit;

  /// No description provided for @writemessage.
  ///
  /// In en, this message translates to:
  /// **'Write message'**
  String get writemessage;

  /// No description provided for @writereditor.
  ///
  /// In en, this message translates to:
  /// **'WRITER/EDITOR'**
  String get writereditor;

  /// No description provided for @yadadribhuvanagiri.
  ///
  /// In en, this message translates to:
  /// **'YADADRI-BHUVANAGIRI'**
  String get yadadribhuvanagiri;

  /// No description provided for @yadava.
  ///
  /// In en, this message translates to:
  /// **'Yadava'**
  String get yadava;

  /// No description provided for @yadavagolla.
  ///
  /// In en, this message translates to:
  /// **'YADAVA / GOLLA'**
  String get yadavagolla;

  /// No description provided for @yatayatala.
  ///
  /// In en, this message translates to:
  /// **'YATA / YATALA'**
  String get yatayatala;

  /// No description provided for @yearofpassing.
  ///
  /// In en, this message translates to:
  /// **'Year of passing'**
  String get yearofpassing;

  /// No description provided for @years.
  ///
  /// In en, this message translates to:
  /// **'Years'**
  String get years;

  /// No description provided for @yellammavandlu.
  ///
  /// In en, this message translates to:
  /// **'YELLAMMAVANDLU'**
  String get yellammavandlu;

  /// No description provided for @yellapall.
  ///
  /// In en, this message translates to:
  /// **'Yellapall'**
  String get yellapall;

  /// No description provided for @yellapipeddaboya.
  ///
  /// In en, this message translates to:
  /// **'YELLAPI PEDDA BOYA'**
  String get yellapipeddaboya;

  /// No description provided for @yemen.
  ///
  /// In en, this message translates to:
  /// **'Yemen'**
  String get yemen;

  /// No description provided for @yenadiyenadis.
  ///
  /// In en, this message translates to:
  /// **'YENADI / YENADIS'**
  String get yenadiyenadis;

  /// No description provided for @yerukulayerukulas.
  ///
  /// In en, this message translates to:
  /// **'YERUKULA / YERUKULAS'**
  String get yerukulayerukulas;

  /// No description provided for @yes.
  ///
  /// In en, this message translates to:
  /// **'Yes'**
  String get yes;

  /// No description provided for @yesnbsp.
  ///
  /// In en, this message translates to:
  /// **'YES'**
  String get yesnbsp;

  /// No description provided for @yettorespond.
  ///
  /// In en, this message translates to:
  /// **'Yet to Respond'**
  String get yettorespond;

  /// No description provided for @youarecurrentlyonfreeplan.
  ///
  /// In en, this message translates to:
  /// **'You are currently on Free plan'**
  String get youarecurrentlyonfreeplan;

  /// No description provided for @youaresomeonespecialiwishtoknowbetterpleasecontactmeattheearliest.
  ///
  /// In en, this message translates to:
  /// **'You are someone special I wish to know better. Please contact me at the earliest.'**
  String get youaresomeonespecialiwishtoknowbetterpleasecontactmeattheearliest;

  /// No description provided for @youarethekindofpersonweweresearchingforpleasesendusyourcontactdetails.
  ///
  /// In en, this message translates to:
  /// **'You are the kind of person we were searching for. Please send us your contact details.'**
  String
      get youarethekindofpersonweweresearchingforpleasesendusyourcontactdetails;

  /// No description provided for @youcandirectlyviewthecontactdetails_mobilenoasavailable_oftheprofilesyouareinterestedin.
  ///
  /// In en, this message translates to:
  /// **'You can directly view the contact details (Mobile no. as available) of the profiles you are interested in'**
  String
      get youcandirectlyviewthecontactdetails_mobilenoasavailable_oftheprofilesyouareinterestedin;

  /// No description provided for @youhavebeenblockedby.
  ///
  /// In en, this message translates to:
  /// **'You have been Blocked by'**
  String get youhavebeenblockedby;

  /// No description provided for @youhaveblocked.
  ///
  /// In en, this message translates to:
  /// **'You have Blocked'**
  String get youhaveblocked;

  /// No description provided for @youhavenowprotectedyourprofileothermemberscannotaccessyourprofiletemporarilyifyouwanttounprotectyourprofile.
  ///
  /// In en, this message translates to:
  /// **'You have now protected your profile. Other members cannot access your profile temporarily. If you want to unprotect your profile'**
  String
      get youhavenowprotectedyourprofileothermemberscannotaccessyourprofiletemporarilyifyouwanttounprotectyourprofile;

  /// No description provided for @youneedtouploadphotowithin10mbsizejpegjpgandpngonlyallowed.
  ///
  /// In en, this message translates to:
  /// **'(You need to upload photo with in 10MB size,JPEG,JPG,and PNG Only allowed)'**
  String get youneedtouploadphotowithin10mbsizejpegjpgandpngonlyallowed;

  /// No description provided for @youneedtouploadphotowithinsizejpegjpgandpngonlyallowed.
  ///
  /// In en, this message translates to:
  /// **'You need to upload photo with in 10MB size,JPEG,JPG,and PNG Only allowed'**
  String get youneedtouploadphotowithinsizejpegjpgandpngonlyallowed;

  /// No description provided for @youremailid.
  ///
  /// In en, this message translates to:
  /// **'Your Email ID'**
  String get youremailid;

  /// No description provided for @yourmessagecomplaint.
  ///
  /// In en, this message translates to:
  /// **'Your Message/ Complaint'**
  String get yourmessagecomplaint;

  /// No description provided for @yourname.
  ///
  /// In en, this message translates to:
  /// **'Your Name'**
  String get yourname;

  /// No description provided for @yourphoneno.
  ///
  /// In en, this message translates to:
  /// **'Your Phone No'**
  String get yourphoneno;

  /// No description provided for @yourprofileid.
  ///
  /// In en, this message translates to:
  /// **'Your Profile ID'**
  String get yourprofileid;

  /// No description provided for @yourprofilematchingcriteriais.
  ///
  /// In en, this message translates to:
  /// **'Your profile matching criteria is'**
  String get yourprofilematchingcriteriais;

  /// No description provided for @yourprofilewassuccessfullyregisteredateenadupellipandiriwithprofileid.
  ///
  /// In en, this message translates to:
  /// **'Your profile was successfully registered at Eenadu pellipandiri with profile ID'**
  String
      get yourprofilewassuccessfullyregisteredateenadupellipandiriwithprofileid;

  /// No description provided for @yourprofilewassuccessfullyregisteredateenadupellipandiriwithprofileidwishingyougoodluckforyourpartnersearch.
  ///
  /// In en, this message translates to:
  /// **'Your profile was successfully registered at Eenadu pellipandiri with profile ID wishing you good luck for your partner search'**
  String
      get yourprofilewassuccessfullyregisteredateenadupellipandiriwithprofileidwishingyougoodluckforyourpartnersearch;

  /// No description provided for @yourprofilewillbefeaturedwhichmeansthatyourphotowillcomeatthetopofthefirstpageofsearchresults.
  ///
  /// In en, this message translates to:
  /// **'Your profile will be featured which means that your photo will come at the top of the first page of search results.'**
  String
      get yourprofilewillbefeaturedwhichmeansthatyourphotowillcomeatthetopofthefirstpageofsearchresults;

  /// No description provided for @yourtextmessage.
  ///
  /// In en, this message translates to:
  /// **'Your Text Message'**
  String get yourtextmessage;

  /// No description provided for @yrs.
  ///
  /// In en, this message translates to:
  /// **'Yrs'**
  String get yrs;

  /// No description provided for @ysrkadapa.
  ///
  /// In en, this message translates to:
  /// **'YSR KADAPA'**
  String get ysrkadapa;

  /// No description provided for @yugoslavia.
  ///
  /// In en, this message translates to:
  /// **'Yugoslavia'**
  String get yugoslavia;

  /// No description provided for @zambia.
  ///
  /// In en, this message translates to:
  /// **'Zambia'**
  String get zambia;

  /// No description provided for @zimbabwe.
  ///
  /// In en, this message translates to:
  /// **'Zimbabwe'**
  String get zimbabwe;

  /// No description provided for @zoologist.
  ///
  /// In en, this message translates to:
  /// **'ZOOLOGIST'**
  String get zoologist;

  /// No description provided for @complaintconcernindetail.
  ///
  /// In en, this message translates to:
  /// **'complaint/concern in detail'**
  String get complaintconcernindetail;

  /// No description provided for @servicesstoppedduetocovid19pandemic.
  ///
  /// In en, this message translates to:
  /// **'Services Stopped Due to Covid-19 Pandemic'**
  String get servicesstoppedduetocovid19pandemic;

  /// No description provided for @serviceshasbeenstopped.
  ///
  /// In en, this message translates to:
  /// **'Services has been stopped'**
  String get serviceshasbeenstopped;

  /// No description provided for @clickheretoverifyyouraadharthroughdigilocker.
  ///
  /// In en, this message translates to:
  /// **'Click Here To Verify Your AADHAR Through Digilocker'**
  String get clickheretoverifyyouraadharthroughdigilocker;

  /// No description provided for @blockreport.
  ///
  /// In en, this message translates to:
  /// **'Block/Report'**
  String get blockreport;

  /// No description provided for @blockuserchatnote.
  ///
  /// In en, this message translates to:
  /// **'Note : This Leads to Complete Blocking of Profile'**
  String get blockuserchatnote;

  /// No description provided for @dintlikeprofile.
  ///
  /// In en, this message translates to:
  /// **'Didn’t like Profile'**
  String get dintlikeprofile;

  /// No description provided for @foundbettermatch.
  ///
  /// In en, this message translates to:
  /// **'Found Better Match'**
  String get foundbettermatch;

  /// No description provided for @missingcompatibility.
  ///
  /// In en, this message translates to:
  /// **'Missing Compatibility'**
  String get missingcompatibility;

  /// No description provided for @didntmatchhoroscope.
  ///
  /// In en, this message translates to:
  /// **'Didn’t match Horoscope'**
  String get didntmatchhoroscope;

  /// No description provided for @askingformoney.
  ///
  /// In en, this message translates to:
  /// **'Asking for Money'**
  String get askingformoney;

  /// No description provided for @usingbadlanguagemisbehaving.
  ///
  /// In en, this message translates to:
  /// **'Using Bad Language/ Misbehaving'**
  String get usingbadlanguagemisbehaving;

  /// No description provided for @doingmorecallsmessages.
  ///
  /// In en, this message translates to:
  /// **'Doing More calls/Messages'**
  String get doingmorecallsmessages;

  /// No description provided for @youhavenowprotectedyourprofileothermemberscannotaccessyourprofiletemporarilyifyouwanttounprotectyouprofile.
  ///
  /// In en, this message translates to:
  /// **'You have now protected your profile. Other members cannot access your profile temporarily. If you want to unprotect you profile.'**
  String
      get youhavenowprotectedyourprofileothermemberscannotaccessyourprofiletemporarilyifyouwanttounprotectyouprofile;

  /// No description provided for @pleasefillrequiredfields.
  ///
  /// In en, this message translates to:
  /// **'Please fill required fields'**
  String get pleasefillrequiredfields;

  /// No description provided for @areyousurethatyouwanttounlockthisprofiledecreasedby1.
  ///
  /// In en, this message translates to:
  /// **'Are you sure that you want to unlock this profile?After you unlock your contact limit will be decrease by 1?'**
  String get areyousurethatyouwanttounlockthisprofiledecreasedby1;

  /// No description provided for @pleasewaitwhileourteamevaluateyouridproof.
  ///
  /// In en, this message translates to:
  /// **'Please wait while our team evaluate your ID proof'**
  String get pleasewaitwhileourteamevaluateyouridproof;

  /// No description provided for @youarealreadyunlockedthecontactdetails.
  ///
  /// In en, this message translates to:
  /// **'You have already unlocked this profile'**
  String get youarealreadyunlockedthecontactdetails;

  /// No description provided for @gstnote.
  ///
  /// In en, this message translates to:
  /// **'Note: *Extra 18% GST is Applicable for all the Packages'**
  String get gstnote;

  /// No description provided for @viewfullprofile.
  ///
  /// In en, this message translates to:
  /// **'View full profile'**
  String get viewfullprofile;

  /// No description provided for @forward.
  ///
  /// In en, this message translates to:
  /// **'Forward'**
  String get forward;

  /// No description provided for @share.
  ///
  /// In en, this message translates to:
  /// **'Share'**
  String get share;

  /// No description provided for @receiversname.
  ///
  /// In en, this message translates to:
  /// **'Receiver’s Name'**
  String get receiversname;

  /// No description provided for @receiversemail.
  ///
  /// In en, this message translates to:
  /// **'Receiver’s Email ID'**
  String get receiversemail;

  /// No description provided for @shareviasocialmediaapps.
  ///
  /// In en, this message translates to:
  /// **'Share via social media apps'**
  String get shareviasocialmediaapps;

  /// No description provided for @profileshouldbeverifiedtopurchaseapackage.
  ///
  /// In en, this message translates to:
  /// **'Please Verify your Profile before you Buy this Package'**
  String get profileshouldbeverifiedtopurchaseapackage;

  /// No description provided for @gothram.
  ///
  /// In en, this message translates to:
  /// **'gothram'**
  String get gothram;

  /// No description provided for @youalreadyexpressedyourinteresttothisprofilepleasewaitforacceptance.
  ///
  /// In en, this message translates to:
  /// **'You already Expressed your Interest to this Profile. Please wait for acceptance'**
  String
      get youalreadyexpressedyourinteresttothisprofilepleasewaitforacceptance;

  /// No description provided for @forsendingpersonalmessagesusershouldacceptedtheexpressinterestrequestfirst.
  ///
  /// In en, this message translates to:
  /// **'For Sending personal messages, user should accept the express interest request first'**
  String
      get forsendingpersonalmessagesusershouldacceptedtheexpressinterestrequestfirst;

  /// No description provided for @yourequestalreadysentpleasewaitforacceptance.
  ///
  /// In en, this message translates to:
  /// **'You have already sent the request. Please wait for their acceptance.'**
  String get yourequestalreadysentpleasewaitforacceptance;

  /// No description provided for @connectionfailed.
  ///
  /// In en, this message translates to:
  /// **'Connection Failed'**
  String get connectionfailed;

  /// No description provided for @connectionfailedsubttext.
  ///
  /// In en, this message translates to:
  /// **'Could not connect to Internet \n Please check and Try Again'**
  String get connectionfailedsubttext;

  /// No description provided for @tryagain.
  ///
  /// In en, this message translates to:
  /// **'Try Again'**
  String get tryagain;

  /// No description provided for @error.
  ///
  /// In en, this message translates to:
  /// **'Error!'**
  String get error;

  /// No description provided for @errorfailedsubtext.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong Please try again'**
  String get errorfailedsubtext;

  /// No description provided for @retry.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get retry;

  /// No description provided for @nomatchesfound.
  ///
  /// In en, this message translates to:
  /// **'No Matches Found'**
  String get nomatchesfound;

  /// No description provided for @defaultlocation.
  ///
  /// In en, this message translates to:
  /// **'Location not available'**
  String get defaultlocation;

  /// No description provided for @ramojifilmcity.
  ///
  /// In en, this message translates to:
  /// **'Ramoji Film City'**
  String get ramojifilmcity;

  /// No description provided for @anajpurvillage.
  ///
  /// In en, this message translates to:
  /// **'Anajpur Village'**
  String get anajpurvillage;

  /// No description provided for @rangareddydist.
  ///
  /// In en, this message translates to:
  /// **'Ranga Reddy Dist'**
  String get rangareddydist;

  /// No description provided for @nosuitablematchesarefound.
  ///
  /// In en, this message translates to:
  /// **'No Suitable Matches are found'**
  String get nosuitablematchesarefound;

  /// No description provided for @norecordsfound.
  ///
  /// In en, this message translates to:
  /// **'No Records Found'**
  String get norecordsfound;

  /// No description provided for @contactslimit.
  ///
  /// In en, this message translates to:
  /// **'Contacts \n limit'**
  String get contactslimit;

  /// No description provided for @needhelp.
  ///
  /// In en, this message translates to:
  /// **'Need Help?'**
  String get needhelp;

  /// No description provided for @nodataavailable.
  ///
  /// In en, this message translates to:
  /// **'No Data Available'**
  String get nodataavailable;

  /// No description provided for @pleaseupgradeyourpackagetosendpersonalizedmessages.
  ///
  /// In en, this message translates to:
  /// **'Please Upgrade Your Package To Send Personalized Messages'**
  String get pleaseupgradeyourpackagetosendpersonalizedmessages;

  /// No description provided for @toviewmoredetailsaboutthisprofilekindlycontactus.
  ///
  /// In en, this message translates to:
  /// **'To view more details about this profile, Kindly contact us'**
  String get toviewmoredetailsaboutthisprofilekindlycontactus;

  /// No description provided for @subhasankalpamvip.
  ///
  /// In en, this message translates to:
  /// **'Subha\nKalyanam'**
  String get subhasankalpamvip;

  /// No description provided for @youhavereachedyourlimitforsendingtheexpressinterestskindlyupgradetosendmoreinterests.
  ///
  /// In en, this message translates to:
  /// **'You have reached your limit for sending the Express Interests. Kindly upgrade to send more Interests.'**
  String
      get youhavereachedyourlimitforsendingtheexpressinterestskindlyupgradetosendmoreinterests;

  /// No description provided for @kindlyupgradeyourpackagetoviewsendthemessages.
  ///
  /// In en, this message translates to:
  /// **'Kindly Upgrade Your Package to View / Send the messages'**
  String get kindlyupgradeyourpackagetoviewsendthemessages;

  /// No description provided for @viewinwebsite.
  ///
  /// In en, this message translates to:
  /// **'View in Website'**
  String get viewinwebsite;

  /// No description provided for @contactlimit.
  ///
  /// In en, this message translates to:
  /// **'Contact Limit'**
  String get contactlimit;

  /// No description provided for @month.
  ///
  /// In en, this message translates to:
  /// **'Months'**
  String get month;

  /// No description provided for @horoscopenotavailable.
  ///
  /// In en, this message translates to:
  /// **'Horoscope Not Available'**
  String get horoscopenotavailable;

  /// No description provided for @plaseselectatleastonereasonforblocking.
  ///
  /// In en, this message translates to:
  /// **'Plase Select AtLeast One Reason For Blocking'**
  String get plaseselectatleastonereasonforblocking;

  /// No description provided for @whatsapp.
  ///
  /// In en, this message translates to:
  /// **'WhatsApp'**
  String get whatsapp;

  /// No description provided for @requestcallback.
  ///
  /// In en, this message translates to:
  /// **'Request Call back'**
  String get requestcallback;

  /// No description provided for @rs.
  ///
  /// In en, this message translates to:
  /// **'Rs'**
  String get rs;

  /// No description provided for @profilefirst.
  ///
  /// In en, this message translates to:
  /// **' First Profile '**
  String get profilefirst;

  /// No description provided for @profilesecond.
  ///
  /// In en, this message translates to:
  /// **'Second Profile'**
  String get profilesecond;

  /// No description provided for @tounlockthisprofilekindlyupgradeyourmembership.
  ///
  /// In en, this message translates to:
  /// **'To unlock this Profile, kindly upgrade your membership'**
  String get tounlockthisprofilekindlyupgradeyourmembership;

  /// No description provided for @remeovefromignorelist.
  ///
  /// In en, this message translates to:
  /// **'Remove'**
  String get remeovefromignorelist;

  /// No description provided for @remeovefromfavouritelist.
  ///
  /// In en, this message translates to:
  /// **'Remove'**
  String get remeovefromfavouritelist;

  /// No description provided for @nodataavailablee.
  ///
  /// In en, this message translates to:
  /// **'-----  NO DATA AVAILABLE  -----'**
  String get nodataavailablee;

  /// No description provided for @coupleswhosuccessfullyfindtheirpartnerthrougheenadupellipandiriandgetmarriedwillreceiveonedaytourticketstoramojifilmcity.
  ///
  /// In en, this message translates to:
  /// **'Couples who successfully find their partner through Eenadu Pellipandiri and get married will receive 1 day tour tickets to Ramoji Film City.'**
  String
      get coupleswhosuccessfullyfindtheirpartnerthrougheenadupellipandiriandgetmarriedwillreceiveonedaytourticketstoramojifilmcity;

  /// No description provided for @complimentarygifts.
  ///
  /// In en, this message translates to:
  /// **'Complimentary Gifts'**
  String get complimentarygifts;

  /// No description provided for @termsandconditionsapply.
  ///
  /// In en, this message translates to:
  /// **'Terms and Conditions Apply '**
  String get termsandconditionsapply;

  /// No description provided for @downloadphoto.
  ///
  /// In en, this message translates to:
  /// **'download Photo'**
  String get downloadphoto;

  /// No description provided for @videocommercialgallery.
  ///
  /// In en, this message translates to:
  /// **'Video Commercial Gallery'**
  String get videocommercialgallery;

  /// No description provided for @fillyourlocationdetailstopurchasethispackage.
  ///
  /// In en, this message translates to:
  /// **'Please update your Location information before you buy the package'**
  String get fillyourlocationdetailstopurchasethispackage;

  /// No description provided for @private.
  ///
  /// In en, this message translates to:
  /// **'Private'**
  String get private;

  /// No description provided for @notdisclosed.
  ///
  /// In en, this message translates to:
  /// **' Not Disclosed'**
  String get notdisclosed;

  /// No description provided for @areyousuretosendthehoroscopetothisprofile.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to send the request to this profile?'**
  String get areyousuretosendthehoroscopetothisprofile;

  /// No description provided for @youalreadsendphotorequesttothisprofilepleasewaitforacceptance.
  ///
  /// In en, this message translates to:
  /// **'You have already sent photo request to this Profile. Please wait for acceptance'**
  String get youalreadsendphotorequesttothisprofilepleasewaitforacceptance;

  /// No description provided for @youalreadsendmobilenorequesttothisprofilepleasewaitforacceptance.
  ///
  /// In en, this message translates to:
  /// **'You already sent mobile number request to this Profile. Please wait for acceptance'**
  String get youalreadsendmobilenorequesttothisprofilepleasewaitforacceptance;

  /// No description provided for @concentform.
  ///
  /// In en, this message translates to:
  /// **'CONSENT FORM'**
  String get concentform;

  /// No description provided for @sectiontext.
  ///
  /// In en, this message translates to:
  /// **'Under section 6 (1) 5 of DPDP (Digital Personal Data Protection) Act 2023'**
  String get sectiontext;

  /// No description provided for @ushodayapvtltd.
  ///
  /// In en, this message translates to:
  /// **'Ushodaya Enterprises Private Limited  (www.eenadupellipandiri.net)'**
  String get ushodayapvtltd;

  /// No description provided for @iagreeandcontinue.
  ///
  /// In en, this message translates to:
  /// **'I Agree & Continue'**
  String get iagreeandcontinue;

  /// No description provided for @i.
  ///
  /// In en, this message translates to:
  /// **'1.I '**
  String get i;

  /// No description provided for @dob.
  ///
  /// In en, this message translates to:
  /// **' \',\n DOB: \''**
  String get dob;

  /// No description provided for @withmobileno.
  ///
  /// In en, this message translates to:
  /// **': \',  with the Mobile no. \''**
  String get withmobileno;

  /// No description provided for @herebystate.
  ///
  /// In en, this message translates to:
  /// **' ,hereby state that I have read the notice for consent issued by Eenadu Pellipandiri u/s 5 r/s 6(3) of DPDP Act, as I intended to subscribe to Eenadu Pellipandiri services. \n'**
  String get herebystate;

  /// No description provided for @dpdptext2.
  ///
  /// In en, this message translates to:
  /// **'2. The purpose of my subscription to Eenadu Pellipandiri services is to search for suitable alliances for marriage. Therefore I am providing my personal data like name, father\'s name, date of birth, place of birth, religion, caste, sect, sub-sect, gothram, educational qualifications, career information, salary/income to Eenadu Pellipandiri.\n\n'**
  String get dpdptext2;

  /// No description provided for @twothreefourfive.
  ///
  /// In en, this message translates to:
  /// **'2. The purpose of my subscription to Eenadu Pellipandiri services is to search for suitable alliances for marriage. Therefore I am providing my personal data like name, father\'s name, date of birth, place of birth, religion, caste, sect, sub-sect, gothram, educational qualifications, career information, salary/income to Eenadu Pellipandiri.\n\n3. I hereby agree to process my personal data digitally and to display the same on the website and to share with prospective brides/grooms.\n\n4. I hereby affirm that I am giving my consent for digital processing of my personal data by Eenadu Pellipandiri out of my free will for the specified purpose of seeking alliances and I state there is neither coercion nor misrepresentation nor I was forced to give consent.\n\n5. I am hereby giving my consent by clicking on the below tab hereunder.\n\n'**
  String get twothreefourfive;

  /// No description provided for @areyousureyouwanttoremovefromyourfavouriteslist.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to remove from your favourites list?'**
  String get areyousureyouwanttoremovefromyourfavouriteslist;

  /// No description provided for @minage.
  ///
  /// In en, this message translates to:
  /// **'Min Age'**
  String get minage;

  /// No description provided for @maxage.
  ///
  /// In en, this message translates to:
  /// **'Max Age'**
  String get maxage;

  /// No description provided for @contactlimitupto.
  ///
  /// In en, this message translates to:
  /// **'Upto 40'**
  String get contactlimitupto;

  /// No description provided for @renewalalert.
  ///
  /// In en, this message translates to:
  /// **'Renewal Alert!'**
  String get renewalalert;

  /// No description provided for @yourpackageisabouttoexpirerenewnowtokeepyourprofileactiveandvisibletopotentialmatchesdontloseoutonopportunities.
  ///
  /// In en, this message translates to:
  /// **'Your package is about to expire. Renew now to keep your profile active and visible to potential matches.\nDon\'t lose out on opportunities!'**
  String
      get yourpackageisabouttoexpirerenewnowtokeepyourprofileactiveandvisibletopotentialmatchesdontloseoutonopportunities;

  /// No description provided for @yourpackagehasexpiredrenewnowtokeepyourprofileactiveandvisibletopotentialmatchesdontloseoutonopportunities.
  ///
  /// In en, this message translates to:
  /// **'Your package has expired. Renew now to keep your profile active and visible to potential matches.\nDon\'t lose out on opportunities!'**
  String
      get yourpackagehasexpiredrenewnowtokeepyourprofileactiveandvisibletopotentialmatchesdontloseoutonopportunities;

  /// No description provided for @eenadupellipandirinundi.
  ///
  /// In en, this message translates to:
  /// **'Eenadu Pellipandiri'**
  String get eenadupellipandirinundi;

  /// No description provided for @wishesyouavery.
  ///
  /// In en, this message translates to:
  /// **'Wishes you a very'**
  String get wishesyouavery;

  /// No description provided for @happybirthday.
  ///
  /// In en, this message translates to:
  /// **'Happy Birthday'**
  String get happybirthday;

  /// No description provided for @mayyouhavegreaterpartnersearch.
  ///
  /// In en, this message translates to:
  /// **'May you have a great partner search and\ncompanionship this year.'**
  String get mayyouhavegreaterpartnersearch;

  /// No description provided for @goodluck.
  ///
  /// In en, this message translates to:
  /// **'Good Luck'**
  String get goodluck;

  /// No description provided for @addreview.
  ///
  /// In en, this message translates to:
  /// **'Add Review'**
  String get addreview;

  /// No description provided for @newtoeenaduparichayavedhika.
  ///
  /// In en, this message translates to:
  /// **'New to eenadu Pellipandiri Parichaya Vedhika?'**
  String get newtoeenaduparichayavedhika;

  /// No description provided for @registerhere.
  ///
  /// In en, this message translates to:
  /// **'Register Here'**
  String get registerhere;

  /// No description provided for @enteryourname.
  ///
  /// In en, this message translates to:
  /// **'Enter your name'**
  String get enteryourname;

  /// No description provided for @pleaseenterevalidemail.
  ///
  /// In en, this message translates to:
  /// **'Please enter valid email'**
  String get pleaseenterevalidemail;

  /// No description provided for @alreadyeppuser.
  ///
  /// In en, this message translates to:
  /// **'Already Registed on www.eenadupellipandiri.net'**
  String get alreadyeppuser;

  /// No description provided for @click.
  ///
  /// In en, this message translates to:
  /// **'Click to sync'**
  String get click;

  /// No description provided for @tosync.
  ///
  /// In en, this message translates to:
  /// **'to sync'**
  String get tosync;

  /// No description provided for @sync.
  ///
  /// In en, this message translates to:
  /// **'Sync'**
  String get sync;

  /// No description provided for @profileidmobilenumber.
  ///
  /// In en, this message translates to:
  /// **'     Profile ID / Mobile Number'**
  String get profileidmobilenumber;

  /// No description provided for @enterpassword.
  ///
  /// In en, this message translates to:
  /// **'    Enter Password'**
  String get enterpassword;

  /// No description provided for @fillyourdetails.
  ///
  /// In en, this message translates to:
  /// **'Fill Your Details'**
  String get fillyourdetails;

  /// No description provided for @rewards.
  ///
  /// In en, this message translates to:
  /// **'Rewards'**
  String get rewards;

  /// No description provided for @referaandearn.
  ///
  /// In en, this message translates to:
  /// **'Refer and Earn'**
  String get referaandearn;

  /// No description provided for @areyousureyouwanttodeleteyouraccountallyourdatawillbepermanentlyremovedthisactioncannotbeundone.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to delete your account? All your data will be permanently removed. This action cannot be undone.'**
  String
      get areyousureyouwanttodeleteyouraccountallyourdatawillbepermanentlyremovedthisactioncannotbeundone;

  /// No description provided for @deleteaccount.
  ///
  /// In en, this message translates to:
  /// **'Delete Account'**
  String get deleteaccount;

  /// No description provided for @upgradetoupload.
  ///
  /// In en, this message translates to:
  /// **'Upgrade to Upload'**
  String get upgradetoupload;

  /// No description provided for @toviewmoredetailsaboutthisprofilekindlyloginorregister.
  ///
  /// In en, this message translates to:
  /// **'To view more details about this profile, kindly login or Register'**
  String get toviewmoredetailsaboutthisprofilekindlyloginorregister;

  /// No description provided for @kindlyupgradetouploadmorephotos.
  ///
  /// In en, this message translates to:
  /// **'Kindly upgrade to Upload more Photos'**
  String get kindlyupgradetouploadmorephotos;

  /// No description provided for @viewmore.
  ///
  /// In en, this message translates to:
  /// **'View more'**
  String get viewmore;

  /// No description provided for @totalreferral.
  ///
  /// In en, this message translates to:
  /// **'Total Referrals'**
  String get totalreferral;

  /// No description provided for @creditlimitleft.
  ///
  /// In en, this message translates to:
  /// **'Credits Limits Left'**
  String get creditlimitleft;

  /// No description provided for @referAndEarn.
  ///
  /// In en, this message translates to:
  /// **' Refer & Earn '**
  String get referAndEarn;

  /// No description provided for @myReferrals.
  ///
  /// In en, this message translates to:
  /// **' My Referrals '**
  String get myReferrals;

  /// No description provided for @yourReferralCode.
  ///
  /// In en, this message translates to:
  /// **'Your Referral Code'**
  String get yourReferralCode;

  /// No description provided for @uploadIdProofsToViewReferralCode.
  ///
  /// In en, this message translates to:
  /// **'Please upload ID proofs to view your referral code.'**
  String get uploadIdProofsToViewReferralCode;

  /// No description provided for @copyCode.
  ///
  /// In en, this message translates to:
  /// **'Copy Code'**
  String get copyCode;

  /// No description provided for @howItWorks.
  ///
  /// In en, this message translates to:
  /// **'How it Works'**
  String get howItWorks;

  /// No description provided for @shareYourCode.
  ///
  /// In en, this message translates to:
  /// **'Share Your Code'**
  String get shareYourCode;

  /// No description provided for @shareCodeToFriends.
  ///
  /// In en, this message translates to:
  /// **'Share your referral code with your friends on WhatsApp'**
  String get shareCodeToFriends;

  /// No description provided for @friendsSignUp.
  ///
  /// In en, this message translates to:
  /// **'Friends Sign Up'**
  String get friendsSignUp;

  /// No description provided for @friendsCreateAccountUsingYourCode.
  ///
  /// In en, this message translates to:
  /// **'They create an account using your referral code'**
  String get friendsCreateAccountUsingYourCode;

  /// No description provided for @earnContactLimits.
  ///
  /// In en, this message translates to:
  /// **'Earn Contact Limits'**
  String get earnContactLimits;

  /// No description provided for @earnOneLimitForEachReferral.
  ///
  /// In en, this message translates to:
  /// **'Earn 1 contact limit for every successful referral after ID proof verification.'**
  String get earnOneLimitForEachReferral;

  /// No description provided for @congratulations.
  ///
  /// In en, this message translates to:
  /// **'Congratulations! 🎉'**
  String get congratulations;

  /// No description provided for @youHaveEarnedNewLimits.
  ///
  /// In en, this message translates to:
  /// **'You have earned count new contact limit(s)!'**
  String get youHaveEarnedNewLimits;

  /// No description provided for @keepReferringToEarnMore.
  ///
  /// In en, this message translates to:
  /// **'Keep referring to earn more!'**
  String get keepReferringToEarnMore;

  /// No description provided for @awesome.
  ///
  /// In en, this message translates to:
  /// **'Awesome!'**
  String get awesome;

  /// No description provided for @whatsappInviteMessage.
  ///
  /// In en, this message translates to:
  /// **'Hi! To find your perfect life partner, please join the Eenadu Pellipandiri app using my referral code:'**
  String get whatsappInviteMessage;

  /// No description provided for @virtualParichayaTitle.
  ///
  /// In en, this message translates to:
  /// **'Virtual Parichaya Vedika'**
  String get virtualParichayaTitle;

  /// No description provided for @virtualParichayaDesc.
  ///
  /// In en, this message translates to:
  /// **'Meet your life partner in our exclusive Virtual Parichaya Vedika!\nInteract with verified profiles from your community in a safe & guided session.'**
  String get virtualParichayaDesc;

  /// No description provided for @addOn.
  ///
  /// In en, this message translates to:
  /// **'Add on'**
  String get addOn;

  /// No description provided for @selectDuration.
  ///
  /// In en, this message translates to:
  /// **'Select Duration:'**
  String get selectDuration;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'te'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'te':
      return AppLocalizationsTe();
  }

  throw FlutterError(
      'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
      'an issue with the localizations generation tool. Please file an issue '
      'on GitHub with a reproducible sample app and the gen-l10n configuration '
      'that was used.');
}
