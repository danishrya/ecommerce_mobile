import 'package:ecommerce_mobile/components/app_back_button.dart';
import 'package:ecommerce_mobile/features/cart/screens/input_address_screen.dart';
import 'package:ecommerce_mobile/preferences/assets.dart';
import 'package:ecommerce_mobile/preferences/color.dart';
import 'package:flutter/material.dart';

class CartScreen extends StatefulWidget {
  const CartScreen({super.key});

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  void ShowModal() {
    showModalBottomSheet(
      context: context,
      builder: (context) {
        return InputAddress();
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false, // biar ga double
        title: Row(
          children: [
            // AppBackButton(), // tombol custom kamu
            SizedBox(width: 12),
            Text(
              'My Basket',
              style: TextStyle(
                color: Colors.white,
                fontSize: 20,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
        backgroundColor: MainColor.primaryColor,
        elevation: 0,
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 40),
        child: ListView(
          children: [
            productInCart(
              'Quinoa fruit salad',
              'Rp 20.000',
              MainColor.primaryColor,
              MainAssets.food,
            ),
            productInCart(
              'Tropical fruit salad',
              'Rp 15.000',
              MainColor.primaryColor,
              MainAssets.food,
            ),
            productInCart(
              'Berry World',
              'Rp 25.000',
              MainColor.primaryColor,
              MainAssets.food,
            ),
          ],
        ),
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
        child: Row(
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                rawText('Total', 16, FontWeight.normal, MainColor.primaryColor),
                rawText(
                  'Rp 50.000',
                  32,
                  FontWeight.w600,
                  MainColor.primaryColor,
                ),
              ],
            ),
            SizedBox(width: 25),
            Expanded(
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: MainColor.primaryColor,
                  fixedSize: Size(0, 48),
                ),
                onPressed: () {
                  ShowModal();
                },
                child: rawText(
                  'Checkout',
                  16,
                  FontWeight.normal,
                  MainColor.whiteColor,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Padding productInCart(
    String title,
    String price,
    Color productColor,
    String productImage,
  ) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 32),
      child: Column(
        children: [
          Row(
            children: [
              Container(
                padding: EdgeInsets.all(12),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  color: productColor,
                ),
                child: Image.asset(productImage, scale: 4),
              ),
              SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    rawText(title, 16, FontWeight.w500, MainColor.blackColor),
                    SizedBox(height: 10),
                    rawText(
                      '2packs',
                      14,
                      FontWeight.normal,
                      MainColor.blackColor,
                    ),
                  ],
                ),
              ),
              rawText(price, 16, FontWeight.w500, MainColor.blackColor),
            ],
          ),
          SizedBox(height: 16),
          Divider(color: MainColor.whiteColor[400], thickness: 1),
        ],
      ),
    );
  }
}

Text rawText(String title, double size, FontWeight fontWeight, Color color) {
  return Text(
    title,
    style: TextStyle(fontWeight: fontWeight, fontSize: size, color: color),
  );
}
