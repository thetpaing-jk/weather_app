import 'package:flutter/material.dart';

class ForcastCard extends StatelessWidget {
  final String day;
  final String image;
  final double temC;
  const ForcastCard ({super.key, required this.day, required this.image, required this.temC});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 130,
      child: Card(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
                                        children:[
                                          Text(day,style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500, color:Color.fromARGB(255, 105, 101, 101) ),),
                                          const SizedBox(height: 15,),
                                          Image.network(
                                            'https:$image',
                                            width: 40,
                                            height: 40,
                                          ),
                                          const SizedBox(height: 15,),
                                          Text("$temC°C",style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500, color:Color.fromARGB(255, 105, 101, 101) ),)
                                        ]
                                      ),
        ),
      ),
    );
  }
}