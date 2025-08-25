import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:food_delivery_app/my_orders/screen/my_order_screen.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:food_delivery_app/menu_card/widgets/bottom_bar_trapezium.dart';
import 'package:food_delivery_app/my_orders/provider/my_order_provider.dart';

final selectedCardsProvider = StateProvider<Set<int>>((ref) => {});

class MenuScreen extends ConsumerWidget {
  const MenuScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selectedIndices = ref.watch(selectedCardsProvider);

    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Fresh Menu",
          style: GoogleFonts.poppins(
            fontSize: 18,
            fontWeight: FontWeight.w600,
            color: const Color.fromRGBO(31, 25, 112, 1),
          ),
        ),
        centerTitle: true,
        elevation: 0,
        leading: IconButton(
          onPressed: () {},
          icon: const Icon(Icons.menu, color: Color.fromRGBO(31, 25, 112, 1)),
        ),
        actions: [IconButton(onPressed: () {}, icon: const Icon(Icons.search))],
      ),

      bottomNavigationBar: selectedIndices.isNotEmpty
          ? Padding(
              padding: const EdgeInsets.all(12),
              child: ClipPath(
                clipper: TrapeziumClipper(),
                child: Container(
                  color: Colors.white,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 14,
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          const Icon(
                            Icons.shopping_bag_outlined,
                            color: Colors.black,
                            size: 24,
                          ),
                          const SizedBox(width: 8),
                          Text.rich(
                            TextSpan(
                              children: [
                                TextSpan(
                                  text: "${selectedIndices.length}".padLeft(
                                    2,
                                    '0',
                                  ),
                                  style: GoogleFonts.poppins(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 16,
                                    color: Colors.black,
                                  ),
                                ),
                                TextSpan(
                                  text: " Plates in cart",
                                  style: GoogleFonts.poppins(
                                    fontWeight: FontWeight.w500,
                                    fontSize: 15,
                                    color: Colors.black,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),

                      ClipPath(
                        clipper: TrapeziumClipper(),
                        child: Material(
                          color: const Color(0xFF1F1970),
                          child: InkWell(
                            onTap: () {
                              final cart = ref.read(cartProvider.notifier);

                              final items = selectedIndices.map((i) {
                                final item = foodItems[i];
                                return CartItem(
                                  name: item['name']!,
                                  price: double.parse(item['price']!),
                                );
                              }).toList();

                              for (var item in items) {
                                cart.addItem(item);
                              }

                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) => const OrderScreen(),
                                ),
                              );
                            },

                            child: Padding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 24,
                                vertical: 12,
                              ),
                              child: Text(
                                "My Order",
                                style: GoogleFonts.poppins(
                                  color: Colors.white,
                                  fontWeight: FontWeight.w600,
                                  fontSize: 15,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            )
          : null,

      body: SafeArea(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          child: Padding(
            padding: const EdgeInsets.all(12.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                GridView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: foodItems.length,
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: 16,
                    mainAxisSpacing: 16,
                    childAspectRatio: 0.8,
                  ),
                  itemBuilder: (context, index) {
                    final item = foodItems[index];
                    final isSelected = selectedIndices.contains(index);

                    return GestureDetector(
                      onTap: () {
                        final currentSelection = ref
                            .read(selectedCardsProvider.notifier)
                            .state;

                        if (currentSelection.contains(index)) {
                          ref.read(selectedCardsProvider.notifier).state = {
                            ...currentSelection,
                          }..remove(index);
                        } else {
                          ref.read(selectedCardsProvider.notifier).state = {
                            ...currentSelection,
                            index,
                          };
                        }
                      },
                      child: Padding(
                        padding: EdgeInsets.only(top: index.isOdd ? 20 : 0),
                        child: Stack(
                          children: [
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Container(
                                  decoration: BoxDecoration(
                                    border: Border.all(
                                      color: isSelected
                                          ? Colors.green
                                          : Colors.grey.shade300,
                                      width: 2,
                                    ),
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  child: AspectRatio(
                                    aspectRatio: 1,
                                    child: ClipRRect(
                                      borderRadius: BorderRadius.circular(12),
                                      child: Image.asset(
                                        item['image']!,
                                        fit: BoxFit.cover,
                                      ),
                                    ),
                                  ),
                                ),
                                const SizedBox(height: 8),
                                Text(
                                  item['name']!,
                                  style: GoogleFonts.poppins(
                                    fontWeight: FontWeight.w600,
                                    fontSize: 14,
                                    color: const Color.fromRGBO(31, 25, 112, 1),
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  "Per Plate \$ ${item['price']}",
                                  style: GoogleFonts.poppins(
                                    fontWeight: FontWeight.w400,
                                    fontSize: 12,
                                    color: const Color.fromRGBO(31, 25, 112, 1),
                                  ),
                                ),
                              ],
                            ),
                            if (isSelected)
                              Positioned(
                                top: 0,
                                right: 0,
                                child: Container(
                                  decoration: const BoxDecoration(
                                    color: Colors.green,
                                    borderRadius: BorderRadius.only(
                                      bottomLeft: Radius.circular(12),
                                      topRight: Radius.circular(12),
                                    ),
                                  ),
                                  padding: const EdgeInsets.all(4),
                                  child: const Icon(
                                    Icons.check,
                                    color: Colors.white,
                                    size: 18,
                                  ),
                                ),
                              ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

final List<Map<String, String>> foodItems = [
  {"name": "Tuna Fish", "price": "30", "image": "assets/images/tuna_fish.png"},
  {
    "name": "Rice & Bread",
    "price": "24",
    "image": "assets/images/rice_bread.png",
  },
  {
    "name": "Eggs Celery",
    "price": "12",
    "image": "assets/images/eggs_celery.png",
  },
  {"name": "Herby Veg", "price": "18", "image": "assets/images/herby_veg.png"},
  {"name": "Skewers", "price": "15", "image": "assets/images/skewers.png"},
  {"name": "Pasta", "price": "20", "image": "assets/images/pasta.png"},
];
