import 'dart:io';

import 'package:RegisterMyPlayOwner/view/permission_handler.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../models/field_model.dart';
import '../providers/gmap_provider.dart';
import '../providers/my_fields_provider.dart';
import '../services/vendor_details_services.dart';
import '../utils/constants.dart';
import '../utils/shared_preferences.dart';
import '../utils/size_config.dart';
import 'google_map.dart';

class EditFieldPage extends StatefulWidget {
  const EditFieldPage({Key? key}) : super(key: key);

  @override
  State<EditFieldPage> createState() => _EditFieldPageState();
}

class _EditFieldPageState extends State<EditFieldPage> {
  bool checkbox1Value = true;
  bool checkbox2Value = false;
  bool checkbox3Value = false;
  bool checkbox4Value = false;
  bool checkbox5Value = false;
  bool checkbox6Value = false;

  bool isToggled = false;
  bool isLoading=false;

  List<Amenities> amenities = [];

  late TextEditingController _fieldNameController;

  @override
  void initState() {
    // TODO: implement initState

    Provider.of<ProviderMaps>(context,listen: false).locationController.text=Provider.of<MyFieldsProvider>(context, listen: false).currentField!.address;
    VendorServices().fetchAmenities().then((List<Amenities> fetchedAmenities) {
      setState(() {
        amenities = fetchedAmenities;
      });
    }).catchError((error) {
      // Handle error if necessary
    });

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
        statusBarColor: Colors.white,
        statusBarIconBrightness: Brightness.dark));

    // final provider = Provider.of<AddFieldProvider>(context, listen: false);

    final myFieldsProvider =
        Provider.of<MyFieldsProvider>(context, listen: true);

    return WillPopScope(
      onWillPop: () async {
        myFieldsProvider.clearFileList();
        return true;
      },
      child: GestureDetector(
        onTap: (){
          FocusScope.of(context).unfocus();
        },
        child: Scaffold(
          backgroundColor: Colors.white,
          appBar: AppBar(
            backgroundColor: Colors.white,
            leading: IconButton(
                onPressed: () {
                  myFieldsProvider.clearFileList();
                  Navigator.pop(context);
                },
                icon: const Icon(Icons.arrow_back_rounded,
                    color: Color(0xFF232329))),
            title: Align(
              alignment: Alignment.centerLeft,
              child: Text('Edit Field',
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
                    child: TextFormField(
                      initialValue:
                          myFieldsProvider.currentField?.fieldName ?? '',
                      onChanged: (value) {
                        myFieldsProvider.currentField!.fieldName = value;
                      },
                      decoration: InputDecoration(
                        labelText: 'Field Name',
                        labelStyle: const TextStyle(
                            fontSize: 14,
                            color: primaryOrange,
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
                          child: TextFormField(
                            onTap: ()async{
                              bool granted = await PermissionHelper.checkLocationPermission(
                                context: context,
                                onPermissionGranted: () {
                                  Navigator.of(context).pop();
                                  Provider.of<ProviderMaps>(context,listen: false).locationController.text=myFieldsProvider.currentField!.address;
                                  Provider.of<ProviderMaps>(context,listen: false).setInitialPosition(myFieldsProvider.currentField!.lat, myFieldsProvider.currentField!.lng);

                                  Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                          builder: (context) => Gmap(true))).then((value){
                                    if(value!=null){
                                      myFieldsProvider.currentField!.address=value;
                                      Provider.of<ProviderMaps>(context,listen: false).locationController.text=value;
                                    }
                                  });
                                },
                              );

                              if(granted){
                                Provider.of<ProviderMaps>(context,listen: false).locationController.text=myFieldsProvider.currentField!.address;
                                Provider.of<ProviderMaps>(context,listen: false).setInitialPosition(myFieldsProvider.currentField!.lat, myFieldsProvider.currentField!.lng);

                                Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                        builder: (context) => Gmap(true))).then((value){
                                  if(value!=null){
                                    myFieldsProvider.currentField!.address=value;
                                    Provider.of<ProviderMaps>(context,listen: false).locationController.text=value;
                                  }
                                });
                              }
                            },
                            controller: Provider.of<ProviderMaps>(context,listen: false).locationController,
                            // initialValue: Provider.of<ProviderMaps>(context,listen: false).locationController.text.isNotEmpty?Provider.of<ProviderMaps>(context,listen: false).locationController.text:
                            //     myFieldsProvider.currentField?.address ?? '',
                            onChanged: (value) {
                              myFieldsProvider.currentField!.address = value;
                            },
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
                          child: TextFormField(
                            initialValue: myFieldsProvider
                                    .currentField?.hourlyRate
                                    .toString() ??
                                '',
                            keyboardType: TextInputType.number,
                            onChanged: (value) {
                              myFieldsProvider.currentField!.hourlyRate =
                                  double.parse(value);
                            },
                            decoration: InputDecoration(
                              labelText: '₹ Hourly Rate',
                              enabled: UserSimplePreference.checkStaffPermission("UPDATE_FIELD_RATES"),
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
                              value: myFieldsProvider.currentField!.amenities!
                                  .any((element) {
                                return element.id == amenities[index].id;
                              }),
                              activeColor: primaryOrange,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(4.0),
                              ),
                              onChanged: (value) {
                                if (value != null && value) {
                                  myFieldsProvider.currentField!.amenities!
                                      .add(amenities[index]);
                                } else {
                                  myFieldsProvider.currentField!.amenities!
                                      .removeWhere((element) =>
                                          element.id == amenities[index].id);
                                }
                                print(myFieldsProvider
                                    .currentField!.amenities!.length);
                                // if (value != null && value) {
                                //   provider.addAmenity(index);
                                // } else {
                                //   provider.removeAmenity(index);
                                // }
                                //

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
                              value: myFieldsProvider.currentField!.isActive,
                              onChanged: (value) {
                                myFieldsProvider.setIsActive(value);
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
                        child: Text('Upload Images or Videos',
                            style: TextStyle(
                                fontSize: 16,
                                color: Color(0xFF1E1E1E),
                                fontFamily: 'Poppins',
                                fontWeight: FontWeight.w600))),
                  ),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(15, 20, 15, 0),
                    child: myFieldsProvider.currentField!.contents!.isNotEmpty
                        ? Column(
                            children: [
                              SizedBox(
                                height: SizeConfig.screenHeight * 0.16,
                                child: ListView.builder(
                                    scrollDirection: Axis.horizontal,
                                    itemCount: myFieldsProvider.fileList.length,
                                    itemBuilder:
                                        (BuildContext context, int index) {
                                      return myFieldsProvider
                                              .isConversionToFileLoading
                                          ? const CircularProgressIndicator(
                                              color: primaryOrange,
                                            )
                                          : dataCard(
                                              myFieldsProvider.fileList[index],
                                              myFieldsProvider,
                                              index);
                                    }),
                              ),
                              Align(
                                alignment: Alignment.centerLeft,
                                child: ElevatedButton(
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
                                    onPressed: () {
                                      myFieldsProvider.openGallery();
                                    },
                                    child:!myFieldsProvider.imgUploading?Text("Add more images/videos",
                                        style: TextStyle(
                                            fontSize: 12.0,
                                            color: Color(0xFf333333),
                                            fontFamily: 'Poppins',
                                            fontWeight: FontWeight.w500)):SizedBox(
                                        width:16,
                                        height:16,
                                        child: CircularProgressIndicator(color: primaryOrange,))),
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
                                  minimumSize: Size(SizeConfig.screenWidth * 0.2,
                                      SizeConfig.screenHeight * 0.04),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(4.5),
                                  ),
                                ),
                                onPressed: () {
                                  myFieldsProvider.openGallery();
                                },
                                child: const Text("Choose File",
                                    style: TextStyle(
                                        fontSize: 12.0,
                                        color: Color(0xFf333333),
                                        fontFamily: 'Poppins',
                                        fontWeight: FontWeight.w500)),
                              ),
                            ],
                          ),
                  ),
                  SizedBox(height: 40,),
                  InkWell(
                          onTap: () {
                            if(isLoading){
                              return;
                            }

                            if(myFieldsProvider.currentField!.fieldName.isEmpty){
                              showToast("Enter field name",isError: true);
                              return;
                            }

                            if(myFieldsProvider.currentField!.address.isEmpty){
                              showToast("Enter field address",isError: true);
                              return;
                            }

                            if(myFieldsProvider.currentField!.hourlyRate<=0){
                              showToast("Enter hourly rate",isError: true);
                              return;
                            }

                            if(myFieldsProvider.currentField!.contents!.isEmpty){
                              showToast("Select Image",isError: true);
                              return;
                            }

                            if(!myFieldsProvider.imgUploading){
                              setState(() {
                                isLoading=true;
                              });
                              myFieldsProvider.updateField(context).then((value){
                                setState(() {
                                  isLoading=false;
                                });
                              }).onError((e,s){
                                setState(() {
                                  isLoading=false;
                                });
                              });
                            }
                            //My fields provider
                          },
                          child: Container(
                            padding: const EdgeInsets.symmetric(vertical: 12),
                            width: SizeConfig.screenWidth * 0.5,
                            decoration: BoxDecoration(
                              color: primaryOrange,
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child:  Center(
                                child: isLoading?SizedBox(
                                    height: 20,
                                    width: 20,
                                    child: CircularProgressIndicator(color: Colors.white,)):Text('UPDATE FIELD',
                                    style: TextStyle(
                                        fontSize: 16,
                                        color: Colors.white,
                                        fontFamily: 'Poppins',
                                        fontWeight: FontWeight.w500))),
                          ),
                        ),

                  SizedBox(height: 20,)
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget dataCard(File file, MyFieldsProvider provider, int index) {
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
                      image: FileImage(file),
                      fit: BoxFit.cover,
                    ),
                    border: Border.all(color: Colors.grey, width: 1),
                    borderRadius: BorderRadius.circular(12),
                    color: const Color(0xffC4C4C4))),
          ),

          if(!provider.indexLoading.contains(index))
          Positioned(
            top: 10,
            right: 2,
            child: GestureDetector(
              onTap: () {
                provider.deleteContent(index);
                setState(() {});
              },
              child: Container(
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: Colors.white, width: 2),
                ),
                child: const CircleAvatar(
                  radius: 9,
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
