import 'package:admin/get_data/Inprogress.dart';
import 'package:admin/get_data/complete.dart';
import 'package:admin/profile/Profile.dart';
import 'package:admin/service.dart';
import 'package:flutter/material.dart';
class Bottom extends StatefulWidget {
  const Bottom({super.key});

  @override
  State<Bottom> createState() => _BottomState();
}

class _BottomState extends State<Bottom> {

  int myindex = 0;

  List<Widget> navigastion = [
    Inprogress(),
    complete(),
    serve(),
    Profile()
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      body: navigastion[myindex],
      bottomNavigationBar: BottomNavigationBar(

          selectedItemColor:Colors.blueAccent ,
          unselectedItemColor: Colors.grey,


          selectedIconTheme: IconThemeData(
              color: Colors.blueAccent
          ),

          unselectedIconTheme: IconThemeData(
              color: Colors.grey
          ),
          onTap: (index){
            setState(() {
              myindex = index;
            });
          },
          currentIndex: myindex,
          items: [
        BottomNavigationBarItem(icon:Icon(Icons.hourglass_top_outlined) ,
            label: "In Progress"
        ),
        BottomNavigationBarItem(icon:Icon(Icons.check_circle) ,
            label: "Completed"
        ),
        BottomNavigationBarItem(icon:Icon(Icons.delivery_dining_outlined) ,
            label: "Our Services"
        ),
        BottomNavigationBarItem(icon:Icon(Icons.person) ,
            label: "Profile"
        ),


      ]),

    );
  }
}
