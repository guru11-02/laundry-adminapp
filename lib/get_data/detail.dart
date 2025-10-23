import 'package:flutter/material.dart';
class Details extends StatefulWidget {

  String id;
  String date;
  String time;
  String shop;

  Details({super.key,
    required this.id,
    required this.date,
    required this.time,
    required this.shop
  });

  @override
  State<Details> createState() => _DetailsState();
}

class _DetailsState extends State<Details> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Order Detail",style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold
        ),),
        centerTitle: true,
      ),
      body: Column(
        children: [
          Card(
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                crossAxisAlignment:CrossAxisAlignment.start ,
                children: [
                  Text("Order No - ${widget.id}",style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold
                  ),),
                  Text("${widget.date} ${widget.time}",style: TextStyle(
                      fontSize: 18,
                      color: Colors.grey
                  ),),
                  Divider(
                    thickness: 2,
                    color: Colors.black,
                  ),
                  Text("Items",style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),),
                  Divider(
                    thickness: 2,
                    color: Colors.black,
                  ),
                  Text("Wash & fold",style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(" 2x T-Shirt - (Men)",style: TextStyle(
                            fontSize: 18,
                          ),),
                          Text(" 5x Truser - (Men)",style: TextStyle(
                            fontSize: 18,
                          ),),
                          Text(" 1x Jeans (Men)",style: TextStyle(
                            fontSize: 18,
                          ),),
                        ],
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(""),
                          Text(" ₹10.0",style: TextStyle(
                              fontSize: 18,
                              color: Colors.grey
                          ),),

                          Text(" ₹10.0",style: TextStyle(
                              fontSize: 18,
                              color: Colors.grey
                          ),),
                          Text(" ₹10.0",style: TextStyle(
                              fontSize: 18,
                              color: Colors.grey
                          ),),
                        ],
                      )
                    ],
                  ),

                  Text("Wash & fold",style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(" 2x T-Shirt - (Women)",style: TextStyle(
                            fontSize: 18,
                          ),),
                          Text(" 5x Shirt - (Women)",style: TextStyle(
                            fontSize: 18,
                          ),),
                          Text(" 1x Jeans (Women)",style: TextStyle(
                            fontSize: 18,
                          ),),
                        ],
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(""),
                          Text(" ₹10.0",style: TextStyle(
                              fontSize: 18,
                              color: Colors.grey
                          ),),

                          Text(" ₹10.0",style: TextStyle(
                              fontSize: 18,
                              color: Colors.grey
                          ),),
                          Text(" ₹10.0",style: TextStyle(
                              fontSize: 18,
                              color: Colors.grey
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
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text("Sub Total",style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold
                      ),),
                      Text("₹220.50",style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold
                      ),)

                    ],
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text("Tax",style: TextStyle(
                          fontSize: 18,
                          color: Colors.grey
                      ),),
                      Text("₹20.25",style: TextStyle(
                          fontSize: 18,
                          color: Colors.grey
                      ),)

                    ],
                  ),

                  Divider(
                    thickness: 2,
                    color: Colors.black,
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text("Total",style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold
                      ),),
                      Text("₹240.75",style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold
                      ),)

                    ],
                  )

                ],
              ),
            ),

          ),
          SizedBox(
            height: 20,
          ),

          Card(
            child:Padding(
              padding: const EdgeInsets.all(8.0),
              child: Row(
                children: [
                  Column(
                    children: [
                      Container(
                          width: 100,
                          height:100,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                          ),
                          child: Image.asset("assets/images/screen2-1.jpg")),


                    ],
                  ),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text("Order Status",style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),),
                        Text("This order is out for delivery",style: TextStyle(
                          fontSize: 18,
                          color: Colors.grey,
                        ),),
                        InkWell(
                          onTap: (){
                          },
                          child: Text("View Details",style: TextStyle(
                            fontSize: 18,
                            color: Colors.blue,
                            fontWeight: FontWeight.bold,
                          ),),
                        ),
                      ],
                    ),
                  )
                ],
              ),
            ),
          )
        ],
      ),
    );
  }
}
