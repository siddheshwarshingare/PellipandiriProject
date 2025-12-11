// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:pellipandiri/main.dart';
import 'package:pellipandiri/models/loginsuccessresponse.dart';

void main() {
  testWidgets('Counter increments smoke test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(MyApp(
      userLoggedIn: false,
      userLanguageId: 'en',
      loggedInUser: UserModel.fromJson({
        "profileComplete": {
          "basicpercent": 100,
          "edupercent": 100,
          "familypercent": 100,
          "sociopercent": 100,
          "lifepercent": 86,
          "partnerpercent": 0,
          "contactpercent": 100,
          "uploadpercent": 80,
          "totalprogress": 82
        },
        "register_id": "583006",
        "profile_id": "EP281993",
        "name": "Srujan",
        "email": "manohar.763@gmail.com",
        "mobile": "9866666666",
        "placeofbirth": "hyderabad",
        "phoneno": "9502982177",
        "gender": "F",
        "member_status": "4",
        "pkgExp": 1709534650,
        "loginstatus": "0",
        "datecreated": "1693977349",
        "ignore_list": null,
        "block_list": null,
        "caste_id": "109",
        "isactive": "1",
        "status": null,
        "valid_upto": "1709490600",
        "is_email_verified": "0",
        "is_idProof_verified": "Y",
        "path":
            "https://doughqte9b290.cloudfront.net/photo_horo/2023-September/Photo/F/EP281993-1703130422.jpg",
        "thumbnailpath":
            "https://doughqte9b290.cloudfront.net/photo_horo/2023-September/Thumbnail/F/EP281993-1703130422.jpg",
        "mediumpath":
            "https://doughqte9b290.cloudfront.net/photo_horo/2023-September/Medium/F/EP281993-1703130422.jpg",
        "memPop": 0,
        "package_name": "Kalyana Thilakam - 6M"
      }),
    ));

    // Verify that our counter starts at 0.
    expect(find.text('0'), findsOneWidget);
    expect(find.text('1'), findsNothing);

    // Tap the '+' icon and trigger a frame.
    await tester.tap(find.byIcon(Icons.add));
    await tester.pump();

    // Verify that our counter has incremented.
    expect(find.text('0'), findsNothing);
    expect(find.text('1'), findsOneWidget);
  });
}
