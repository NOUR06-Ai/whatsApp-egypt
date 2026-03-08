import 'package:flutter/material.dart';
import 'package:session2/ExploreEgypt.dart';
import 'package:session2/list1.dart';
import 'package:session2/list_view.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(debugShowCheckedModeBanner: false, home: ExploreEgypt());
  }
}

class whatsApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "WhatsApp",
          style: TextStyle(
            color: Colors.white,
            fontSize: 17,
            fontWeight: .bold,
          ),
        ),
        backgroundColor: Color.fromARGB(255, 7, 94, 84),
        actions: [
          Icon(Icons.search, size: 25, color: Colors.white),
          Icon(Icons.more_vert, color: Colors.white, size: 25),
        ],
      ),
      body: Column(
        children: [
          Container(
            height: 60,
            padding: EdgeInsets.all(10),
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  CustCont(text: "All", color: .fromARGB(255, 231, 252, 227)),
                  SizedBox(width: 10),
                  CustCont(
                    text: "Unread",
                    color: .fromARGB(255, 238, 238, 238),
                  ),
                  SizedBox(width: 10),
                  CustCont(
                    text: "Groups",
                    color: .fromARGB(255, 238, 238, 238),
                  ),
                  SizedBox(width: 10),
                  CustCont(
                    text: "Frineds",
                    color: .fromARGB(255, 238, 238, 238),
                  ),
                  SizedBox(width: 10),
                  CustCont(text: "Work", color: .fromARGB(255, 238, 238, 238)),
                  SizedBox(width: 10),
                  CustCont(
                    text: "Family",
                    color: .fromARGB(255, 238, 238, 238),
                  ),
                  SizedBox(width: 10),
                  CustCont(
                    text: "College",
                    color: .fromARGB(255, 238, 238, 238),
                  ),
                  SizedBox(width: 10),
                  CustCont(
                    text: "Community",
                    color: .fromARGB(255, 238, 238, 238),
                  ),
                ],
              ),
            ),
          ),
          Expanded(
            child: ListView(
              children: [
                List_view(),
                List_view(),
                List_view(),
                List_view(),
                List_view(),
                List_view(),
                List_view(),
                List_view(),
                List_view(),
                List_view(),
              ],
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Color.fromARGB(255, 29, 170, 97),
        onPressed: () {},
        child: Icon(Icons.message, color: Colors.white),
      ),
    );
  }
}
