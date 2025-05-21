import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:futsal_arena_vendor/providers/roles_provider.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

import '../models/role_model.dart';
import '../utils/constants.dart';
import '../utils/size_config.dart';
import '../services/role_service.dart';

class EditRolePage extends StatefulWidget {
  final VendorRole dataRole;
  final int indexId;
  const EditRolePage({required this.dataRole,required this.indexId,Key? key}) : super(key: key);

  @override
  State<EditRolePage> createState() => _EditRolePageState();
}

class _EditRolePageState extends State<EditRolePage> {
  String selectedOption = "Select Role";

  List<Map<String, dynamic>> permissions = [];
  List<Map<String, dynamic>> roles = [];
  var allRoles;

  @override
  void initState() {
    // Provider.of<RoleProvider>(context).getAllRoles();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      allRoles = Provider.of<RoleProvider>(context, listen: false).getAllRoles();
      RoleService().getAllPermissions(widget.dataRole.roleId.toString()).then((value) {
        setState(() {
          permissions = value;
        });
      });
      RoleService().fetchVendorRoles().then((value) {
        setState(() {
          roles = value;
        });
      });

      final roleProviderModel = Provider.of<RoleProvider>(context, listen: false);

      roleProviderModel.clear();
      roleProviderModel.setTitle(
          roleProviderModel.allRoles[widget.indexId].roleTitle);
      roleProviderModel.setRoleId(
          roleProviderModel.allRoles[widget.indexId].roleId);
      roleProviderModel.setPermissions(roleProviderModel
          .allRoles[widget.indexId].permissions);


    });




    super.initState();
  }



  @override
  Widget build(BuildContext context) {
    SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
        statusBarColor: Colors.white,
        statusBarIconBrightness: Brightness.dark));

    final provider = Provider.of<RoleProvider>(context, listen: false);

    return Scaffold(
      resizeToAvoidBottomInset: false,
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Consumer<RoleProvider>(
            builder: (context, roleProviderModel, child) {




          return SingleChildScrollView(
            child: Column(children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(0, 2, 10, 0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        IconButton(
                            onPressed: () {
                              Navigator.pop(context);
                            },
                            icon: const Icon(Icons.arrow_back_rounded,
                                color: Color(0xFF232329))),
                        Text('Edit role',
                            style: GoogleFonts.poppins(
                                fontSize: 18,
                                color: const Color(0xFF232329),
                                fontWeight: FontWeight.w700)),
                      ],
                    ),
                  ],
                ),
              ),
              // Visibility(
              //   visible: !isVisible,
              //   child: Container(
              //     margin: const EdgeInsets.symmetric(vertical: 20),
              //     padding:
              //         const EdgeInsets.symmetric(vertical: 10, horizontal: 20),
              //     height: SizeConfig.screenHeight * 0.065,
              //     width: SizeConfig.screenWidth * 0.9,
              //     decoration: BoxDecoration(
              //       color: const Color(0xFFD9D9D9),
              //       borderRadius: BorderRadius.circular(8.0),
              //     ),
              //     child: DropdownButton<String>(
              //       value: selectedOption,
              //       onChanged: (String? newValue) {
              //         setState(() {
              //           selectedOption = newValue!;
              //           if (selectedOption == "Custom") {
              //             isVisible = !isVisible;
              //           }
              //         });
              //       },
              //       underline: Container(),
              //       items: [
              //         DropdownMenuItem<String>(
              //           value: 'Select Role',
              //           onTap: () {
              //             roleProviderModel.clear();
              //             setState(() {});
              //           },
              //           child: Text('Select Role',
              //               style: GoogleFonts.poppins(
              //                   fontSize: 12,
              //                   color: const Color(0xFF6F6F6F),
              //                   fontWeight: FontWeight.w600)),
              //         ),
              //         ...List.generate(
              //           roleProviderModel.allRoles.length,
              //           (index) {
              //             return DropdownMenuItem<String>(
              //               onTap: () {
              //                 roleProviderModel.clear();
              //                 roleProviderModel.setTitle(
              //                     roleProviderModel.allRoles[index].roleTitle);
              //                 roleProviderModel.setRoleId(
              //                     roleProviderModel.allRoles[index].roleId);
              //                 roleProviderModel.setPermissions(roleProviderModel
              //                     .allRoles[index].permissions);
              //               },
              //               value: roleProviderModel.allRoles[index].roleTitle,
              //               child: Text(
              //                   roleProviderModel.allRoles[index].roleTitle,
              //                   style: GoogleFonts.poppins(
              //                       fontSize: 12,
              //                       color: const Color(0xFF6F6F6F),
              //                       fontWeight: FontWeight.w600)),
              //             );
              //           },
              //         ),
              //
              //
              //         DropdownMenuItem<String>(
              //           value: "Custom",
              //           onTap: () {
              //             roleProviderModel.clear();
              //             // setState(() {});
              //           },
              //           child: Text("Custom",
              //               style: GoogleFonts.poppins(
              //                   fontSize: 12,
              //                   color: const Color(0xFF6F6F6F),
              //                   fontWeight: FontWeight.w600)),
              //         ),
              //       ],
              //     ),
              //   ),
              // ),
              // Visibility(
              //   visible: isVisible,
              //   child: Column(
              //     children: [
              //       Container(
              //         width: SizeConfig.screenWidth * 0.9,
              //         decoration: BoxDecoration(
              //             color: Colors.white,
              //             borderRadius: BorderRadius.circular(8),
              //             border: Border.all(color: primaryOrange, width: 1),
              //             boxShadow: [
              //               BoxShadow(
              //                   offset: const Offset(0, 3),
              //                   blurRadius: 1,
              //                   spreadRadius: 0,
              //                   color: Colors.black.withOpacity(0.05))
              //             ]),
              //         margin: const EdgeInsets.symmetric(vertical: 10),
              //         padding: const EdgeInsets.symmetric(
              //             vertical: 4, horizontal: 15),
              //         child: Row(
              //           mainAxisAlignment: MainAxisAlignment.spaceBetween,
              //           children: [
              //             Text(selectedOption,
              //                 style: GoogleFonts.poppins(
              //                     fontSize: 12,
              //                     color: primaryOrange,
              //                     fontWeight: FontWeight.w600)),
              //             IconButton(
              //                 onPressed: () {
              //                   setState(() {
              //                     isVisible = !isVisible;
              //                     selectedOption = "Select Role";
              //                   });
              //                 },
              //                 icon: const Icon(Icons.cancel_outlined,
              //                     color: primaryOrange, size: 25))
              //           ],
              //         ),
              //       ),
              //       Container(
              //         width: SizeConfig.screenWidth * 0.9,
              //         margin: const EdgeInsets.symmetric(vertical: 5),
              //         child: TextField(
              //           onChanged: (value) {
              //             roleProviderModel.title = value;
              //           },
              //           decoration: InputDecoration(
              //             labelText: 'Role Name',
              //             labelStyle: GoogleFonts.poppins(
              //                 fontSize: 14,
              //                 color: primaryOrange,
              //                 fontWeight: FontWeight.w600),
              //             alignLabelWithHint: true,
              //             contentPadding: const EdgeInsets.symmetric(
              //                 vertical: 15.0, horizontal: 10),
              //             border: OutlineInputBorder(
              //               borderRadius: BorderRadius.circular(6),
              //               borderSide: const BorderSide(
              //                   width: 1, color: Color(0xFF6F6F6F)),
              //             ),
              //             focusedBorder: OutlineInputBorder(
              //               borderRadius: BorderRadius.circular(4),
              //               borderSide: const BorderSide(
              //                   width: 1, color: primaryOrange),
              //             ),
              //           ),
              //         ),
              //       ),
              //     ],
              //   ),
              // ),

              Container(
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
                margin: EdgeInsets.symmetric(vertical: 10),
                padding: EdgeInsets.symmetric(vertical: 15,horizontal: 15),
                child: Text(widget.dataRole.roleTitle,style: TextStyle(fontSize: 14, color: primaryOrange, fontFamily: 'Poppins', fontWeight: FontWeight.w600)),
              ),

              Padding(
                padding: const EdgeInsets.fromLTRB(20, 30, 0, 0),
                child: Align(
                    alignment: Alignment.centerLeft,
                    child: Text('Permissions',
                        style: GoogleFonts.poppins(
                            fontSize: 16,
                            color: const Color(0xFF1E1E1E),
                            fontWeight: FontWeight.w600))),
              ),
              const SizedBox(height: 10),
              GridView.builder(
                  shrinkWrap: true,
                  itemCount: permissions.length,
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2, mainAxisExtent: 40),
                  itemBuilder: (context, index) {
                    final role = permissions[index];
                    final roleId = role['id'] as int;
                    final roleTitle = role['title'] as String;
                    return
                      CheckboxListTile(
                        title: Text("${roleTitle}"),
                        value: roleProviderModel.permissions.contains(roleId),
                        activeColor: primaryOrange,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(4.0),
                        ),
                        controlAffinity: ListTileControlAffinity.leading,
                        onChanged: (value) {
                          if (value != null && value) {
                            roleProviderModel.addPermission(roleId);
                          } else {
                            roleProviderModel.removePermission(roleId);
                          }

                        },
                      );
                    //   Row(
                    //     children: [
                    //       Checkbox(
                    //         value: roleProviderModel.permissions.contains(roleId),
                    //         activeColor: primaryOrange,
                    //         shape: RoundedRectangleBorder(
                    //           borderRadius: BorderRadius.circular(4.0),
                    //         ),
                    //         onChanged: (value) {
                    //           if (value != null && value) {
                    //             roleProviderModel.addPermission(roleId);
                    //           } else {
                    //             roleProviderModel.removePermission(roleId);
                    //           }
                    //           setState(() {});
                    //         },
                    //       ),
                    //       Text(roleTitle,
                    //           style: GoogleFonts.poppins(
                    //               fontSize: 14,
                    //               color: Colors.black,
                    //               fontWeight: FontWeight.w400))
                    //     ],
                    // );
                  })
            ]),
          );
        }),
      ),
      floatingActionButton: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 15),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            GestureDetector(
              onTap: () {
                provider.clear();

                Navigator.of(context)
                    .pop(); // close the dialog box when cancel button is pressed
              },
              child: Container(
                margin: const EdgeInsets.symmetric(vertical: 10),
                width: SizeConfig.screenWidth * 0.45,
                height: SizeConfig.screenHeight * 0.06,
                decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(width: 2, color: primaryOrange)),
                child: Center(
                    child: Text('CANCEL',
                        style: GoogleFonts.poppins(
                            fontSize: 14,
                            color: primaryOrange,
                            fontWeight: FontWeight.w500))),
              ),
            ),
            GestureDetector(
              onTap: () {
                      provider.updateVendorRole(context);
                    },
              child: Container(
                margin: const EdgeInsets.symmetric(vertical: 10),
                width: SizeConfig.screenWidth * 0.45,
                height: SizeConfig.screenHeight * 0.06,
                decoration: BoxDecoration(
                  color: primaryOrange,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Center(
                    child: Text('SAVE',
                        style: GoogleFonts.poppins(
                            fontSize: 14,
                            color: Colors.white,
                            fontWeight: FontWeight.w500))),
              ),
            )
          ],
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
    );
  }
}
