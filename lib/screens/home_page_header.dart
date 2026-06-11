import 'package:flutter/material.dart';
import 'package:hexcolor/hexcolor.dart';


class HomePageHeader extends StatelessWidget {
  final TextEditingController searchController;
  final Function(String) onChange;
  const HomePageHeader({super.key, required this.searchController, required this.onChange});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 180,
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Hye. Code Craft',
            style: TextStyle(color: HexColor('#f1faee'), fontWeight: FontWeight.bold, fontSize: 24),),

          Container(
            margin: const EdgeInsets.only(top: 30),
            padding: const EdgeInsets.fromLTRB(12, 6, 12, 0),
            decoration: BoxDecoration(
                color: HexColor('#f1faee'),
                borderRadius: BorderRadius.circular(8)
            ),
            child: TextField(
              controller: searchController,
              onChanged: onChange,
              decoration: InputDecoration(
                  hintText: "Search here...",
                  border: InputBorder.none,
                  suffixIcon: Icon(Icons.search, color: HexColor("#457b9d"),)
              ),
            ),
          )
        ],
      ),
    );
  }
}
