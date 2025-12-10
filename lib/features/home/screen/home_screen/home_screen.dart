import 'package:ecommerce_mobile/preferences/color.dart';
import 'package:ecommerce_mobile/preferences/customIcon_icons.dart';
import 'package:ecommerce_mobile/features/home/widget/food_item.dart';
import 'package:ecommerce_mobile/features/home/model/item_food_model.dart';
import 'package:flutter/material.dart';

part 'sections/header_section.dart';
part 'sections/recomended_combo_section.dart';
part 'sections/filter_item_section.dart';

class HomeScreen extends StatelessWidget {
  HomeScreen({super.key, required this.name});

  final String? name;

  final List<String> category = [
    "Hottest",
    "Popular",
    "New combo",
    "Top",
    "Most Like",
    "Recently Added",
    "Newest",
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ListView(
        padding: EdgeInsets.symmetric(vertical: 40, horizontal: 20),
        children: [
          HeaderSection(name: name),
          
          SizedBox(height: 37),
          Row(
            children: [
              Expanded(
                child: TextField(
                  decoration: InputDecoration(
                    hintText: "Search",
                    prefixIcon: Icon(Icons.search),
                  ),
                ),
              ),
              SizedBox(width: 10),
              IconButton(
                icon: Icon(CustomIcon.equalizer, color: Color(0xff000000)),
                onPressed: () {},
              ),
            ],
          ),
          SizedBox(height: 37),
          RecomendedComboSection(),
          SizedBox(height: 60),
          FilterItemSection(category: category)
        ],
      ),
    );
  }
}




