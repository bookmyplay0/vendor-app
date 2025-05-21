import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:futsal_arena_vendor/providers/vendor_profile_provider.dart';
import 'package:futsal_arena_vendor/utils/constants.dart';
import 'dart:io';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../utils/size_config.dart';

class EditProfilePage extends StatefulWidget {
  final String vendorName;
  final String vendorMobile;
  final String vendorUrl;
  const EditProfilePage({required this.vendorName,required this.vendorMobile,required this.vendorUrl,super.key});

  @override
  State<EditProfilePage> createState() => _EditProfilePageState();
}

class _EditProfilePageState extends State<EditProfilePage> {
  final _formKey = GlobalKey<FormState>();

  TextEditingController nameController = TextEditingController();

  @override
  void initState() {
    nameController.text = widget.vendorName;
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<VendorProfileProvider>(context,listen: true);
    return WillPopScope(
      onWillPop: () async {
        return false;
      },
      child: GestureDetector(
        onTap: (){
          FocusScope.of(context).unfocus();
        },
        child: Scaffold(
          backgroundColor: Colors.white,
          resizeToAvoidBottomInset: true,
          appBar: AppBar(
            backgroundColor: Colors.white,
            leading: IconButton(
                onPressed: () {
                  provider.removeAttachedImageFile();
                  Navigator.pop(context);
                },
                icon: const Icon(
                  Icons.arrow_back,
                  color: Colors.black,
                )),
            title: Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'Edit Profile',
                style: GoogleFonts.poppins(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                    color: Colors.black),
              ),
            ),
          ),
          body: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(
                  height: SizeConfig.screenHeight * 0.05,
                ),
                SingleChildScrollView(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 6,vertical: 16),
                    child: Form(
                      key: _formKey,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          SizedBox(height: SizeConfig.screenHeight * 0.02),

                          Center(
                            child: Consumer<VendorProfileProvider>(
                                builder: (context,value,child){
                                  return (value.imgFile != null)?
                                  Container(
                                    height: SizeConfig.screenHeight*0.15,
                                    width: SizeConfig.screenWidth*0.30,
                                    decoration: BoxDecoration(
                                      image: DecorationImage(
                                        image: FileImage(File(value.imgFile!.path)),
                                        fit: BoxFit.cover,
                                      ),
                                      shape: BoxShape.circle,
                                      color: const Color(0xffd9d9d9),
                                    ),
                                  ):
                                  Container(
                                      height: SizeConfig.screenHeight*0.15,
                                      width: SizeConfig.screenWidth*0.30,
                                      decoration:
                                      BoxDecoration(
                                        image: DecorationImage(
                                          image: widget.vendorUrl.endsWith('/') ?
                                          CachedNetworkImageProvider("https://cdn-icons-png.flaticon.com/128/64/64572.png")
                                          :CachedNetworkImageProvider( widget.vendorUrl),
                                          fit: BoxFit.cover,
                                        ),
                                        shape: BoxShape.circle,
                                        color: const Color(0xffd9d9d9),
                                      )
                                  );

                                }
                            ),
                          ),
                          SizedBox(height: 20,),
                          Center(
                            child:  InkWell(
                              onTap: (){
                                showDialog(
                                  context: context,
                                  builder: (BuildContext context) {
                                    return imageOption(provider,context);
                                  },
                                );
                              },
                              child: Container(
                                decoration: BoxDecoration(
                                    color: colorGrey,
                                    borderRadius: BorderRadius.all(Radius.circular(10))
                                ),
                                padding: EdgeInsets.symmetric(horizontal: 14,vertical: 8),
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Icon(Icons.image,color: Colors.black),
                                    Text("  Upload picture",style: TextStyle(fontSize: 13.0, color: Colors.black,fontFamily: 'Poppins',fontWeight: FontWeight.w500)),
                                  ],
                                ),
                              ),
                            )
                          ),
                          SizedBox(height: SizeConfig.screenHeight * 0.04),
                          Center(
                            child:Container(
                              width: SizeConfig.screenWidth * 0.9,
                              margin: const EdgeInsets.symmetric(vertical: 10),
                              child: TextField(
                                onChanged: (value) {
                                },
                                controller: nameController,
                                decoration: InputDecoration(
                                  labelText: 'Name',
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
                          ),
                          SizedBox(height: SizeConfig.screenHeight * 0.01),
                          Center(
                            child: Container(
                              width: SizeConfig.screenWidth * 0.9,
                              margin: const EdgeInsets.symmetric(vertical: 10),
                              child: TextFormField(
                                onChanged: (value) {
                                },
                                initialValue: widget.vendorMobile,
                                enabled: false,
                                decoration: InputDecoration(
                                  labelText: 'Mobile',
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
                            )
                          ),
                          SizedBox(
                            height: SizeConfig.screenHeight * 0.04,
                          ),
                          Center(
                            child:  InkWell(
                              onTap: () {
                                if(provider.imgFile!=null)
                                {
                                  provider.updateVendorProfile(nameController.text, File(provider.imgFile!.path), context);
                                }
                                else{
                                  provider.updateVendor(nameController.text, context);
                                }
                              },
                              child: Container(
                                margin: const EdgeInsets.only(bottom: 10,left: 10,right: 10),
                                height: SizeConfig.screenHeight * 0.06,
                                width: SizeConfig.screenWidth * 0.95,
                                padding: const EdgeInsets.fromLTRB(
                                    20.0, 0.0, 20.0, 0.0),
                                decoration: BoxDecoration(
                                  color: const Color(0xFFF15025),
                                  borderRadius: BorderRadius.circular(12.0),
                                ),
                                child: const Center(
                                  child: Text('Save',
                                      style: TextStyle(
                                          fontSize: 16,
                                          color: Colors.white,
                                          fontFamily: 'Poppins',
                                          fontWeight: FontWeight.w500)),
                                ),
                              ),
                            )
                          )



                        ],
                      ),
                    ),
                  ),
                )
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget imageOption(VendorProfileProvider provider,BuildContext context)
  {
    return AlertDialog(
      content: SingleChildScrollView(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TextButton.icon(
              label: Text(
                "Camera",
                style: GoogleFonts.poppins(
                    fontSize: 18, color: Colors.black),
              ),
              icon: const Icon(
                Icons.camera_alt,
                color: primaryOrange,
              ),
              onPressed: () {
                provider.imageUpload(1);
                Navigator.pop(context);
              },
            ),
            const Padding(padding: EdgeInsets.all(10)),
            TextButton.icon(
              label: Text(
                "Gallery",
                style: GoogleFonts.poppins(
                    fontSize: 18, color: Colors.black),
              ),
              icon: const Icon(
                Icons.image,
                color: primaryOrange,
              ),
              onPressed: () {
                provider.imageUpload(0);
                Navigator.pop(context);
              },
            ),
          ],
        ),
      ),
    );
  }

}
