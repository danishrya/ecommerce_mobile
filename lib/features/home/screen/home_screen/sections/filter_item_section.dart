part of '../home_screen.dart';

class FilterItemSection extends StatelessWidget {
  const FilterItemSection({
    super.key,
    required this.category,
  });

  final List<String> category;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(
      height: 25,
      child: ListView.separated(
        shrinkWrap: true,
        scrollDirection: Axis.horizontal,
        itemBuilder: (BuildContext context, int index) {
          return Text(
            category[index],
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
          );
        },
        separatorBuilder: (BuildContext context, int index) {
          return SizedBox(width: 26);
        },
        itemCount: category.length,
      ),
    ),
    SizedBox(height: 24),
    SizedBox(
      height: 182,
      child: ListView(
        clipBehavior: Clip.none,
        shrinkWrap: true,
        scrollDirection: Axis.horizontal,
        children: [
          FoodItem(
            item: ItemFoodModel(
              imagepath: "assets/images/bagie1.png",
              name: "Quinoa fruit salad",
              price: "Rp 10.000",
              bgcolor: Color(0xffffffff),
            ),
          ),
          FoodItem(
            item: ItemFoodModel(
              imagepath: "assets/images/bagie1.png",
              bgcolor: Color(0xffffffff),
              name: "Tropical fruit salad",
              price: "Rp 10.000",
            ),
          ),
          FoodItem(
            item: ItemFoodModel(
              imagepath: "assets/images/bagie1.png",
              bgcolor: Color(0xffffffff),
              name: "Tropical fruit salad",
              price: "Rp 10.000",
            ),
          ),
          FoodItem(
            item: ItemFoodModel(
              imagepath: "assets/images/bagie1.png",
              bgcolor: Color(0xffffffff),
              name: "Tropical fruit salad",
              price: "Rp 10.000",
            ),
          ),
        ],
      ),
    ),
      ],
    );
  }
}