import 'package:flutter/material.dart';
import 'package:hexcolor/hexcolor.dart';

import '../models/products_list.dart';

class ProductDetails extends StatelessWidget {
  final ProductListModel productListModel;
  const ProductDetails({super.key, required this.productListModel});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: HexColor("#457b9d"),

      body: Column(
        children: [
          Expanded(
            child: Container(
              width: double.infinity,
              decoration: BoxDecoration(
                color: HexColor('#f1faee'),
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(30),
                  bottomRight: Radius.circular(30),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 60,),

                  GestureDetector(
                    onTap: (){Navigator.pop(context);},
                    child: Row(
                      children: [
                        BackButton(color: HexColor("#457b9d"),onPressed: (){Navigator.pop(context);},),
                        Text('Back', style: TextStyle(color: HexColor("#457b9d"), fontWeight: FontWeight.w500, fontSize: 18),)
                      ],
                    ),
                  ),

                  const Spacer(),
                  Center(
                    child: SizedBox(
                      height: MediaQuery.of(context).size.width,
                      width: MediaQuery.of(context).size.width,
                      child: Stack(
                        children: [
                          Center(
                            child: Container(
                              height: MediaQuery.of(context).size.width*0.6,
                              width: MediaQuery.of(context).size.width*0.6,
                              decoration: const BoxDecoration(
                                color: Colors.white,
                                shape: BoxShape.circle
                              ),
                            ),
                          ),

                          Center(
                            child: SizedBox(
                              height: MediaQuery.of(context).size.width,
                              width: MediaQuery.of(context).size.width,
                              child: Image.network(productListModel.image??"", fit: BoxFit.cover,),
                            ),
                          ),
                          
                        ],
                      ),
                    ),
                  ),
                  const Spacer(),

                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: Text(productListModel.title??"",
                      style: TextStyle(color: HexColor("#457b9d"), fontWeight: FontWeight.bold, fontSize: 22),),
                  ),


                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                    child: Text(productListModel.description??"",
                      style: TextStyle(color: HexColor("#457b9d").withOpacity(0.7), fontWeight: FontWeight.w500, fontSize: 16),),
                  ),

                  const SizedBox(height: 10,),
                ],
              ),
            ),
          ),

          Container(
            height: 50,
            margin: const EdgeInsets.all(40),
            width: double.infinity,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: HexColor('##a9dbdc'),
              borderRadius: BorderRadius.circular(100)
            ),
            child: Text("BUY NOW ₹${productListModel.price.toString()}",
            style: TextStyle(color: HexColor("#457b9d"), fontSize: 20, fontWeight: FontWeight.bold),),
          )
        ],
      ),
    );
  }
}
