// import 'package:flutter/material.dart';
// import 'package:hexcolor/hexcolor.dart';
// import 'package:pellipandiri/constants/appconstants.dart';
// import 'package:pellipandiri/l10n/app_localizations.dart';
// import 'package:pellipandiri/viewcomponents/ppsubmitbutton.dart';
// import 'package:pellipandiri/views/afterlogin/profile/editprofilescreen.dart';

// class ImagePopUpAlert extends StatefulWidget {
//   const ImagePopUpAlert({super.key});

//   @override
//   State<ImagePopUpAlert> createState() => _ImagePopUpAlertState();
// }

// class _ImagePopUpAlertState extends State<ImagePopUpAlert>
//     with SingleTickerProviderStateMixin {
//   late AnimationController _controller;
//   late Animation<double> _scaleAnimation;

//   @override
//   void initState() {
//     super.initState();
//     _controller = AnimationController(
//         vsync: this, duration: const Duration(milliseconds: 400));
//     _scaleAnimation =
//         CurvedAnimation(parent: _controller, curve: Curves.easeInOutBack);
//     _controller.forward();
//   }

//   @override
//   void dispose() {
//     _controller.dispose();
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Center(
//       child: ScaleTransition(
//         scale: _scaleAnimation,
//         child: AlertDialog(
//           backgroundColor: HexColor('#F8FAFF'), // soft modern blue-gray
//           contentPadding: const EdgeInsets.all(0),
//           insetPadding: const EdgeInsets.only(
//     top: 200, // ✅ Top space here
//     left: 48,
//     right: 48,
//     bottom: 24,
//   ),
//           shape: RoundedRectangleBorder(
//             borderRadius: BorderRadius.circular(20),
//           ),
//           content: Padding(
//             padding: const EdgeInsets.all(8.0),
//             child: Container(
//               width: MediaQuery.of(context).size.width * 0.9,
//               padding:  EdgeInsets.symmetric(horizontal: 16, vertical: 20,),
//               decoration: BoxDecoration(
//                 color: HexColor('#F8FAFF'),
//                 borderRadius: BorderRadius.circular(20),
//               ),
//               child: Column(
//                 mainAxisSize: MainAxisSize.min,
//                 children: [
//                   // Alert title section
//                   Container(
//                     padding: const EdgeInsets.symmetric(vertical: 10),
//                     width: double.infinity,
//                     decoration: BoxDecoration(
//                       color: appThemeYellowBgColor, // soft yellow header
//                       borderRadius: BorderRadius.circular(12),
//                     ),
//                     child: Center(
//                       child: Text(
//                         AppLocalizations.of(context).renewalalert,
//                         style: Theme.of(context).textTheme.titleLarge?.copyWith(
//                               color: Colors.black,
//                               fontWeight: FontWeight.bold,
//                             ),
//                       ),
//                     ),
//                   ),
            
//                   const SizedBox(height: 20),
            
//                   // Info message
//                   Text(
//                     AppLocalizations.of(context).oopsnoimagesfound,
//                     textAlign: TextAlign.center,
//                     style: const TextStyle(
//                       fontSize: 16,
//                       color: Colors.black87,
//                       height: 1.4,
//                     ),
//                   ),
            
//                   const SizedBox(height: 25),
            
//                   // Upload Photo Button
//                   PPCTextButton(
//                     titleText: AppLocalizations.of(context).uploadphoto,
//                     onClick: () {
//                       Navigator.of(context).pop();
//                       Navigator.of(context).push(
//                         MaterialPageRoute(
//                           builder: (_) =>
//                               const EditProfileScreen(firstIndex: 2),
//                         ),
//                       );
//                     },
//                     titleColor: Colors.white,
//                     borderColor: appThemeMerunColor,
//                     bgColor: appThemeMerunColor,
//                   ),
            
//                   const SizedBox(height: 16),
            
//                   // Close Button
//                   TextButton(
//                     onPressed: () => Navigator.of(context).pop(),
//                     child: Text(
//                       AppLocalizations.of(context).close,
//                       style: Theme.of(context).textTheme.titleMedium?.copyWith(
//                             color: Colors.grey[700],
//                             fontWeight: FontWeight.w500,
//                           ),
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }
