import 'dart:io';

import 'package:RegisterMyPlayOwner/view/permission_handler.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:persistent_bottom_nav_bar_v2/persistent_bottom_nav_bar_v2.dart';
import 'package:provider/provider.dart';
import '../models/field_model.dart';
import '../providers/add_field_provider.dart';
import '../providers/gmap_provider.dart';
import '../providers/my_fields_provider.dart';
import '../services/vendor_details_services.dart';
import '../utils/constants.dart';
import '../utils/size_config.dart';
import 'google_map.dart';

class AddFieldPage extends StatefulWidget {
  const AddFieldPage({Key? key}) : super(key: key);

  @override
  State<AddFieldPage> createState() => _AddFieldPageState();
}

class _AddFieldPageState extends State<AddFieldPage> {
  bool checkbox1Value = true;
  bool checkbox2Value = false;
  bool checkbox3Value = false;
  bool checkbox4Value = false;
  bool checkbox5Value = false;
  bool checkbox6Value = false;

  bool isToggled = false;
  bool isLoading = false;

  List<Amenities> amenities = [];

  @override
  void initState() {
    // TODO: implement initState
    VendorServices().fetchAmenities().then((List<Amenities> fetchedAmenities) {
      setState(() {
        amenities = fetchedAmenities;
      });
    }).catchError((error) {
      // Handle error if necessary
    });

    Provider.of<ProviderMaps>(context, listen: false).clearLocation();

    super.initState();
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
        statusBarColor: Colors.white,
        statusBarIconBrightness: Brightness.dark));

    final provider = Provider.of<AddFieldProvider>(context, listen: false);

    final myFieldsProvider =
        Provider.of<MyFieldsProvider>(context, listen: true);

    final mapsProvider = Provider.of<ProviderMaps>(context, listen: false);

    return WillPopScope(
      onWillPop: () async {
        provider.displayDialogBoxToSaveOrDiscardChanges(context).then((value) {
          // Navigator.pop(context);
        });
        return true;
      },
      child: GestureDetector(
        onTap: () {
          FocusScope.of(context).unfocus();
        },
        child: Scaffold(
          backgroundColor: Colors.white,
          appBar: AppBar(
            backgroundColor: Colors.white,
            leading: IconButton(
                onPressed: () async {
                  await provider
                      .displayDialogBoxToSaveOrDiscardChanges(context)
                      .then((value) {
                    // Navigator.pop(context);
                  });
                },
                icon: const Icon(Icons.arrow_back, color: Color(0xFF232329))),
            title: Align(
              alignment: Alignment.centerLeft,
              child: Text('Add Field',
                  style: TextStyle(
                      fontSize: 18,
                      color: Color(0xFF232329),
                      fontFamily: 'Poppins',
                      fontWeight: FontWeight.w700)),
            ),
          ),
          body: SafeArea(
            child: SingleChildScrollView(
              child: Column(
                children: [
                  Container(
                    width: SizeConfig.screenWidth * 0.9,
                    margin: const EdgeInsets.symmetric(vertical: 10),
                    child: TextField(
                      onChanged: (value) {
                        provider.fieldName = value;
                      },
                      decoration: InputDecoration(
                        labelText: 'Field Name',
                        labelStyle: const TextStyle(
                            fontSize: 14,
                            color: Color(0xFF6F6F6F),
                            fontFamily: 'Poppins',
                            fontWeight: FontWeight.w600),
                        alignLabelWithHint: true,
                        contentPadding: const EdgeInsets.symmetric(
                            vertical: 15.0, horizontal: 10),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(6),
                          borderSide: const BorderSide(
                              width: 1, color: Color(0xFF6F6F6F)),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(4),
                          borderSide:
                              const BorderSide(width: 1, color: primaryOrange),
                        ),
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Container(
                          width: SizeConfig.screenWidth * 0.42,
                          margin: const EdgeInsets.symmetric(vertical: 10),
                          child: TextField(
                            onTap: () async {
                              bool granted = await PermissionHelper
                                  .checkLocationPermission(
                                context: context,
                                onPermissionGranted: () {
                                  Navigator.of(context).pop();
                                  pushScreen(context, screen: Gmap(false));
                                },
                              );

                              if (granted) {
                                pushScreen(context, screen: Gmap(false));
                              }
                            },
                            onChanged: (value) {
                              provider.address =
                                  mapsProvider.addressController.text;
                              print(value);
                            },
                            controller: mapsProvider.addressController,
                            readOnly: true,
                            decoration: InputDecoration(
                              labelText: 'Location',
                              labelStyle: const TextStyle(
                                  fontSize: 12,
                                  color: Color(0xFF6F6F6F),
                                  fontFamily: 'Poppins',
                                  fontWeight: FontWeight.w600),
                              alignLabelWithHint: true,
                              contentPadding: const EdgeInsets.symmetric(
                                  vertical: 15.0, horizontal: 15),
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(6),
                                borderSide: const BorderSide(
                                    width: 1, color: Color(0xFF6F6F6F)),
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(4),
                                borderSide: const BorderSide(
                                    width: 1, color: primaryOrange),
                              ),
                            ),
                          ),
                        ),
                        Container(
                          width: SizeConfig.screenWidth * 0.42,
                          margin: const EdgeInsets.symmetric(vertical: 10),
                          child: TextField(
                            keyboardType: TextInputType.number,
                            onChanged: (value) {
                              provider.hourlyRate = double.parse(value);
                            },
                            decoration: InputDecoration(
                              labelText: '₹ Hourly Rate',
                              labelStyle: const TextStyle(
                                  fontSize: 12,
                                  color: Color(0xFF6F6F6F),
                                  fontFamily: 'Poppins',
                                  fontWeight: FontWeight.w600),
                              alignLabelWithHint: true,
                              contentPadding: const EdgeInsets.symmetric(
                                  vertical: 15.0, horizontal: 15),
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(6),
                                borderSide: const BorderSide(
                                    width: 1, color: Color(0xFF6F6F6F)),
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(4),
                                borderSide: const BorderSide(
                                    width: 1, color: primaryOrange),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const Padding(
                    padding: EdgeInsets.fromLTRB(20, 10, 0, 0),
                    child: Align(
                        alignment: Alignment.centerLeft,
                        child: Text('Amenities',
                            style: TextStyle(
                                fontSize: 16,
                                color: Color(0xFF1E1E1E),
                                fontFamily: 'Poppins',
                                fontWeight: FontWeight.w600))),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(
                      10.0,
                    ),
                    child: GridView.builder(
                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount: 2,
                              mainAxisExtent: 30,
                              mainAxisSpacing: 20),
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: amenities.length,
                      itemBuilder: (context, index) {
                        return Row(
                          children: [
                            Checkbox(
                              value: provider.amenities
                                  .contains(amenities[index].id),
                              activeColor: primaryOrange,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(4.0),
                              ),
                              onChanged: (value) {
                                if (value != null && value) {
                                  provider.addAmenity(amenities[index].id);
                                } else {
                                  provider.removeAmenity(amenities[index].id);
                                }
                                setState(() {});
                              },
                            ),
                            Text(amenities[index].name,
                                style: GoogleFonts.poppins(
                                    fontSize: 14,
                                    color: Colors.black,
                                    fontWeight: FontWeight.w400))
                          ],
                        );
                      },
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(20, 20, 0, 0),
                    child: Row(
                      children: [
                        // AdvancedSwitch(

                        //   controller: _controller00,
                        //   width: 60,
                        //   height: 30,
                        //   enabled: true,
                        //   inactiveColor: Colors.grey,
                        //   activeColor: primaryOrange,
                        //   activeChild: const Text(''),
                        //   inactiveChild: const Text(''),
                        // ),
                        SizedBox(
                          height: getProportionateScreenHeight(30),
                          child: FittedBox(
                            fit: BoxFit.fill,
                            child: Switch(
                              activeColor: Colors.white,
                              activeTrackColor: primaryOrange,
                              value: provider.isActive,
                              onChanged: (value) {
                                provider.isActive = value;
                                setState(() {});
                              },
                            ),
                          ),
                        ),
                        SizedBox(width: SizeConfig.screenWidth * 0.02),
                        const Text('Active',
                            style: TextStyle(
                                fontSize: 14,
                                color: Colors.black,
                                fontFamily: 'Poppins',
                                fontWeight: FontWeight.w600))
                      ],
                    ),
                  ),
                  const Padding(
                    padding: EdgeInsets.fromLTRB(20, 30, 0, 0),
                    child: Align(
                        alignment: Alignment.centerLeft,
                        child: Text('Upload Images',
                            style: TextStyle(
                                fontSize: 16,
                                color: Color(0xFF1E1E1E),
                                fontFamily: 'Poppins',
                                fontWeight: FontWeight.w600))),
                  ),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(15, 20, 15, 0),
                    child: Consumer<AddFieldProvider>(
                        builder: (context, value, child) {
                      return (value.dataList.isNotEmpty)
                          ? Column(
                              children: [
                                SizedBox(
                                  height: SizeConfig.screenHeight * 0.16,
                                  child: ListView.builder(
                                      scrollDirection: Axis.horizontal,
                                      itemCount: value.dataList.length,
                                      itemBuilder:
                                          (BuildContext context, int index) {
                                        return dataCard(value.dataList[index],
                                            index, provider);
                                      }),
                                ),
                                Align(
                                  alignment: Alignment.centerLeft,
                                  child: ElevatedButton(
                                      style: ElevatedButton.styleFrom(
                                        elevation: 0,
                                        backgroundColor:
                                            const Color(0xffDDDEEE),
                                        minimumSize: Size(
                                            SizeConfig.screenWidth * 0.2,
                                            SizeConfig.screenHeight * 0.04),
                                        shape: RoundedRectangleBorder(
                                          borderRadius:
                                              BorderRadius.circular(4.5),
                                        ),
                                      ),
                                      onPressed: () {
                                        provider.openGallery();
                                      },
                                      child: !provider.imgUploading
                                          ? Text("Add more images/videos",
                                              style: TextStyle(
                                                  fontSize: 12.0,
                                                  color: Color(0xFf333333),
                                                  fontFamily: 'Poppins',
                                                  fontWeight: FontWeight.w500))
                                          : SizedBox(
                                              width: 16,
                                              height: 16,
                                              child: CircularProgressIndicator(
                                                color: primaryOrange,
                                              ))),
                                ),
                              ],
                            )
                          : Row(
                              children: [
                                const Text("No file found   ",
                                    style: TextStyle(
                                        fontSize: 12.0,
                                        color: Color(0xFf333333),
                                        fontFamily: 'Poppins',
                                        fontWeight: FontWeight.bold)),
                                ElevatedButton(
                                  style: ElevatedButton.styleFrom(
                                    elevation: 0,
                                    backgroundColor: const Color(0xffDDDEEE),
                                    minimumSize: Size(
                                        SizeConfig.screenWidth * 0.2,
                                        SizeConfig.screenHeight * 0.04),
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(4.5),
                                    ),
                                  ),
                                  onPressed: () async {
                                    provider.openGallery();

                                    //
                                    // bool granted = await PermissionHelper.checkCameraAndGalleryPermissions(
                                    //   context: context,
                                    //   onPermissionGranted: () {
                                    //     Navigator.of(context).pop();
                                    //     Future.delayed(Duration(microseconds: 500),(){
                                    //     });
                                    //   },
                                    // );
                                    //
                                    // if(granted){
                                    //   Future.delayed(Duration(microseconds: 500),(){
                                    //     provider.openGallery();
                                    //   });
                                    // }
                                  },
                                  child: const Text("Choose File",
                                      style: TextStyle(
                                          fontSize: 12.0,
                                          color: Color(0xFf333333),
                                          fontFamily: 'Poppins',
                                          fontWeight: FontWeight.w500)),
                                ),
                              ],
                            );
                    }),
                  ),
                  SizedBox(
                    height: 40,
                  ),
                  InkWell(
                    onTap: () async {
                      if (isLoading) {
                        return;
                      }

                      if (provider.fieldName.isEmpty) {
                        showToast("Enter field name", isError: true);
                        return;
                      }

                      if (provider.address.isEmpty) {
                        showToast("Enter field address", isError: true);
                        return;
                      }

                      if (provider.hourlyRate <= 0) {
                        showToast("Enter hourly rate", isError: true);
                        return;
                      }

                      if (provider.content.isEmpty) {
                        showToast("Select Image", isError: true);
                        return;
                      }

                      if (!provider.imgUploading) {
                        setState(() {
                          isLoading = true;
                        });
                        provider.submitForm(context).then((value) {
                          setState(() {
                            isLoading = false;
                          });
                          myFieldsProvider.getAllFields();
                        }).onError((e, s) {
                          setState(() {
                            isLoading = false;
                          });
                        });
                        //My fields provider
                      }
                    },
                    child: Container(
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      width: SizeConfig.screenWidth * 0.5,
                      decoration: BoxDecoration(
                        color: primaryOrange,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Center(
                          child: isLoading
                              ? SizedBox(
                                  height: 20,
                                  width: 20,
                                  child: CircularProgressIndicator(
                                    color: Colors.white,
                                  ))
                              : Text('SAVE FIELD',
                                  style: TextStyle(
                                      fontSize: 16,
                                      color: Colors.white,
                                      fontFamily: 'Poppins',
                                      fontWeight: FontWeight.w500))),
                    ),
                  ),
                  SizedBox(
                    height: 20,
                  )
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget dataCard(File value, int position, AddFieldProvider provider) {
    final isLoading = provider.loadingIndex == position;
    final isAnyLoading = provider.isAnyLoading;

    return SizedBox(
      height: SizeConfig.screenHeight * 0.13,
      width: SizeConfig.screenHeight * 0.13,
      child: Stack(
        children: [
          Align(
            alignment: Alignment.centerLeft,
            child: Container(
                height: SizeConfig.screenHeight * 0.12,
                width: SizeConfig.screenHeight * 0.12,
                decoration: BoxDecoration(
                    image: DecorationImage(
                      image: FileImage(value),
                      fit: BoxFit.cover,
                    ),
                    border: Border.all(color: Colors.grey, width: 1),
                    borderRadius: BorderRadius.circular(12),
                    color: const Color(0xffC4C4C4))),
          ),
          if (!provider.indexLoading.contains(position))
            Positioned(
              top: 10,
              right: 2,
              child: isLoading
                  ? const SizedBox(
                      height: 24,
                      width: 24,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        valueColor:
                            AlwaysStoppedAnimation<Color>(primaryOrange),
                      ),
                    )
                  : GestureDetector(
                      onTap: isAnyLoading
                          ? null // Disable tap if *any* item is loading
                          : () async {
                              provider.setLoadingIndex(position);
                              await provider.deleteData(position);
                              provider.setLoadingIndex(-1);
                            },
                      child: Container(
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(color: Colors.white, width: 2),
                        ),
                        child: const CircleAvatar(
                          radius: 12,
                          backgroundColor: primaryOrange,
                          child: Icon(
                            Icons.close,
                            color: Colors.white,
                            size: 12,
                          ),
                        ),
                      ),
                    ),
            ),
        ],
      ),
    );
  }
}
