import 'package:flutter/material.dart';
import 'package:futsal_arena_vendor/models/field_model.dart';

class FieldProvider extends ChangeNotifier {
  List<FieldModel> fields = [
    FieldModel(
        fieldName: "Sports discovery",
        imageUrl:
            "https://tiimg.tistatic.com/fp/1/006/973/box-cricket-construction-service-183.jpg",
        area: "Vaishali Nagar, Hyderabad",
        pricePerHour: 399),
    FieldModel(
        fieldName: "One Arena Sports",
        imageUrl:
            "http://www.thanacitycountryclub.com/admin/uploads/page/61508278591034639472.jpg",
        area: "Karmanghat, Hyderabad",
        pricePerHour: 499),
    FieldModel(
        fieldName: "Champions6 Box Cricket",
        imageUrl:
            "https://media.hudle.in/venues/9a188a90-89c2-4926-b7d4-a2ffefe9e18a/photo/768daaf10865fd94374a64f349091d9ae1714913",
        area: "Bahadarpura, Hyderabad",
        pricePerHour: 349),
  ];
}
