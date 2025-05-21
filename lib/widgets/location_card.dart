import 'package:flutter/material.dart';

class LocationCard extends StatelessWidget {
  const LocationCard({required this.location, super.key});
  final String location;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(15, 0, 15, 0),
      margin: const EdgeInsets.only(top: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(location,
              style: const TextStyle(
                  fontSize: 13,
                  color: Color(0xFF1E1E1E),
                  fontFamily: 'Poppins',
                  fontWeight: FontWeight.w400)),
          const Divider(color: Color(0xFF9EA3A7), thickness: 1),
        ],
      ),
    );
  }
}
