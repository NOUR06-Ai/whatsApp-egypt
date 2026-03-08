import 'dart:developer';

import 'package:flutter/material.dart';

class Row2 extends StatelessWidget {
  const Row2({super.key, required this.filters});

  final List<String> filters;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: List.generate(filters.length, (index) {
        return Padding(
          padding: EdgeInsets.only(right: 10),
          child: MaterialButton(
            color: index == 0 ? .fromARGB(255, 0, 150, 136) : Colors.white,
            shape: StadiumBorder(
              side: BorderSide(color: .fromARGB(255, 0, 150, 136)),
            ),
            onPressed: () {
              log(filters[index]);
            },
            child: Text(
              filters[index],
              style: TextStyle(
                color: index == 0 ? Colors.white : .fromARGB(255, 0, 150, 136),
              ),
            ),
          ),
        );
      }).toList(),
    );
  }
}
