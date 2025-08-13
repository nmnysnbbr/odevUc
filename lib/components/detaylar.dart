import 'package:flutter/material.dart';

class Detaylar extends StatelessWidget {
  final String title;
  final String title2;
  const Detaylar({super.key,required this.title,required this.title2});

  @override
  Widget build(BuildContext context) {
    return  Padding(
      padding:
      const EdgeInsets.only(left: 16.0, right: 16.0, bottom: 4.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: TextStyle(
                color: Colors.black,
                fontWeight: FontWeight.bold,
                fontSize: 12),
          ),
          // Spacer(), //space beetween gibi çalışır
          Text(
            title2,
            style: TextStyle(
                color: Colors.black,
                fontWeight: FontWeight.bold,
                fontSize: 12),
          ),
        ],
      ),
    );
  }
}
