import 'package:flutter_animated_button/flutter_animated_button.dart';
import 'package:flutter/material.dart';
import 'package:session2/Row2.dart';
import 'package:session2/placCard.dart';

class ExploreEgypt extends StatelessWidget {
  final List<String> filters = [
    "Most Popular",
    "Historical",
    "Beaches",
    "Desert",
  ];

  ExploreEgypt({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: Padding(
          padding: EdgeInsets.zero,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                "Hi,Omar👋",
                style: TextStyle(
                  fontSize: 10,
                  fontWeight: .bold,
                  color: Colors.grey,
                ),
              ),
              Text(
                "Explore Egypt",
                style: TextStyle(fontSize: 20, fontWeight: .bold),
              ),
            ],
          ),
        ),
        actions: [
          CircleAvatar(
            backgroundColor: .fromARGB(255, 176, 204, 234),
            radius: 17,
            child: Text(
              "🤵",
              style: TextStyle(color: Colors.blue, fontSize: 15),
            ),
          ),
        ],
      ),
      body: Padding(
        padding: EdgeInsets.all(15),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row2(filters: filters),
            ),
            Expanded(
              child: ListView(
                children: [
                  placCard(
                    "assets/Pyramd.jpg",
                    "Giza Pyrameds",
                    "Cairo,Egypt",
                    " \$20",
                  ),

                  placCard(
                    "https://upload.wikimedia.org/wikipedia/commons/thumb/6/61/Great_Blue_Hole.jpg/500px-Great_Blue_Hole.jpg",
                    "Blue Hole",
                    "Danab,sinai",
                    " \$50",
                  ),
                  placCard(
                    "assets/oasis.jpg",
                    "Siwa Oasis",
                    "Matrouh,Egypt",
                    " \$40",
                  ),
                  placCard(
                    "https://www.pyramidsdaytour.com/wp-content/uploads/2025/07/Egypt-Luxor-Temple1-SH.jpg",
                    "Luxor Temple",
                    "Luxor,Egypt",
                    " \$35",
                  ),
                  placCard(
                    "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTKD-vwe3jjMBXOuiuIoIOVNy8jBsxg5wcJ_g&s",
                    "Nubian Village",
                    "Aswan,Egypt",
                    " \$45",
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
