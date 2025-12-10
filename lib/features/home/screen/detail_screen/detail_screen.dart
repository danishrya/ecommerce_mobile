import 'package:ecommerce_mobile/features/cart/screens/cart_screen.dart';
import 'package:ecommerce_mobile/preferences/color.dart';
import 'package:flutter/material.dart';

part 'sections/header_detail.dart';

class DetailScreen extends StatefulWidget {
  const DetailScreen({super.key});

  @override
  State<DetailScreen> createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailScreen> {
  bool isFavorite = false;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Ganti warna background Scaffold menjadi primaryColor atau hapus
      backgroundColor: MainColor.primaryColor,
      body: SingleChildScrollView(
        child: Column(
          children: [
            Container(
              height: MediaQuery.of(context).size.height * 0.4,
              decoration: BoxDecoration(color: MainColor.primaryColor),
              child: HeaderDetail(),
            ),
            Container(
              height: MediaQuery.of(context).size.height * 0.6,
              padding: EdgeInsets.only(top: 30, left: 24, right: 24),
              decoration: BoxDecoration(
                color: Color(0xffffffff),
                borderRadius: BorderRadius.only(
                  topRight: Radius.circular(30),
                  topLeft: Radius.circular(30),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(
                    "Bagie Pants",
                    style: TextStyle(fontWeight: FontWeight.w500, fontSize: 27),
                  ),
                  SizedBox(height: 30),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          Container(
                            padding: EdgeInsets.all(2),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(100),
                              color: Color(0xffFFFFFF),
                              border: Border.all(color: Color(0xff111111)),
                            ),
                            child: Icon(Icons.remove),
                          ),
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 20),
                            child: Text("1", style: TextStyle(fontSize: 22)),
                          ),
                          Container(
                            padding: EdgeInsets.all(2),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(100),
                              color: MainColor.primaryColor[200],
                            ),
                            child: Icon(
                              Icons.add,
                              color: MainColor.primaryColor[400],
                            ),
                          ),
                        ],
                      ),
                      Text(
                        "Rp 150.000",
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 30),
                  Divider(color: Colors.grey.withOpacity(0.5), thickness: 0.5),
                  SizedBox(height: 20),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "One Pack Contains:",
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      Container(
                        height: 2,
                        width: 153,
                        decoration: BoxDecoration(
                          color: MainColor.primaryColor[200],
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 16),
                  Text("cutton,polyester.", style: TextStyle(height: 1.5)),
                  SizedBox(height: 5),
                  Divider(color: Colors.grey.withOpacity(0.5), thickness: 0.5),
                  SizedBox(height: 5),
                  Text(
                    "If you are looking for a new fresh style from skena or bagie checkout this!!!",
                    style: TextStyle(height: 1.5),
                  ),
                  SizedBox(height: 28),
                  Row(
                    children: [
                      Container(
                        padding: EdgeInsets.all(13),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(100),
                          color: MainColor.primaryColor[200],
                        ),
                        child: GestureDetector(
                          onTap: () {
                            setState(() {
                              isFavorite = !isFavorite;
                            });
                          },
                          child: Icon(
                            isFavorite
                                ? Icons.favorite
                                : Icons.favorite_border_rounded,
                            size: 26,
                            color: MainColor.primaryColor[200],
                          ),
                        ),
                      ),
                      SizedBox(width: 15),
                      Expanded(
                        child: ElevatedButton(
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => CartScreen(),
                              ),
                            );
                          },
                          child: const Text("Add to basket"),
                          style: ElevatedButton.styleFrom(
                            fixedSize: const Size(0, 60),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}


