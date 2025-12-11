import 'package:flutter/material.dart';

class AshadhamSpecialSaleDialog extends StatelessWidget {
  const AshadhamSpecialSaleDialog({super.key});

  /// ✅ STATIC method to show the dialog from anywhere
  static Future<void> show(BuildContext context) {
    return showDialog(
      context: context,
      barrierDismissible: true,
      builder: (_) => const AshadhamSpecialSaleDialog(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      elevation: 8,
      backgroundColor: Colors.white,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          gradient: const LinearGradient(
            colors: [Color(0xFFFFF3E0), Color(0xFFFFEBEE)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.orange.withOpacity(0.15),
              blurRadius: 16,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text(
                'Ashadham Special Sale 🎉',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Colors.black,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 18),

              // Extended Validity Section
              Container(
                padding:
                    const EdgeInsets.symmetric(vertical: 10, horizontal: 11),
                decoration: BoxDecoration(
                  color: Colors.orange.shade50,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                      Container(
                padding:
                    const EdgeInsets.symmetric(vertical: 4, horizontal: 5),
                decoration: BoxDecoration(
                  color: Colors.pink.shade50,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  children: const [
                    Icon(Icons.discount, color: Colors.pink, size: 22),
                    SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        '10% Special Discounts on all Packages',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          color: Colors.pink,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
           SizedBox(height: 10,),
           Text("Package Validity Extension on all Packages",  style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Colors.black,
                        ),),
                      SizedBox(height: 2,),
 Row(
                      children: const [
                        // Icon(Icons.access_time, color: Colors.orange, size: 20),
                        // SizedBox(width: 8),
                        // Text(
                        //   '10% Special Discounts on all Packages\n                             &\nPackage Validity Extension on all Packages',
                        //   style: TextStyle(
                        //     fontSize: 12,
                        //     fontWeight: FontWeight.w600,
                        //     color: Colors.orange,
                        //   ),
                        // ),
                      ],
                    ),
                    // Row(
                    //   children: const [
                    //     Icon(Icons.access_time, color: Colors.orange, size: 20),
                    //     SizedBox(width: 8),
                    //     Text(
                    //       'Extended Validity',
                    //       style: TextStyle(
                    //         fontSize: 16,
                    //         fontWeight: FontWeight.w600,
                    //         color: Colors.orange,
                    //       ),
                    //     ),
                    //   ],
                    // ),
                      const OfferTile(
                      title: 'Regular Packages ',
                      bonus: '',
                      icon: Icons.card_giftcard,
                      color: Colors.deepOrange,
                    ),
                    //const SizedBox(height: 10),
                    const OfferTile(
                      title: '3 Months',
                      bonus: '3 Months + 7 Days extra',
                      icon: Icons.calendar_month,
                      color: Colors.deepOrange,
                    ),
                    const OfferTile(
                      title: '6 Months',
                      bonus: '6 Months + 15 Days extra',
                      icon: Icons.calendar_month,
                      color: Colors.deepOrange,
                    ),
                    const OfferTile(
                      title: '9 Months',
                      bonus: '9 Months + 30 Days extra',
                      icon: Icons.calendar_month,
                      color: Colors.deepOrange,
                    ), 
                  ],
                ),
              ),

              // Personalized Packages Section
              Container(
                padding:
                    const EdgeInsets.symmetric(vertical: 10, horizontal: 16),
                margin: const EdgeInsets.only(top: 16),
                decoration: BoxDecoration(
                  color: Colors.orange.shade50,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  children: const [
                    Icon(Icons.card_giftcard,  color: Colors.deepOrange, size: 20),
                    SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        '1 Month extra validity on Personalized packages.',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          color: Colors.black,
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 18),

              // Special Discounts Section
            

            //  const SizedBox(height: 24),

              // Action Button
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: () => Navigator.pop(context),
                  icon: const Icon(Icons.check_circle, color: Colors.white),
                  label: const Text('Got it!',
                      style: TextStyle(color: Colors.white)),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.deepOrange,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    textStyle: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class OfferTile extends StatelessWidget {
  final String title;
  final String bonus;
  final IconData icon;
  final Color color;

  const OfferTile({
    super.key,
    required this.title,
    required this.bonus,
    required this.icon,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        children: [
          CircleAvatar(
            radius: 16,
            backgroundColor: color.withOpacity(0.15),
            child: Icon(icon, color: color, size: 18),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: RichText(
              text: TextSpan(
                style: const TextStyle(color: Colors.black87, fontSize: 14),
                children: [
                  TextSpan(
                    text: '$title: ',
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  TextSpan(text: bonus),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
