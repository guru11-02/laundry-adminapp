import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

import '../manager/service manage.dart';
import 'detail.dart';
class complete extends StatefulWidget {
  const complete({super.key});

  @override
  State<complete> createState() => _completeState();
}

class _completeState extends State<complete> {

  Stream? InfoStream;

  dynamic getInfoinit()async{
    InfoStream = await DatabaseQueryhelper().getallInfo();
    setState(() {

    });
  }
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    getInfoinit();
  }




  Widget allinfo(){
    return StreamBuilder(
      builder: (context , AsyncSnapshot snapshot){
        return snapshot.hasData? ListView.builder(
            itemCount: snapshot.data.docs.length,
            itemBuilder:(context , index){
              DocumentSnapshot documentSnapshot = snapshot.data.docs[index];

              return
                Material(
                  elevation: 5,
                  borderRadius: BorderRadius.circular(10),
                  child: Container(
                      margin: EdgeInsets.all(10),
                      width: MediaQuery.of(context).size.width,
                      decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(10)
                      ),

                      child:
                      InkWell(
                        onTap: (){
                          Navigator.push(context, MaterialPageRoute(builder: (context)=> Details(id: documentSnapshot["id"],
                            date: documentSnapshot["Pickupdate"],
                            time: documentSnapshot["pickuptime"],
                            shop: documentSnapshot["shopname"],
                          )));
                        },
                        child: Card(

                          child: Padding(
                            padding: const EdgeInsets.all(8.0),
                            child:
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [

                                Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text("${documentSnapshot["shopname"]}",style: TextStyle(
                                        fontSize: 20,
                                        fontWeight: FontWeight.bold
                                    ),),
                                    Text("${documentSnapshot["total"]}",style: TextStyle(
                                        fontSize: 20,
                                        fontWeight: FontWeight.bold
                                    ),),
                                  ],
                                ),
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text("Order No - ${documentSnapshot["id"]}",style: TextStyle(
                                        fontSize: 20,
                                        fontWeight: FontWeight.bold
                                    ),),
                                    Text("${documentSnapshot["status"]}",style: TextStyle(
                                        fontSize: 20,
                                        color: Colors.blueAccent,
                                        fontWeight: FontWeight.bold
                                    ),),
                                  ],
                                ),
                                Divider(
                                  thickness: 2,
                                  color: Colors.black,
                                ),
                                Row(
                                  children: [
                                    Padding(
                                      padding: const EdgeInsets.all(8.0),
                                      child: Container(
                                        height: 50,
                                        width: 50,
                                        child: Image.asset("assets/images/doc.jpg",fit: BoxFit.cover,),
                                      ),
                                    ),
                                    Expanded(
                                      child: Divider(
                                        thickness: 2,
                                        color: Colors.grey,
                                      ),
                                    ),
                                    Padding(
                                      padding: const EdgeInsets.all(8.0),
                                      child: Container(
                                        height: 50,
                                        width: 50,
                                        child: Image.asset("assets/images/screen2-1.jpg",fit: BoxFit.fill,),
                                      ),
                                    ),
                                    Expanded(
                                      child: Divider(
                                        thickness: 2,
                                        color: Colors.grey,
                                      ),
                                    ),
                                    Padding(
                                      padding: const EdgeInsets.all(8.0),
                                      child: Container(
                                        height: 50,
                                        width: 50,
                                        child: Image.asset("assets/images/screen1-1.jpg",fit: BoxFit.fill,),
                                      ),
                                    ),
                                    Expanded(
                                      child: Divider(
                                        thickness: 2,
                                        color: Colors.grey,
                                      ),
                                    ),
                                    Padding(
                                      padding: const EdgeInsets.all(8.0),
                                      child: Container(
                                        height: 50,
                                        width: 50,
                                        child: Image.asset("assets/images/screen5-1.jpg",fit: BoxFit.fill,),
                                      ),
                                    ),
                                    Expanded(
                                      child: Divider(
                                        thickness: 2,
                                        color: Colors.grey,
                                      ),
                                    ),
                                    Padding(
                                      padding: const EdgeInsets.all(8.0),
                                      child: Container(
                                        height: 50,
                                        width: 50,
                                        child: Image.asset("assets/images/screen4-1.jpg",fit: BoxFit.fill,),
                                      ),
                                    ),
                                  ],

                                )
                              ],
                            ),
                          ),
                        ),
                      )





                  ),
                );
            } ) : Container();
      },
      stream: InfoStream,
    );
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Expanded(child: allinfo())
          // Material(
          //   elevation: 5,
          //     borderRadius: BorderRadius.circular(10),
          //   child: Container(
          //     margin: EdgeInsets.all(10),
          //     width: MediaQuery.of(context).size.width,
          //     decoration: BoxDecoration(
          //       color: Colors.grey,
          //       borderRadius: BorderRadius.circular(10)
          //     ),
          //     child: Column(
          //       children: [
          //         Text(""),
          //         Text("data"),
          //
          //       ],
          //     ),
          //   ),
          // )
        ],
      ),

    );
  }
}
