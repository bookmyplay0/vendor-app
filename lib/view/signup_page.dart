import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:futsal_arena_vendor/view/login_page.dart';
import 'dart:io';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../providers/auth_provider.dart';
import '../utils/constants.dart';
import '../utils/shared_preferences.dart';
import '../utils/size_config.dart';
import '../widgets/user_image_picker.dart';
import 'main_page.dart';

class SignupPage extends StatefulWidget {
  String mobileNumber;

  SignupPage(this.mobileNumber);

  @override
  State<SignupPage> createState() => _SignupPageState();
}

class _SignupPageState extends State<SignupPage> {



  TextEditingController mobileController = TextEditingController();
  TextEditingController nameController = TextEditingController();

  final _formKey = GlobalKey<FormState>();
  File? selectedImage ;
  var _enteredName = '';
  var _enteredPhoneNumber = '';
  bool isObscure = true;
  bool isLoading=false;

  void onSubmit() async {
    final isValid = _formKey.currentState!.validate();
    FocusScope.of(context).unfocus();
    if (isValid) {
      _formKey.currentState!.save();
    }
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();

    mobileController.text=widget.mobileNumber;
  }

  @override
  Widget build(BuildContext context) {

    final provider = Provider.of<AuthProvider>(context);

    return GestureDetector(
      onTap: (){
        FocusScope.of(context).unfocus();
      },
      child: Scaffold(
        backgroundColor: Colors.white,
        resizeToAvoidBottomInset: true,
        body: SingleChildScrollView(
          child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(
                  height: SizeConfig.screenHeight * 0.05,
                ),
                SingleChildScrollView(
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Form(
                      key: _formKey,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          SizedBox(height: SizeConfig.screenHeight * 0.02),
                          Align(
                            alignment: Alignment.centerLeft,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text("Welcome",style: TextStyle(
                                    fontSize: 22,
                                    color: primaryOrange,
                                    fontWeight: FontWeight.w900
                                ),),

                                SizedBox(
                                  height: 8,
                                ),

                                Text("Create an account to proceed",style: TextStyle(
                                    fontWeight: FontWeight.w400,
                                    color: Colors.black,
                                    fontSize: 18
                                ),),
                              ],
                            ),
                          ),
                          SizedBox(height: SizeConfig.screenHeight * 0.02),

                          Padding(
                            padding: const EdgeInsets.fromLTRB(15,25, 15, 15),
                            child: Column(
                              children: [
                                Consumer<AuthProvider>(
                                    builder: (context,value,child) {
                                      return
                                        value.profileData != null?
                                        Container(
                                            height: SizeConfig.screenHeight*0.15,
                                            width: SizeConfig.screenHeight*0.15,
                                            margin: EdgeInsets.only(bottom: 10),
                                            decoration: BoxDecoration(
                                                borderRadius: BorderRadius.circular((SizeConfig.screenHeight*0.15)/2),
                                                image: DecorationImage(
                                                  image: FileImage(File(value.profileData!.path)),
                                                  fit: BoxFit.cover,
                                                ),
                                                color: Color(0xffC4C4C4)
                                            )
                                        ):
                                        Container(
                                          margin: EdgeInsets.only(bottom: 10),
                                          height: SizeConfig.screenHeight*0.15,
                                          width:SizeConfig.screenHeight*0.15,
                                          child: Image.asset("assets/images/img_profile_placeholder.png",width: double.infinity,height: double.infinity,fit: BoxFit.cover,),
                                        );
                                    }
                                ),
                                SizedBox(height: 12,),
                                GestureDetector(
                                  onTap: (){
                                    showDialog(
                                      context: context,
                                      builder: (BuildContext context) {
                                        return ImageOptionn(provider,context);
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
                                ),
                              ],
                            ),
                          ),
                          SizedBox(height: SizeConfig.screenHeight * 0.02),
                          Center(
                            child: Container(
                              width: SizeConfig.screenWidth * 0.9,
                              margin: const EdgeInsets.symmetric(vertical: 10),
                              child: TextField(
                                onChanged: (value) {
                                  _enteredName = value;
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
                          Center(
                            child: Container(
                              width: SizeConfig.screenWidth * 0.9,
                              margin: const EdgeInsets.symmetric(vertical: 10),
                              child: TextField(
                                onChanged: (value) {
                                  _enteredPhoneNumber = value;
                                },
                                controller: mobileController,
                                readOnly: true,
                                focusNode: null,
                                decoration: InputDecoration(
                                  labelText: 'Phone',
                                  labelStyle: const TextStyle(
                                      fontSize: 14,
                                      color: Color(0xFF6F6F6F),
                                      fontFamily: 'Poppins',
                                      fontWeight: FontWeight.w600),
                                  suffixIcon: IconButton(onPressed: (){
                                    Navigator.pushReplacement(
                                      context,
                                      MaterialPageRoute(
                                        builder: (BuildContext context) => LoginPage(),
                                      ),
                                    );
                                  }, icon: Text("Change ",style: TextStyle(color: Colors.blueAccent,fontSize: 12),)),
                                  alignLabelWithHint: true,
                                  contentPadding: const EdgeInsets.symmetric(
                                      vertical: 15.0, horizontal: 10),
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(6),
                                    borderSide: const BorderSide(
                                        width: 1, color: Color(0xFF6F6F6F)),
                                  ),
                                  focusedBorder: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(6),
                                borderSide: const BorderSide(
                                    width: 1, color: Color(0xFF6F6F6F)),
                              ),
                                ),
                              ),
                            ),
                          ),
                          SizedBox(height: SizeConfig.screenHeight * 0.05),
                          Align(
                              alignment: Alignment.bottomCenter,
                              child: InkWell(
                                onTap: () async{

                                  if(isLoading){
                                    return;
                                  }

                                  String? token = await FirebaseMessaging.instance.getToken();
                                  if(token!=null){
                                    print("Saved the token");
                                    UserSimplePreference.setFcmToken(token);
                                  }

                                  if(provider.profileData !=null )
                                    {
                                      setState(() {
                                        isLoading=true;
                                      });
                                      provider.signupUserProfile(mobileController.text, nameController.text, File(provider.profileData!.path),context).then((value){
                                        setState(() {
                                          isLoading=false;
                                        });
                                        showToast("Profile registered successfully",isError: false);
                                      }).onError((e,s){
                                        setState(() {
                                          isLoading=false;
                                        });
                                        showToast("Failed to register");
                                      });

                                    }
                                  else{
                                    setState(() {
                                      isLoading=true;
                                    });
                                    provider.signupUser(mobileController.text, nameController.text, context).then((value){
                                      showToast("Profile registered successfully",isError: false);
                                      setState(() {
                                        isLoading=false;
                                      });
                                    }).onError((e,s){
                                      setState(() {
                                        isLoading=false;
                                      });
                                      showToast("Failed to register");
                                    });
                                  }
                                },
                                child: Container(
                                  margin: const EdgeInsets.only(bottom: 10),
                                  height: SizeConfig.screenHeight * 0.07,
                                  width: SizeConfig.screenWidth * 0.95,
                                  padding: const EdgeInsets.fromLTRB(
                                      20.0, 0.0, 20.0, 0.0),
                                  decoration: BoxDecoration(
                                    color: const Color(0xFFF15025),
                                    borderRadius: BorderRadius.circular(12.0),
                                  ),
                                  child: const Center(
                                    child: Text('Register',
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
                  ),
                )
              ],
            ),
        ),
      ),
    );
  }

  Widget ImageOptionn(AuthProvider provider,BuildContext context)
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
                provider.pickSignupImage(1);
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
                provider.pickSignupImage(0);
                Navigator.pop(context);
              },
            ),
          ],
        ),
      ),
    );
  }



}
