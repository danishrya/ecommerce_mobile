
part of '../home_screen.dart';
class RecomendedComboSection extends StatelessWidget {
  const RecomendedComboSection({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "Recommended Combo",
          style: TextStyle(fontSize: 22, fontWeight: FontWeight.w500),
        ),
        SizedBox(height: 14),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            FoodItem(
              item: ItemFoodModel(
                imagepath: "assets/images/bagie1.png",
                name: "Honey lime combo",
                price: "Rp 2.000",
                bgcolor: Color(0xffffffff),
              ),
            ),
            FoodItem(
              item: ItemFoodModel(
                imagepath: "assets/images/bagie1.png",
                name: "Berry mango combo",
                price: "Rp 8.000",
                bgcolor: Color(0xffffffff),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
