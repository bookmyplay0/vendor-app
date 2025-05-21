



import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:futsal_arena_vendor/providers/booking_provider.dart';
import 'package:futsal_arena_vendor/utils/constants.dart';
import 'package:futsal_arena_vendor/utils/custom_exception.dart';
import 'package:futsal_arena_vendor/view/staff/models/contact_model.dart';
import 'package:futsal_arena_vendor/view/staff/models/staff_permission.dart';
import 'package:futsal_arena_vendor/view/staff/service/staff_provider.dart';
import 'package:futsal_arena_vendor/view/staff/widgets/permission_item.dart';
import 'package:futsal_arena_vendor/view/staff/widgets/slectable_chip.dart';
import 'package:futsal_arena_vendor/view/staff/widgets/staff_event.dart';
import 'package:futsal_arena_vendor/view/staff/widgets/staff_field.dart';
import 'package:persistent_bottom_nav_bar_v2/persistent_bottom_nav_bar_v2.dart';
import 'package:provider/provider.dart';

import '../../utils/size_config.dart';
import 'contact_picker.dart';

class ManageStaff extends StatefulWidget{
  int staffId;
  ContactModel? contact;

  ManageStaff(this.contact,this.staffId);

  @override
  State<StatefulWidget> createState() =>_ManageStaff();
}

class _ManageStaff extends State<ManageStaff>{
  late StaffProvider _staffProvider;
  int selectedRoleIndex=-1;

  @override
  void initState() {
    super.initState();
    _staffProvider=Provider.of<StaffProvider>(context,listen: false);
    WidgetsBinding.instance.addPostFrameCallback((_) async {
        _staffProvider.getStaffDetail(widget.staffId).then((value){
          setState(() {
            selectedRoleIndex=_staffProvider.staffData!.roles!.indexWhere((role)=>role.is_staff_role==true);
          });
        });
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
            'Manage Staff',
            style: TextStyle(fontSize:18,color: Color(0xFF232329),fontFamily: 'Poppins',fontWeight: FontWeight.w700)
        ),
      ),
      body: SafeArea(child: Container(
        margin: EdgeInsets.symmetric(horizontal: 16),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 10,),

              if(_staffProvider.manageStaffModel!=null)
              ...[

                Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.all(Radius.circular(10)),
                    border: Border.all(color: Colors.grey.withValues(alpha: 0.3),width: 1),
                  ),
                  padding: EdgeInsets.all(8),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Expanded(
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text("${_staffProvider.manageStaffModel!.name}",style: TextStyle(color: Colors.black,fontSize: 16),),
                            SizedBox(height: 4,),
                            Text("${_staffProvider.manageStaffModel!.mobile}",style: TextStyle(color: Colors.black.withValues(alpha: 0.8),fontSize: 14),)
                          ],
                        ),
                      ),

                      InkWell(
                        onTap: (){
                          pushScreen(
                              context,
                              screen:  ContactPickerScreen(),
                              withNavBar: false).then((contact)async{
                            if(contact is ContactModel){
                              setState(() {
                                _staffProvider.manageStaffModel!.name=contact.name;
                                _staffProvider.manageStaffModel!.mobile=contact.contact;
                              });
                            }
                          });
                        },
                        child: Padding(
                            padding: EdgeInsets.symmetric(horizontal: 12,vertical: 6),
                            child: Text("Change",style: TextStyle(color: Colors.blueAccent,fontSize: 14),)),
                      ),
                    ],
                  ),
                ),

                SizedBox(height: 10,),
                Align(
                  alignment: Alignment.topRight,
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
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
                            value: _staffProvider.manageStaffModel!.is_active==1,
                            onChanged: (value) {
                              setState(() {
                                _staffProvider.manageStaffModel!.is_active = value?1:0;
                              });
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
              ],

              if(_staffProvider.staffData==null)
                Center(child: Padding(
                    padding: EdgeInsets.only(top: 20),
                    child: CircularProgressIndicator(color: primaryOrange,)),),

              if(_staffProvider.staffData!=null)
              ...[
                SizedBox(height: 10,),
                Text("Select Role",style: TextStyle(fontSize: 16,color: Colors.black,fontWeight: FontWeight.w700),),
                SizedBox(height: 10,),
                SelectableChipsWrap(_staffProvider.staffData!.roles!,(index){
                  setState(() {
                    selectedRoleIndex=index;
                  });
                }),
                SizedBox(height: 10,),

                if(selectedRoleIndex>=0)
                Wrap(
                    runSpacing: 8,
                    spacing: 32,
                    children: (_staffProvider.staffData!.roles!.elementAt(selectedRoleIndex).permissions??[]).map((permission){
                      return PermissionItem(permission.title!, permission.has_permission!);
                }).toList()),

                SizedBox(height: 10,),

                if(_staffProvider.staffData!.fields!=null && _staffProvider.staffData!.fields!.isNotEmpty)
                ...[
                  Text("Select Fields",style: TextStyle(fontSize: 16,color: Colors.black,fontWeight: FontWeight.w700),),
                  SizedBox(height: 10,),
                  ListView.builder(
                      shrinkWrap: true,
                      physics: NeverScrollableScrollPhysics(),
                      itemCount: _staffProvider.staffData!.fields!.length,
                      itemBuilder: (context,index){
                        return StaffField(_staffProvider.staffData!.fields!.elementAt(index));
                      }),
                ],

                if(_staffProvider.staffData!.events!=null && _staffProvider.staffData!.events!.isNotEmpty)
                  ...[
                  SizedBox(height: 20,),
                  Text("Select Events",style: TextStyle(fontSize: 16,color: Colors.black,fontWeight: FontWeight.w700),),
                  ListView.builder(
                      shrinkWrap: true,
                      physics: NeverScrollableScrollPhysics(),
                      itemCount: _staffProvider.staffData!.events!.length,
                      itemBuilder: (context,index){
                        return StaffEvent(_staffProvider.staffData!.events!.elementAt(index));
                      }),
                ],

                SizedBox(height: 40,),
                SizedBox(
                    width: double.infinity,
                    height: 48,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: primaryOrange,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.all(Radius.circular(10))
                        )
                      ),
                        onPressed: (){
                        if(widget.contact==null){
                          _staffProvider.updateStaffDetail().then((value){
                            showToast("Staff updated successfully",isError: false);
                            Navigator.of(context).pop();
                          }).onError((CustomException error,stack){
                            showToast(error.message);
                          });
                        }else{
                          _staffProvider.addStaffDetail().then((value){
                            showToast("Staff added successfully",isError: false);
                            Navigator.of(context).pop();
                          }).onError((CustomException error,stack){
                            showToast(error.message);
                          });
                        }
                        }, child: _staffProvider.isLoading?Center(child: CircularProgressIndicator(color: Colors.white,),):Text("Save",style: TextStyle(color: Colors.white),)))
              ],
            ],
          ),
        ),
      )),
    );
  }
}