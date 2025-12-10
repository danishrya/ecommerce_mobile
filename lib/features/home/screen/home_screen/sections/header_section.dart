part of '../home_screen.dart';

class HeaderSection extends StatelessWidget {
  const HeaderSection({super.key, required this.name});

  final String? name;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Icon(CustomIcon.group, size: 14),
            Column(
              children: [
                Icon(CustomIcon.vector, color: MainColor.primaryColor),
                Text("My basket", style: TextStyle(fontSize: 10)),
              ],
            ),
          ],
        ),
        SizedBox(height: 30),
        Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Text(
              "Hello $name, OOTD-nya Apa Hari Ini?",
              style: TextStyle(fontSize: 18),
            ),
          ],
        ),
      ],
    );
  }
}
