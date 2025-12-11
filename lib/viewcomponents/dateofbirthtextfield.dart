// import 'package:flutter/material.dart';
// import 'package:intl/intl.dart';

// class DateOfBirthField extends StatelessWidget {
//   final TextEditingController dOBController;
//   final String hintText;
//   final int maxAge;
//   final int minAge;
//   final InputBorder enableBorder;
//   final InputBorder focusedBorder;
//   final void Function(String)? onFieldSubmitted;
//   final void Function()? onEditingComplete;
//   final Function(String?)? onSaved;
//   final DateTime initialDateTime;

//   const DateOfBirthField({
//     super.key,
//     required this.dOBController,
//     required this.hintText,
//     required this.minAge,
//     this.maxAge = 60,
//     this.onFieldSubmitted,
//     this.onEditingComplete,
//     this.onSaved,
//     required this.initialDateTime,
//     this.enableBorder = const UnderlineInputBorder(
//       borderSide: BorderSide(
//         color: Colors.grey,
//       ),
//     ),
//     this.focusedBorder = const UnderlineInputBorder(
//       borderSide: BorderSide(
//         color: Color.fromARGB(
//           255,
//           144,
//           12,
//           61,
//         ),
//       ),
//     ),
//   });

//   @override
//   Widget build(BuildContext context) {
//     final currentDate = DateTime.now();
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         InputDatePickerFormField(
//           initialDate: initialDateTime,
//           firstDate: DateTime(currentDate.year - maxAge),
//           lastDate: DateTime(currentDate.year - minAge),
//           onDateSubmitted: (DateTime pickedDate) {
//             dOBController.text = DateFormat('dd-MMMM-yyyy').format(pickedDate);
//           },
//           onDateSaved: (DateTime? savedDate) {
//             if (savedDate != null) {
//               dOBController.text = DateFormat('dd-MMMM-yyyy').format(savedDate);
//               if (onSaved != null) onSaved!(dOBController.text);
//             }
//           },
//         ),
//         SizedBox(height: 8.0),
//         TextFormField(
//           controller: dOBController,
//           readOnly: true,
//           decoration: InputDecoration(
//             focusedBorder: focusedBorder,
//             enabledBorder: enableBorder,
//             label: Text(hintText),
//             border: OutlineInputBorder(
//               borderRadius: BorderRadius.circular(10.0),
//             ),
//           ),
//           onFieldSubmitted: onFieldSubmitted,
//           onEditingComplete: onEditingComplete,
//         ),
//       ],
//     );
//   }
// }
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class DateOfBirthField extends StatelessWidget {
  final TextEditingController dOBController;
  final String hintText;
  final int maxAge;
  final int minAge;
  final InputBorder enableBorder;
  final InputBorder focusedBorder;
  final void Function(String)? onFieldSubmitted;
  final void Function()? onEditingComplete;
  final Function(String?)? onSaved;
  final DateTime initialDateTime;

  const DateOfBirthField({
    super.key,
    required this.dOBController,
    required this.hintText,
    required this.minAge,
    this.maxAge = 60,
    this.onFieldSubmitted,
    this.onEditingComplete,
    this.onSaved,
    required this.initialDateTime,
    this.enableBorder = const UnderlineInputBorder(
      borderSide: BorderSide(color: Colors.grey),
    ),
    this.focusedBorder = const UnderlineInputBorder(
      borderSide: BorderSide(color: Color.fromARGB(255, 144, 12, 61)),
    ),
  });

  Future<void> _selectDate(BuildContext context) async {
    final currentDate = DateTime.now();
    final firstDate = DateTime(currentDate.year - maxAge);
    final lastDate = DateTime(currentDate.year - minAge);

    final DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: initialDateTime,
      firstDate: firstDate,
      lastDate: lastDate,
    );

    if (pickedDate != null) {
      final formattedDate = DateFormat('dd-MMMM-yyyy').format(pickedDate);
      dOBController.text = formattedDate;
      if (onSaved != null) onSaved!(formattedDate);
    }
  }

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: dOBController,
      readOnly: true,
      decoration: InputDecoration(
        focusedBorder: focusedBorder,
        enabledBorder: enableBorder,
        labelText: hintText,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10.0),
        ),
        suffixIcon: const Icon(Icons.calendar_today),
      ),
      onTap: () => _selectDate(context),
      onFieldSubmitted: onFieldSubmitted,
      onEditingComplete: onEditingComplete,
    );
  }
}
