import 'package:admin/manager/toast.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

import '../manager/service manage.dart';
import 'detail.dart';
class Inprogress extends StatefulWidget {
  const Inprogress({super.key});

  @override
  State<Inprogress> createState() => _InprogressState();
}

class _InprogressState extends State<Inprogress> {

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

  TextEditingController status = TextEditingController();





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

                          Navigator.push(context, MaterialPageRoute(builder: (context)=>Details(id:documentSnapshot["id"] ,
                            date: documentSnapshot["Pickupdate"], time: documentSnapshot["pickuptime"],shop: documentSnapshot["shopname"],)));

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
                                        Row(
                                          children: [
                                            Text("Order No - ${documentSnapshot["id"]}",style: TextStyle(
                                                fontSize: 20,
                                                fontWeight: FontWeight.bold
                                            ),),

                                          ],
                                        ),
                                        Row(
                                          children: [
                                            IconButton(onPressed: (){
                                              setState(() {
                                                status.text = documentSnapshot["status"];
                                                editStatus(documentSnapshot["id"]);
                                              });

                                            },
                                                icon: Icon(Icons.edit,size: 25,),),
                                            Text("${documentSnapshot["status"]}",style: TextStyle(
                                                fontSize: 20,
                                                color: Colors.blueAccent,
                                                fontWeight: FontWeight.bold
                                            ),),
                                          ],
                                        )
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

        ],
      ),

    );
  }


  Future editStatus(String id){
    return showDialog(context: context,
        builder: (context)=>AlertDialog(
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text("Update Status",style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold
              ),),

              Padding(
                padding: const EdgeInsets.all(8.0),
                child: TextFormField(
                  controller: status,
                  decoration: InputDecoration(
                    hintText: "Update Status",

                  ),
                ),
              ),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.blueAccent
                      ),
                      onPressed: ()async{
                        Map<String , dynamic> updatedetails = {
                          "status":status.text,
                          "id":id
                        };
                        await DatabaseQueryhelper().updatedetails(id, updatedetails).then((value){
                          Message.show(
                            meassage: "Updated"
                          );
                          Navigator.pop(context);
                        });
                      },
                      child: Text("Update",style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                        fontSize: 20
                      ),)),
                  ElevatedButton(
                      style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.blueAccent
                      ),
                      onPressed: (){
                        Navigator.of(context).pop();
                      },
                      child: Text("Cancel",style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                          fontSize: 20
                      ),))
                ],
              )

            ],
          ),
        ));
  }

}
