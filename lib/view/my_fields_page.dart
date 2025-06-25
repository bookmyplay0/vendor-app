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
        elevation: 0,
        leading: IconButton(
            onPressed: () {
              Navigator.pop(context);
            },
            icon:
                const Icon(Icons.arrow_back_rounded, color: Color(0xff232329))),
        title: Align(
          alignment: Alignment.centerLeft,
          child: Text('My Fields',
              style: textStyle(
                  fontSize: 18,
                  color: const Color(0xFF232329),
                  fontWeight: FontWeight.w700)),
        ),
      ),
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(18, 14, 18, 0),
              child: Container(
                height: 48,
                width: double.infinity,
                padding: const EdgeInsets.symmetric(horizontal: 18.0),
                decoration: BoxDecoration(
                  color: const Color(0xFFF7F7F7),
                  borderRadius: BorderRadius.circular(16.0),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.04),
                      blurRadius: 8,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: <Widget>[
                    Expanded(
                      child: TextField(
                        onChanged: searchField,
                        style: textStyle(fontSize: 15, color: Colors.black),
                        decoration: InputDecoration(
                          hintText: "Search by name",
                          hintStyle: textStyle(
                            color: Colors.grey.withOpacity(0.7),
                            fontSize: 14.0,
                            fontWeight: FontWeight.w400,
                          ),
                          border: InputBorder.none,
                          enabledBorder: InputBorder.none,
                          focusedBorder: InputBorder.none,
                          isDense: true,
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    const Icon(
                      Icons.search,
                      color: Color(0xFFC0C0CF),
                      size: 24,
                    ),
                  ],
                ),
              ),
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(18),
                child: filteredFields.isEmpty
                    ? Center(
                        child: Text(
                          'No fields found',
                          style: textStyle(
                            fontSize: 16,
                            color: Colors.grey[500],
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      )
                    : RefreshIndicator(
                        color: primaryOrange,
                        onRefresh: () async {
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
            if (UserSimplePreference.checkStaffPermission("ADD_FIELD"))
              Padding(
                padding: const EdgeInsets.only(bottom: 16, left: 18, right: 18),
                child: SizedBox(
                  width: double.infinity,
                  height: SizeConfig.screenHeight * 0.065,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFFF15025),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                      elevation: 2,
                    ),
                    onPressed: () async {
                      await Provider.of<AddFieldProvider>(context,
                              listen: false)
                          .clearForm();
                      Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const AddFieldPage(),
                          ));
                    },
                    child: Text('Add Field',
                        style: textStyle(
                          fontSize: 16,
                          color: Colors.white,
                          fontWeight: FontWeight.w600,
                        )),
                  ),
                ),
              )
          ],
        ),
      ),
    );
  }

  Widget fieldsCard(FieldData data) {
    String capitalize(String s) =>
        s.isNotEmpty ? s[0].toUpperCase() + s.substring(1) : s;
    return GestureDetector(
      onTap: () {
        Provider.of<MyFieldsProvider>(context, listen: false)
            .fetchCurrentField(data.fieldId, context);
      },
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
        margin: const EdgeInsets.only(bottom: 18),
        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            color: Colors.white,
            boxShadow: [
              BoxShadow(
                  offset: const Offset(0, 6),
                  blurRadius: 18,
                  spreadRadius: 0,
                  color: const Color(0xFF000000).withOpacity(0.07))
            ]),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Container(
              width: SizeConfig.screenHeight * 0.075,
              height: SizeConfig.screenHeight * 0.075,
              decoration: BoxDecoration(
                  color: const Color(0xff488CCA),
                  borderRadius: BorderRadius.circular(16),
                  image: DecorationImage(
                      image: CachedNetworkImageProvider(data.fieldImage!),
                      fit: BoxFit.cover),
                  boxShadow: [
                    BoxShadow(
                        offset: const Offset(0, 1),
                        blurRadius: 2,
                        spreadRadius: 0,
                        color: const Color(0xFF000000).withOpacity(0.10))
                  ]),
            ),
            SizedBox(width: SizeConfig.screenWidth * 0.055),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(capitalize(data.fieldName),
                      style: textStyle(
                          fontSize: 16,
                          color: const Color(0xFF1E1E1E),
                          fontWeight: FontWeight.w700)),
                  SizedBox(height: 6),
                  Text(capitalize(data.address),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: textStyle(
                          fontSize: 13,
                          color: const Color(0xFF606063),
                          fontWeight: FontWeight.w500)),
                ],
              ),
            ),
            SizedBox(width: 16),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text('Rs.${data.hourlyRate}',
                    style: textStyle(
                        fontSize: 16,
                        color: const Color(0xFFF15025),
                        fontWeight: FontWeight.w700)),
                SizedBox(height: 4),
                Text('Per hour',
                    style: textStyle(
                        fontSize: 13,
                        color: const Color(0xFF5C5C5C),
                        fontWeight: FontWeight.w500)),
              ],
            )
          ],
        ),
      ),
    );
  }
}
