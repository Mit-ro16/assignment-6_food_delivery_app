import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:food_delivery_app/food_preparing/screen/preparing_food_screen.dart';
import 'package:food_delivery_app/my_orders/provider/my_order_provider.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:food_delivery_app/my_orders/widgets/my_orders_widgets.dart';

class OrderScreen extends ConsumerWidget {
  const OrderScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final cartItems = ref.watch(cartProvider);
    final cart = ref.read(cartProvider.notifier);

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          "Back",
          style: GoogleFonts.poppins(
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: Color.fromRGBO(31, 25, 112, 1),
          ),
        ),
        backgroundColor: Colors.white,
        elevation: 0,
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "My Orders",
              style: GoogleFonts.poppins(
                fontSize: 24,
                fontWeight: FontWeight.w600,
                color: Color.fromRGBO(31, 25, 112, 1),
              ),
            ),
            SizedBox(height: 10),
            Container(
              child: Padding(
                padding: const EdgeInsets.all(15),
                child: Row(
                  children: [
                    Image.asset("assets/images/apply_coupon.png"),
                    SizedBox(width: 8),
                    Text(
                      "Apply Coupon",
                      style: GoogleFonts.poppins(
                        fontSize: 12,
                        fontWeight: FontWeight.w400,
                        color: Color.fromRGBO(31, 25, 112, 1),
                      ),
                    ),
                    SizedBox(width: 200),
                    Icon(
                      Icons.arrow_forward,
                      size: 25,
                      color: Color.fromRGBO(31, 25, 112, 1),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),

            ...cartItems.map((item) {
              return Container(
                margin: const EdgeInsets.only(bottom: 12),
                padding: const EdgeInsets.all(12),

                child: Row(
                  children: [
                    const Icon(Icons.radio_button_checked, color: Colors.green),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            item.name,
                            style: GoogleFonts.poppins(
                              fontWeight: FontWeight.w600,
                              fontSize: 14,
                              color: Color.fromRGBO(31, 25, 112, 1),
                            ),
                          ),
                          Text(
                            "Per Plate \$${item.price.toInt()}",
                            style: GoogleFonts.poppins(
                              fontWeight: FontWeight.w400,
                              fontSize: 12,
                              color: Color.fromRGBO(31, 25, 112, 1),
                            ),
                          ),
                        ],
                      ),
                    ),
                    Row(
                      children: [
                        IconButton(
                          onPressed: () => cart.decreaseQty(item),
                          icon: const Icon(Icons.remove_circle_outline),
                        ),
                        Text(
                          "${item.quantity}",
                          style: GoogleFonts.poppins(
                            fontWeight: FontWeight.w600,
                            fontSize: 14,
                            color: Color.fromRGBO(31, 25, 112, 1),
                          ),
                        ),
                        IconButton(
                          onPressed: () => cart.increaseQty(item),
                          icon: const Icon(Icons.add_circle_outline),
                        ),
                      ],
                    ),
                    Text(
                      "\$${item.total.toInt()}",
                      style: GoogleFonts.poppins(
                        fontWeight: FontWeight.w600,
                        fontSize: 14,
                        color: Color.fromRGBO(31, 25, 112, 1),
                      ),
                    ),
                  ],
                ),
              );
            }),

            const SizedBox(height: 20),

            billRow("Item Total", "\$${cart.total.toInt()}"),
            billRow("Delivery Fee", "\$${cart.deliveryFee.toInt()}"),
            billRow("Tax and charges", "\$${cart.tax.toInt()}"),

            const Divider(thickness: 1, height: 30),
            Padding(
              padding: const EdgeInsets.all(20),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "To Pay",
                    style: GoogleFonts.poppins(
                      fontWeight: FontWeight.w600,
                      fontSize: 20,
                      color: Color.fromRGBO(31, 25, 112, 1),
                    ),
                  ),
                  Text(
                    "\$${cart.grandTotal.toInt()}",
                    style: GoogleFonts.poppins(
                      fontWeight: FontWeight.w600,
                      fontSize: 20,
                      color: Color.fromRGBO(31, 25, 112, 1),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                color: Colors.white,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Delivery Address",
                    style: GoogleFonts.poppins(
                      fontWeight: FontWeight.w600,
                      fontSize: 16,
                      color: Color.fromRGBO(31, 25, 112, 1),
                    ),
                  ),
                  const SizedBox(height: 8),

                  Row(
                    children: [
                      const Icon(Icons.home, color: Colors.green),
                      const SizedBox(width: 8),
                      const Expanded(
                        child: Text("2149 Deerwood Ave, undefined"),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: Color.fromRGBO(55, 184, 144, 0.16),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: const Text(
                          "Office",
                          style: TextStyle(color: Colors.green),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(12),

                  child: Row(
                    children: [
                      Image.asset("assets/images/master_card_logo.png"),

                      SizedBox(width: 8),
                      Text(
                        "Master Card ****4035",
                        style: GoogleFonts.poppins(
                          fontSize: 12,
                          fontWeight: FontWeight.w400,
                          color: Color.fromRGBO(31, 25, 112, 1),
                        ),
                      ),
                    ],
                  ),
                ),
                const Spacer(),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF1F1970),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 24,
                      vertical: 14,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const PreparingFoodScreen(),
                      ),
                    );
                  },
                  child: Text(
                    "Pay Now",
                    style: GoogleFonts.poppins(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
