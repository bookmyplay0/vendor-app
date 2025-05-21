import 'package:flutter/material.dart';
import 'package:futsal_arena_vendor/utils/constants.dart';
import 'package:futsal_arena_vendor/utils/size_config.dart';
import 'package:futsal_arena_vendor/widgets/roles_tab_view.dart';
import 'package:futsal_arena_vendor/widgets/users_tab_view.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

import '../providers/user_provider.dart';

class UsersAndRolesPage extends StatefulWidget {
  const UsersAndRolesPage({super.key});


  @override
  State<UsersAndRolesPage> createState() => _UsersAndRolesPageState();
}

class _UsersAndRolesPageState extends State<UsersAndRolesPage> {

  @override
  void initState(){
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      Provider.of<UserProvider>(context,listen: false).checkID();
    });
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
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
            'User and Roles',
            style: TextStyle(fontSize:18,color: Color(0xFF232329),fontFamily: 'Poppins',fontWeight: FontWeight.w700)
          ),
          bottom: TabBar(
            labelColor: primaryOrange,
            unselectedLabelColor: const Color(0xFF6E6E6E),
            indicatorColor: primaryOrange,
            indicatorSize: TabBarIndicatorSize.tab,
            labelStyle: GoogleFonts.poppins(
                color: Colors.black, fontSize: 16, fontWeight: FontWeight.w700),
            tabs: const [
              Tab(
                text: 'USERS',
              ),
              Tab(
                text: 'ROLES',
              ),
            ],
          ),
        ),
        body: const TabBarView(
            children: [
              UsersTabView(),
              RolesTabView()
            ]),
      ),
    );
  }
}
