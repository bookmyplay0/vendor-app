import 'dart:developer';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:provider/provider.dart';
import '../models/field_model.dart';
import '../providers/add_field_provider.dart';
import '../providers/my_fields_provider.dart';
import '../utils/constants.dart';
import '../utils/shared_preferences.dart';
import '../utils/size_config.dart';
import 'add_field_page.dart';

class MyFieldsPage extends StatefulWidget {
  const MyFieldsPage({Key? key}) : super(key: key);

  @override
  State<MyFieldsPage> createState() => _MyFieldsPageState();
}

class _MyFieldsPageState extends State<MyFieldsPage> {
  List<FieldData> fields = [];
  List<FieldData> filteredFields = [];

  @override
  void initState() {
    getAllFields();
    super.initState();
  }

  Future<void> getAllFields() async {
    fields = await Provider.of<MyFieldsProvider>(context, listen: false)
        .getAllFields();
    filteredFields = fields;
  }

  searchField(String query) {
    if (query.isEmpty) {
      setState(() => filteredFields = fields);
    }
    final suggestions = fields.where((field) {
      final fieldLower = field.fieldName!.toLowerCase();
      final inputLower = query.toLowerCase();
      return fieldLower.contains(inputLower);
    });
    setState(() => filteredFields = suggestions.toList());
  }

  @override
  Widget build(BuildContext context) {
    final myFieldProvider = Provider.of<MyFieldsProvider>(context);
    SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
        statusBarColor: Colors.white,
        statusBarIconBrightness: Brightness.dark));

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        leading: IconButton(
            onPressed: () {
              Navigator.pop(context);
            },
            icon: const Icon(Icons.arrow_back_rounded,
                color: Color(0xff232329))),
        title: Align(
          alignment: Alignment.centerLeft,
          child: Text('My Fields',
              style: TextStyle(
                  fontSize: 16,
                  color: Color(0xFF232329),
                  fontFamily: 'Poppins',
                  fontWeight: FontWeight.w600)),
        ),
      ),
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(15, 10, 15, 0),
              child: Container(
                height: 50,
                width: SizeConfig.screenWidth * 0.95,
                padding: const EdgeInsets.fromLTRB(20.0, 0.0, 20.0, 0.0),
                decoration: BoxDecoration(
                  color: const Color(0xFFF7F7F7),
                  borderRadius: BorderRadius.circular(12.0),
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: <Widget>[
                    Expanded(
                      child: TextField(
                        onChanged: searchField,
                        decoration: InputDecoration(
                          hintText: "Search by name",
                          hintStyle: TextStyle(
                            fontFamily: 'Poppins',
                            color: Colors.grey.withOpacity(0.7),
                            fontSize: 14.0,
                          ),
                          enabledBorder: InputBorder.none,
                          focusedBorder: InputBorder.none,
                        ),
                      ),
                    ),
                    const SizedBox(width: 15),
                    const Icon(
                      Icons.search,
                      color: Color(0xFFC0C0CF),
                      size: 25,
                    ),
                  ],
                ),
              ),
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(15),
                child: filteredFields.isEmpty
                    ? const Center(
                        child: CircularProgressIndicator(
                          color: primaryOrange,
                        ),
                      )
                    : RefreshIndicator(
                        color: primaryOrange,
                        onRefresh: ()async{
                          getAllFields();
                        },
                      child: ListView.builder(
                          itemBuilder: (context, index) {
                            return fieldsCard(
                              filteredFields[index],
                            );
                          },
                          itemCount: filteredFields.length),
                    ),
              ),
            ),

            if(UserSimplePreference.checkStaffPermission("ADD_FIELD"))
              Align(
                alignment: Alignment.bottomCenter,
                child: GestureDetector(
                  onTap: ()async{
                    await Provider.of<AddFieldProvider>(context,listen: false).clearForm();
                    Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const AddFieldPage(),
                        ));
                  },
                  child: Container(
                    margin: const EdgeInsets.only(bottom: 10),
                    height: SizeConfig.screenHeight * 0.07,
                    width: SizeConfig.screenWidth * 0.95,
                    padding: const EdgeInsets.fromLTRB(20.0, 0.0, 20.0, 0.0),
                    decoration: BoxDecoration(
                      color: const Color(0xFFF15025),
                      borderRadius: BorderRadius.circular(12.0),
                    ),
                    child: const Center(
                      child: Text('Add Field',
                          style: TextStyle(
                              fontSize: 16,
                              color: Colors.white,
                              fontFamily: 'Poppins',
                              fontWeight: FontWeight.w500)),
                    ),
                  ),
                ))
          ],
        ),
      ),
    );
  }

  Widget fieldsCard(FieldData data) {
    return GestureDetector(
      onTap: () {

        Provider.of<MyFieldsProvider>(context, listen: false)
            .fetchCurrentField(data.fieldId, context);
      },
      child: Container(
        width: SizeConfig.screenWidth * 0.9,
        padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 15),
        margin: const EdgeInsets.only(bottom: 15),
        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            color: const Color(0xFFF7F7F7),
            boxShadow: [
              BoxShadow(
                  offset: const Offset(0, 4),
                  blurRadius: 1,
                  spreadRadius: 0,
                  color: const Color(0xFFFFFFFF).withOpacity(0.03))
            ]),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: Row(
                children: [
                  Container(
                    width: SizeConfig.screenHeight * 0.07,
                    height: SizeConfig.screenHeight * 0.07,
                    decoration: BoxDecoration(
                        color: const Color(0xff488CCA),
                        borderRadius: BorderRadius.circular(12),
                        image: DecorationImage(
                            image: CachedNetworkImageProvider(data.fieldImage!),
                            fit: BoxFit.cover),
                        boxShadow: [
                          BoxShadow(
                              offset: const Offset(0, 0.5),
                              blurRadius: 1,
                              spreadRadius: 0,
                              color: const Color(0xFF000000).withOpacity(0.25))
                        ]),
                  ),
                  SizedBox(width: SizeConfig.screenWidth * 0.05),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(data.fieldName,
                            style: const TextStyle(
                                fontSize: 12,
                                color: Color(0xFF1E1E1E),
                                fontFamily: 'Poppins',
                                fontWeight: FontWeight.w600)),
                        Text(data.address,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                                fontSize: 10,
                                color: Color(0xFF606063),
                                fontFamily: 'Poppins',
                                fontWeight: FontWeight.w600)),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(
              width: 10,
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text('Rs.${data.hourlyRate}',
                    style: const TextStyle(
                        fontSize: 12,
                        color: Color(0xFFF15025),
                        fontFamily: 'Poppins',
                        fontWeight: FontWeight.w700)),
                const Text('per hour',
                    style: TextStyle(
                        fontSize: 10,
                        color: Color(0xFF5C5C5C),
                        fontFamily: 'Poppins',
                        fontWeight: FontWeight.w500)),
              ],
            )
          ],
        ),
      ),
    );
  }
}
