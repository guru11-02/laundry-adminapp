import 'package:flutter/material.dart';
class serve extends StatefulWidget {
  const serve({super.key});

  @override
  State<serve> createState() => _serveState();
}

class _serveState extends State<serve> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
          margin: EdgeInsets.all(10),
          child: SingleChildScrollView(
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Card(
                    color: Colors.white,
                    child: Row(
                      mainAxisAlignment:MainAxisAlignment.center,
                      children: [
                        Column(
                          children: [
                            Text("Wash & Fold",style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 20,
                                color: Colors.blueAccent
                            ),),
                            Text("48 Hours",style: TextStyle(
                              fontSize: 18,
                            ),)
                          ],

                        ),
                        SizedBox(
                          width: 100,
                        ),
                        Container(
                          height: 100,
                          width: 100,
                          child: Image.asset("assets/images/wash_cloth.jpg",fit: BoxFit.fill,),
                        )
                      ],
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Card(
                    color: Colors.white,
                    child: Row(
                      mainAxisAlignment:MainAxisAlignment.center,
                      children: [
                        Column(
                          children: [
                            Text("Wash & iron",style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 20,
                                color: Colors.blueAccent
                            ),),
                            Text("48 Hours",style: TextStyle(
                              fontSize: 18,
                            ),)
                          ],

                        ),
                        SizedBox(
                          width: 100,
                        ),
                        Container(
                          height: 100,
                          width: 100,
                          child: Image.asset("assets/images/shotter.jpg",fit: BoxFit.fill,),
                        )
                      ],
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Card(
                    color: Colors.white,
                    child: Row(
                      mainAxisAlignment:MainAxisAlignment.center,
                      children: [
                        Column(
                          children: [
                            Text("Dry Clean",style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 20,
                                color: Colors.blueAccent
                            ),),
                            Text("48 Hours",style: TextStyle(
                              fontSize: 18,
                            ),)
                          ],

                        ),
                        SizedBox(
                          width: 100,
                        ),
                        Container(
                          height: 100,
                          width: 100,
                          child: Image.asset("assets/images/cort.jpg",fit: BoxFit.fill,),
                        )
                      ],
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Card(
                    color: Colors.white,
                    child: Row(
                      mainAxisAlignment:MainAxisAlignment.center,
                      children: [
                        Column(
                          children: [
                            Text("Premium Wash",style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 20,
                                color: Colors.blueAccent
                            ),),
                            Text("48 Hours",style: TextStyle(
                              fontSize: 18,
                            ),)
                          ],

                        ),
                        SizedBox(
                          width: 100,
                        ),
                        Container(
                          height: 100,
                          width: 100,
                          child: Image.asset("assets/images/washing.jpg",fit: BoxFit.fill,),
                        )
                      ],
                    ),
                  ),
                )

              ],
            ),
          )
      ),

    );
  }
}
