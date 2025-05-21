import 'dart:io';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:futsal_arena_vendor/models/user_model.dart';
import 'package:futsal_arena_vendor/providers/user_provider.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../utils/constants.dart';
import '../utils/shared_preferences.dart';
import '../utils/size_config.dart';

class EditUser extends StatefulWidget {
  const EditUser({Key? key}) : super(key: key);

  @override
  State<EditUser> createState() => _EditUserState();
}

class _EditUserState extends State<EditUser> {


  int vendorId = -1;
  checkID() async
  {
    vendorId=await UserSimplePreference.getVendorId();

  }

  @override
  void initState(){
    super.initState();
    checkID();
  }

  bool checkbox1Value = true;
  bool headVisible = false;
  String selectedOption = "";
  String selectedRole ="";
  String selectedRole2 ="";
  String permissions = "";
  String permissions2 = "";
  bool isVisible = false;
  String user_Id = "";
  List<int> fieldData = [];

  TextEditingController mobileController = TextEditingController();
  TextEditingController nameController = TextEditingController();
  TextEditingController is_active = TextEditingController();


  @override
  Widget build(BuildContext context) {

    SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
        statusBarColor: Colors.white,
        statusBarIconBrightness: Brightness.dark
    ));

    final provider = Provider.of<UserProvider>(context, listen: false);

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Consumer<UserProvider>(
          builder: (context, valueProvider, child) {

            if(valueProvider.isLoading)
            {
              return const Center(child: CircularProgressIndicator(color: primaryOrange));
            }

            nameController.text = valueProvider.staff?.name ?? "";
            mobileController.text = valueProvider.staff?.mobile ?? "";
            user_Id = valueProvider.staff?.id.toString() ?? "";
            selectedRole2 = valueProvider.roleTitle;
            permissions2 =  valueProvider.rolePer;


            return SingleChildScrollView(
              child: Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.fromLTRB(0,2, 10, 0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            IconButton(
                                onPressed: (){
                                  provider.removeAttachedImageFile();
                                  Navigator.pop(context);
                                },
                                icon: const Icon(Icons.arrow_back_rounded,color: Color(0xFF232329))
                            ),
                            const Text('Edit user',style: TextStyle(fontSize:18,color: Color(0xFF232329),fontFamily: 'Poppins',fontWeight: FontWeight.w700)),
                          ],
                        ),
                      ],
                    ),
                  ),
                  Container(
                    width: SizeConfig.screenWidth*0.9,
                    margin: const EdgeInsets.symmetric(vertical: 10),
                    child: TextField(
                      controller: nameController,
                      decoration: InputDecoration(
                        labelText: 'User Name',
                        labelStyle: const TextStyle(fontSize:14,color: primaryOrange,fontFamily: 'Poppins',fontWeight: FontWeight.w600),
                        alignLabelWithHint: true,
                        contentPadding: const EdgeInsets.symmetric(vertical: 15.0,horizontal: 10),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(6),
                          borderSide:  const BorderSide(width: 1, color: Color(0xFF6F6F6F)),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(4),
                          borderSide:  const BorderSide(width: 1, color: primaryOrange),
                        ),
                      ),
                    ),
                  ),
                  Container(
                    width: SizeConfig.screenWidth*0.9,
                    margin: const EdgeInsets.symmetric(vertical: 15),
                    child: TextField(
                      controller: mobileController,
                      decoration: InputDecoration(
                        labelText: 'Mobile Number',
                        labelStyle: const TextStyle(fontSize:14,color: primaryOrange,fontFamily: 'Poppins',fontWeight: FontWeight.w600),
                        alignLabelWithHint: true,
                        contentPadding: const EdgeInsets.symmetric(vertical: 15.0,horizontal: 10),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(6),
                          borderSide:  const BorderSide(width: 1, color: Color(0xFF6F6F6F)),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(4),
                          borderSide:  const BorderSide(width: 1, color: primaryOrange),
                        ),
                      ),
                    ),
                  ),

                  Padding(
                    padding: const EdgeInsets.fromLTRB(20,10, 20, 0),
                    child: Row(
                      children: [
                        Consumer<UserProvider>(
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
                                        image: CachedNetworkImageProvider(value.staff?.profile ?? "https://cdn-icons-png.flaticon.com/128/64/64572.png"),
                                        fit: BoxFit.cover,
                                      ),
                                      shape: BoxShape.circle,
                                      color: const Color(0xffd9d9d9),
                                    )
                              );

                            }
                        ),
                        SizedBox(width: SizeConfig.screenWidth*0.04),
                        Column(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text("Edit profile picture",style: TextStyle(fontSize: 12.0, color: Color(0xFF1E1E1E),fontFamily: 'Poppins',fontWeight: FontWeight.w600)),
                            SizedBox(height: SizeConfig.screenHeight*0.02),
                            ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                elevation: 0,
                                backgroundColor:const Color(0xffDDDEEE),
                                minimumSize: Size(SizeConfig.screenWidth*0.05, SizeConfig.screenHeight*0.035),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(8),
                                ),
                              ),
                              onPressed: () {
                                showDialog(
                                  context: context,
                                  builder: (BuildContext context) {
                                    return imageOption(provider,context);
                                  },
                                );
                              },
                              child: const Text("Choose File",style: TextStyle(fontSize: 12.0, color: Color(0xFf333333),fontFamily: 'Poppins',fontWeight: FontWeight.w500)),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),

                  Padding(
                    padding: const EdgeInsets.fromLTRB(15,10, 20, 0),
                    child: Row(
                      children: [
                        Row(
                          children: [
                            Checkbox(
                              value: checkbox1Value,
                              activeColor: primaryOrange,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(4.0),
                              ),
                              onChanged: (value) {
                                setState(() {
                                  is_active.text = "1";
                                  checkbox1Value = value!;

                                });
                              },
                            ),
                            const Text('Active',style: TextStyle(fontSize:14,color: Colors.black,fontFamily: 'Poppins',fontWeight: FontWeight.w600))
                          ],
                        ),
                        Row(
                          children: [
                            Checkbox(
                              value: !checkbox1Value,
                              activeColor: primaryOrange,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(4.0),
                              ),
                              onChanged: (value) {
                                setState(() {
                                  is_active.text = "0";
                                  checkbox1Value = !(value!);

                                });
                              },
                            ),
                            const Text('Inactive',style: TextStyle(fontSize:14,color: Colors.black,fontFamily: 'Poppins',fontWeight: FontWeight.w600))
                          ],
                        ),
                      ],
                    ),
                  ),

                  Visibility(
                    visible: headVisible,
                    child: Visibility(
                      visible: !isVisible,
                      child: Container(
                        margin: const EdgeInsets.symmetric(vertical: 20),
                        padding: const EdgeInsets.symmetric(vertical: 10,horizontal: 20),
                        height: SizeConfig.screenHeight * 0.065,
                        width: SizeConfig.screenWidth*0.9,
                        decoration: BoxDecoration(
                          color: const Color(0xFFD9D9D9),
                          borderRadius: BorderRadius.circular(8.0),
                        ),
                        child: DropdownButton(
                            hint: const Text("Select Role"),
                            // isExpanded: true,
                            underline: Container(),
                            items: valueProvider.roleList.map((data){
                              return DropdownMenuItem(
                                child: Text(data.title),
                                value: data,
                              );
                            }).toList(),
                            onChanged: (value){

                              selectedRole = value!.title;
                              permissions = value.rolePermissions;
                              setState(() {
                                selectedOption = value!.id.toString();
                                isVisible = !isVisible;
                              });
                            }
                        ),

                      ),
                    ),
                  ),
                  Visibility(
                    visible: isVisible,
                    child: Container(
                      width: SizeConfig.screenWidth*0.9,
                      decoration: BoxDecoration(
                        color: const Color(0xFFF7F7F7),
                        borderRadius: BorderRadius.circular(8),
                        boxShadow: [BoxShadow(
                          offset: const Offset(0,3),
                          blurRadius: 1,
                          spreadRadius:0,
                          color: Colors.black.withOpacity(0.05)
                        )]
                      ),
                      margin: const EdgeInsets.symmetric(vertical: 10),
                      padding: const EdgeInsets.symmetric(vertical: 10,horizontal: 15),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(selectedRole,style: const TextStyle(fontSize: 12, color: primaryOrange, fontFamily: 'Poppins', fontWeight: FontWeight.w600)),
                              Text(permissions,style: TextStyle(fontSize: 8, color: Color(0xff6f6f6f), fontFamily: 'Poppins', fontWeight: FontWeight.w600)),
                            ],
                          ),
                          IconButton(
                              onPressed: (){
                                setState(() {
                                  isVisible = !isVisible;
                                });
                              },
                              icon: const Icon(Icons.cancel_outlined,color: primaryOrange,size: 25)
                          )
                        ],
                      ),
                    ),
                  ),

                  Visibility(
                    visible: !headVisible,
                    child: Container(
                      width: SizeConfig.screenWidth*0.9,
                      decoration: BoxDecoration(
                          color: const Color(0xFFF7F7F7),
                          borderRadius: BorderRadius.circular(8),
                          boxShadow: [BoxShadow(
                              offset: const Offset(0,3),
                              blurRadius: 1,
                              spreadRadius:0,
                              color: Colors.black.withOpacity(0.05)
                          )]
                      ),
                      margin: const EdgeInsets.symmetric(vertical: 10),
                      padding: const EdgeInsets.symmetric(vertical: 10,horizontal: 15),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(selectedRole2,style: const TextStyle(fontSize: 12, color: primaryOrange, fontFamily: 'Poppins', fontWeight: FontWeight.w600)),
                              Text(permissions2,style: TextStyle(fontSize: 8, color: Color(0xff6f6f6f), fontFamily: 'Poppins', fontWeight: FontWeight.w600)),
                            ],
                          ),
                          IconButton(
                              onPressed: (){
                                setState(() {
                                  headVisible = !headVisible;
                                });
                              },
                              icon: const Icon(Icons.cancel_outlined,color: primaryOrange,size: 25)
                          )
                        ],
                      ),
                    ),
                  ),

                  Container(
                    padding: const EdgeInsets.fromLTRB(15,0, 20, 0),
                    child: ListView.builder(
                        itemCount: valueProvider.fieldsList.length,
                        shrinkWrap: true,
                        physics: NeverScrollableScrollPhysics(),
                        itemBuilder: (BuildContext context, int index) {
                          if((valueProvider.fieldsList[index].isSelected==true) && (!fieldData.contains(valueProvider.fieldsList[index].id)))
                            {
                              fieldData.add(valueProvider.fieldsList[index].id);
                            }
                          return checkField(valueProvider.fieldsList[index]);
                        }),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 15),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        GestureDetector(
                          onTap:(){
                            provider.deleteUser(vendorId.toString(),provider.staff!.id.toString(), context);
                          },
                          child: Container(
                            margin: const EdgeInsets.symmetric(vertical: 10),
                            width: SizeConfig.screenWidth*0.45,
                            height: SizeConfig.screenHeight*0.06,
                            decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(8),
                                border: Border.all(width: 2,color:primaryOrange)
                            ),
                            child: const Center(child: Text('DELETE',style: TextStyle(fontSize:14,color: primaryOrange,fontFamily: 'Poppins',fontWeight: FontWeight.w500))),
                          ),
                        ),
                        GestureDetector(
                          onTap: (){

                            print(selectedOption);


                            if(is_active.text==""){
                              is_active.text = provider.staff!.isActive.toString();
                            }

                            if(selectedOption==""){
                              selectedOption = provider.staff!.roleId.toString();
                            }

                            if(provider.imgFile !=null )
                            {
                              provider.updateUserDetailsProfile(user_Id, nameController.text, mobileController.text, is_active.text, selectedOption, File(provider.imgFile!.path), fieldData, context);
                              provider.removeAttachedImageFile();

                            }
                            else{
                              provider.updateUserDetails(user_Id, nameController.text, mobileController.text, is_active.text, selectedOption, fieldData, context);
                              provider.removeAttachedImageFile();

                            }

                          },
                          child: Container(
                            margin: const EdgeInsets.symmetric(vertical: 10),
                            width: SizeConfig.screenWidth*0.45,
                            height: SizeConfig.screenHeight*0.06,
                            decoration: BoxDecoration(
                              color: primaryOrange,
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: const Center(child: Text('SAVE',style: TextStyle(fontSize:14,color: Colors.white,fontFamily: 'Poppins',fontWeight: FontWeight.w500))),
                          ),
                        )
                      ],
                    ),
                  )
                ],
              ),
            );
          }
        ),
      ),
    );
  }

  Widget checkField(Field data)
  {

    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      child:
      CheckboxListTile(
        visualDensity: VisualDensity.standard,
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(data.fieldName,style: const TextStyle(fontSize:10,color: Color(0xFF1E1E1E),fontFamily: 'Poppins',fontWeight: FontWeight.w600)),
            Text(data.address,style: const TextStyle(fontSize:10,color: Color(0xFF6F6F6F),fontFamily: 'Poppins',fontWeight: FontWeight.w600)),
          ],
        ),
        value: data.isSelected,
        activeColor: primaryOrange,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(4.0),
        ),
        controlAffinity: ListTileControlAffinity.leading,
        onChanged: (value) {
          setState(() {
            data.isSelected = value!;
          });
          if(data.isSelected==true && (!fieldData.contains(data.id))){
            fieldData.add(data.id);
          }
          else if(data.isSelected==false && (fieldData.contains(data.id))){
            fieldData.remove(data.id);
          }
        },
      )

    );
  }

  Widget imageOption(UserProvider provider,BuildContext context)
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
