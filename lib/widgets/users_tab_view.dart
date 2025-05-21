import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:futsal_arena_vendor/models/user_model.dart';
import 'package:futsal_arena_vendor/providers/user_provider.dart';
import 'package:futsal_arena_vendor/utils/constants.dart';
import 'package:futsal_arena_vendor/view/add_new_user.dart';
import 'package:futsal_arena_vendor/view/edit_user.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:persistent_bottom_nav_bar_v2/persistent_bottom_nav_bar_v2.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../utils/shared_preferences.dart';
import '../utils/size_config.dart';

class UsersTabView extends StatefulWidget {
  const UsersTabView({super.key});

  @override
  State<UsersTabView> createState() => _UsersTabViewState();
}

class _UsersTabViewState extends State<UsersTabView> {

  int vendorId = -1;
  checkID() async
  {
    vendorId=await UserSimplePreference.getVendorId();
  }

  @override
  void initState(){
    super.initState();
    checkID();
    // WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
    //   Provider.of<UserProvider>(context,listen: false).checkID();
    // });
  }


  @override
  Widget build(BuildContext context) {

    final provider = Provider.of<UserProvider>(context,listen: false) ;
    return Scaffold(

      backgroundColor:Colors.white,
      floatingActionButton: Padding(
        padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
        child: ElevatedButton(
          onPressed: () {
            provider.getVendorUserAddDetails(vendorId.toString());
            pushScreen(
                context,
                screen: const AddNewUserPage(),
                withNavBar: false);
             },
          style: ElevatedButton.styleFrom(
              padding: const EdgeInsets.symmetric(vertical: 10),
              backgroundColor: primaryOrange,
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(9))),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Transform.scale(
                scale: 0.6,
                child: const Icon(
                  Icons.add,
                  color: Colors.white,
                ),
              ),
              Text(
                'ADD NEW USER',
                textAlign: TextAlign.center,
                style: GoogleFonts.poppins(
                  color: Colors.white,
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                ),
              )
            ],
          ),
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      body: Padding(
        padding: const EdgeInsets.only(left: 12.0,right: 12, bottom: 50,top: 12),
        child: Consumer<UserProvider>(
            builder: (context, value, child) {
              if(value.isLoading)
                {
                  return const Center(child: CircularProgressIndicator(color: primaryOrange));
                }
              if(value.allUsersList.isEmpty)
              {
                return  Center(child: Text("No user added"));
              }
              return ListView.builder(
                  itemCount: value.allUsersList.length,
                  padding: EdgeInsets.zero,
                  itemBuilder: (BuildContext context, int index) {
                    return GestureDetector(
                        onTap: (){
                          value.getVendorUserEditDetails(value.allUsersList[index].id.toString());
                         pushScreen(
                              context,
                              screen: const EditUser(),
                              withNavBar: false);
                        },
                        child: userCard(value.allUsersList[index]));
                  });
            }),
      ),
    );
  }
  Widget userCard(UserData userModel)
  {
    return Container(
      margin: const EdgeInsets.only(bottom: 20),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
          color: const Color(0xFFF7F7F7),
          borderRadius: BorderRadius.circular(8),
          boxShadow: [
            BoxShadow(
                color: Colors.black.withOpacity(0.05),
                offset: const Offset(0, 3),
                blurRadius: 1)
          ]),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              SizedBox(
                width: 60,
                height: 60,
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(100),
                  child:  (userModel.profile == "") ?
                  CachedNetworkImage(
                   imageUrl: "https://cdn-icons-png.flaticon.com/128/64/64572.png",
                    fit: BoxFit.cover,
                    height: getProportionateScreenHeight(50),
                    width: getProportionateScreenHeight(50),
                  ):

                  CachedNetworkImage(
                    imageUrl: userModel.profile,
                    fit: BoxFit.cover,
                    height: getProportionateScreenHeight(50),
                    width: getProportionateScreenHeight(50),
                  ),
                ),
              ),
              SizedBox(
                width: getProportionateScreenWidth(11),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    userModel.name,
                    style: GoogleFonts.poppins(
                        fontSize: 12,
                        color: const Color(0xFF1E1E1E),
                        fontWeight: FontWeight.w600),
                  ),
                  const SizedBox(
                    height: 3,
                  ),
                  Text(
                    "Mobile : ${userModel.mobile}",
                    style: GoogleFonts.poppins(
                        fontSize: 10,
                        color: const Color(0xFF606063),
                        fontWeight: FontWeight.w600),
                  )
                ],
              )
            ],
          ),
          Text(
            userModel.title??"",
            style: GoogleFonts.poppins(
              color: const Color(0xFFF15025),
              fontSize: 10,
              fontWeight: FontWeight.w600,
            ),
          )
        ],
      ),
    );
  }
}
