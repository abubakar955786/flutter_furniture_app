import 'package:flutter/material.dart';
import 'package:flutter_furniture_app/api_services/api_services.dart';
import 'package:flutter_furniture_app/screens/product_details.dart';
import 'package:hexcolor/hexcolor.dart';
import '../models/products_list.dart';
import 'home_page_header.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {

  final TextEditingController searchController = TextEditingController();

  List<ProductListModel> productListModel = [];
  List<ProductListModel> filterProducts = [];

  bool loading = true;

  void getProducts () {
    ApiServices().getProducts().then((value){
      productListModel = value!;
      loading = false;
      setState(() {});
    }).onError((err, s){
      print('Error ==> ${err.toString()}');
    });

  }

  @override
  void initState() {
    getProducts ();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {

    if(searchController.text.isEmpty){
      filterProducts = productListModel;
    } else {
      filterProducts = productListModel.where((product) => product.title!.toLowerCase().contains(searchController.text.toLowerCase())).toList();
    }


    return Scaffold(
      backgroundColor: HexColor("#457b9d"),

      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
             HomePageHeader(
               searchController: searchController,
               onChange: (String value) { setState(() {}); },),

            Expanded(
              child: Container(
                //padding: const EdgeInsets.symmetric(vertical: 30),
                decoration: BoxDecoration(
                    color: HexColor('#f1faee'),
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(30),
                    topRight: Radius.circular(30),
                  )
                ),

                child: Visibility(
                  visible: loading == false,
                  replacement: Center(child: CircularProgressIndicator(color: HexColor("#457b9d"),),),
                  child: Visibility(
                    visible: filterProducts.isNotEmpty,
                    replacement:  Center(child: Text('No Product Found!', style: TextStyle(color: HexColor("#457b9d"), fontSize: 18, fontWeight: FontWeight.w500),)),
                    child: ListView.separated(
                      itemCount: filterProducts.length,
                      padding: const EdgeInsets.symmetric(vertical: 30, horizontal: 20),
                      shrinkWrap: true,
                      separatorBuilder: (context, index) => const SizedBox(height: 30,),
                      itemBuilder: (context, index){
                        return GestureDetector(
                          onTap: (){
                            Navigator.push(context, MaterialPageRoute(builder: (context) =>
                                ProductDetails(productListModel: filterProducts[index],)));
                          },
                          child: Container(
                            height: 200,
                            alignment: Alignment.bottomCenter,
                            width: double.infinity,
                            child: Stack(
                              children: [
                                Align(
                                  alignment: Alignment.bottomLeft,
                                  child: Container(
                                    height: 150,
                                    alignment: Alignment.centerLeft,
                                    width: double.infinity,
                                    decoration: BoxDecoration(
                                        color: HexColor('##a9dbdc'),
                                        borderRadius:  BorderRadius.circular(30)
                                    ),
                                    child: Column(
                                      mainAxisAlignment: MainAxisAlignment.center,
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Padding(
                                          padding: const EdgeInsets.only(left: 20, top: 50),
                                          child: Text(filterProducts[index].title??"",
                                          style: TextStyle(color: HexColor("#457b9d"), fontSize: 20, fontWeight: FontWeight.w500),),
                                        ),
                    
                                        const Spacer(),
                    
                                        Container(
                                          height: 40,
                                          width: 100,
                                         alignment: Alignment.center,
                                         decoration: BoxDecoration(
                                           borderRadius: const BorderRadius.only(
                                             topRight: Radius.circular(30)
                                           ),
                                           color: HexColor("#457b9d")
                                         ),
                                          child: Text("₹${filterProducts[index].price.toString()}",
                    
                                          style: TextStyle(color: HexColor('#f1faee'), fontWeight: FontWeight.bold, fontSize: 16),),
                                        )
                                      ],
                                    ),
                                  ),
                                ),
                    
                                Align(
                                  alignment: Alignment.topRight,
                                  child: SizedBox(
                                    height: 200,
                                    width: 200,
                                    child: Image.network(filterProducts[index].image??""),
                                  ),
                                )
                              ],
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
