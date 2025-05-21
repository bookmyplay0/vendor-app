



import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:futsal_arena_vendor/view/staff/contact_picker.dart';
import 'package:futsal_arena_vendor/view/staff/manage_staff.dart';
import 'package:futsal_arena_vendor/view/staff/models/contact_model.dart';
import 'package:futsal_arena_vendor/view/staff/service/staff_provider.dart';
import 'package:futsal_arena_vendor/view/staff/widgets/staff_view.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:persistent_bottom_nav_bar_v2/persistent_bottom_nav_bar_v2.dart';
import 'package:provider/provider.dart';

import '../../utils/constants.dart';
import '../../utils/size_config.dart';

class Staffs extends StatefulWidget{
  @override
  State<StatefulWidget> createState() =>_StaffsState();
}


class _StaffsState extends State<Staffs>{
  late StaffProvider _staffProvider;

  @override
  void initState() {
    super.initState();
    _staffProvider=Provider.of<StaffProvider>(context,listen: false);

    WidgetsBinding.instance.addPostFrameCallback((_) async {
      _staffProvider.getStaffs();
    });
  }

  @override
  Widget build(BuildContext context) {
    _staffProvider=Provider.of<StaffProvider>(context,listen: true);
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        leadingWidth: SizeConfig.screenWidth*0.07,
        leading: IconButton(
          onPressed: (){
            Navigator.pop(context);
          },
          icon: Icon(Icons.arrow_back_rounded,color: Color(0xFF232329)),
        ),
        title: Text(
            'Staffs',
            style: TextStyle(fontSize:18,color: Color(0xFF232329),fontFamily: 'Poppins',fontWeight: FontWeight.w700)
        ),
      ),
      floatingActionButton: Padding(
        padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
        child: ElevatedButton(
          onPressed: () {
            pushScreen(
                context,
                screen:  ContactPickerScreen(),
                withNavBar: false).then((contact)async{
                  if(contact is ContactModel){
                    await _staffProvider.initStaffModel();
                    _staffProvider.manageStaffModel!.name=contact.name;
                    _staffProvider.manageStaffModel!.mobile=contact.contact;

                    pushScreen(context, screen: ManageStaff(contact,-1),withNavBar: false).whenComplete((){
                      _staffProvider.getStaffs();
                    });
                    print(contact.name);
                    print(contact.contact);
                  }
            });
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
                'Add Staff',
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
      body: SafeArea(child: _staffProvider.isLoading?Expanded(child: Center(child: CircularProgressIndicator(color: primaryOrange,),)):_staffProvider.staffs.isNotEmpty?ListView.builder(
          itemCount: _staffProvider.staffs.length,
          shrinkWrap: true,
          itemBuilder: (context,index){
        return InkWell(
            onTap: ()async{
              await _staffProvider.initStaffModel();
              pushScreen(context, screen: ManageStaff(null,_staffProvider.staffs.elementAt(index).id!),withNavBar: false).whenComplete((){
                _staffProvider.getStaffs();
              });
            },
            child: StaffView(_staffProvider.staffs.elementAt(index)));
      }):Expanded(child: Text("No staffs found",style: TextStyle(color: Colors.black,fontSize: 16),))),
    );
  }
}