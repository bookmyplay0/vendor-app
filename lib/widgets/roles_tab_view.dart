import 'package:flutter/material.dart';
import 'package:futsal_arena_vendor/providers/roles_provider.dart';
import 'package:futsal_arena_vendor/utils/constants.dart';
import 'package:futsal_arena_vendor/view/add_role_page.dart';
import 'package:futsal_arena_vendor/view/edit_role_page.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:persistent_bottom_nav_bar_v2/persistent_bottom_nav_bar_v2.dart';
import 'package:provider/provider.dart';

class RolesTabView extends StatefulWidget {
  const RolesTabView({super.key});

  @override
  State<RolesTabView> createState() => _RolesTabViewState();
}

class _RolesTabViewState extends State<RolesTabView> {
  var allRoles;
  @override
  void initState() {

    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      allRoles =
          Provider.of<RoleProvider>(context, listen: false).getAllRoles();
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor: Colors.white,
      floatingActionButton: Padding(
        padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
        child: ElevatedButton(
          onPressed: () {
            pushScreen(context,
                screen: const AddRolePage(), withNavBar: false);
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
                'ADD NEW ROLE',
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
        padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 10),
        child: Consumer<RoleProvider>(builder: (context, value, child) {
          return ListView.builder(
              itemCount: value.allRoles.length,
              itemBuilder: (BuildContext context, int index) {
                return GestureDetector(
                    onTap: (){
                      pushScreen(context,
                          screen: EditRolePage(dataRole: value.allRoles[index], indexId: index ), withNavBar: false);
                    },
                    child: roleCard(value.allRoles[index].roleTitle));
              });
        }),
      ),
    );
  }

  Widget roleCard(String data) {
    return Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        margin: const EdgeInsets.only(bottom: 20),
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
          children: [
            Text(
              data,
              style: GoogleFonts.poppins(
                color: const Color(0xFF1E1E1E),
                fontSize: 12,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ));
  }
}
