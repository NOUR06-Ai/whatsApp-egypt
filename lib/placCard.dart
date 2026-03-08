import 'package:flutter/material.dart';
import 'package:flutter_animated_button/flutter_animated_button.dart';

Widget placCard(String img, String title, String location, String price) {
  return Card(
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
    elevation: 5,
    child: Padding(
      padding: EdgeInsets.all(10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(20),
            // child: Image.network(
            //   img,
            //   height: 200,
            //   width: double.infinity,
            //   fit: BoxFit.cover,
            // ),
            child: image(img),
          ),
          SizedBox(width: 10),
          Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: TextStyle(fontSize: 20, fontWeight: .bold)),
              Row(
                children: [
                  Icon(Icons.location_on, color: Colors.grey, size: 20),
                  SizedBox(width: 5),
                  Text(location, style: TextStyle(color: Colors.grey)),
                  Spacer(),
                  //Padding(padding: EdgeInsets.all(10)),
                  AnimatedButton(
                    height: 50,
                    width: 120,
                    text: ' Book $price',
                    isReverse: true,
                    selectedTextColor: Colors.indigo,
                    transitionType: TransitionType.LEFT_TO_RIGHT,
                    //  textStyle: submitTextStyle,
                    backgroundColor: .fromARGB(255, 0, 150, 136),
                    borderColor: .fromARGB(255, 0, 150, 136),
                    borderRadius: 20,
                    borderWidth: 1,
                    onPress: () {},
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    ),
  );
}

Widget image(String img) {
  if (img.startsWith("http")) {
    return Image.network(
      img,
      height: 200,
      width: double.infinity,
      fit: BoxFit.cover,
    );
  } else {
    return Image.asset(
      img,
      height: 200,
      width: double.infinity,
      fit: BoxFit.cover,
    );
  }
}
