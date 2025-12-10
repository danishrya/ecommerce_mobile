import 'package:flutter/material.dart';
import 'package:ecommerce_mobile/preferences/color.dart';

class InputAddress extends StatelessWidget {
  const InputAddress({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 40),
      child: Column(
        children: [
          _buildInput(title: 'Address', hintText: 'JL. H.Isa Gg.Karomah'),
          _buildInput(title: 'City', hintText: 'Enter your city'),
          SizedBox(height: 30),

          Row(
            children: [
              Expanded(
                child: OutlinedButton(
                  onPressed: () {},

                  child: Text('Pay On Delivery'),
                ),
              ),
              SizedBox(width: 50),
              Expanded(
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: MainColor.primaryColor,
                    fixedSize: Size(0, 48),
                  ),
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  child: Text('Cancel'),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildInput({required String title, required String hintText}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 35.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: TextStyle(fontWeight: FontWeight.w500, fontSize: 18),
          ),
          SizedBox(height: 16),
          TextFormField(decoration: InputDecoration(hintText: hintText)),
        ],
      ),
    );
  }
}
