import 'package:flutter/material.dart';

class List_view extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: CircleAvatar(backgroundImage: AssetImage("assets/img.png")),
      title: Text("Ahmed Mohamrd", style: TextStyle(fontWeight: .bold)),
      subtitle: Text("السلام عليكم ازيك يا هندسه"),
      trailing: Text("10:30 PM"),
    );
  }
}
