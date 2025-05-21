


import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:futsal_arena_vendor/utils/constants.dart';
import 'package:futsal_arena_vendor/view/staff/models/staff_model.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:persistent_bottom_nav_bar_v2/persistent_bottom_nav_bar_v2.dart';

import '../../../utils/size_config.dart';
import '../manage_staff.dart';

class StaffView extends StatelessWidget{
  StaffModel staffModel;

  StaffView(this.staffModel);

  @override
  Widget build(BuildContext context){

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 10,vertical: 6),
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
              Container(
                width: 60,
                height: 60,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.all(Radius.circular(4)),
                  color: primaryOrange,
                ),
                child: Center(
                  child: Text("${staffModel.name!=null && staffModel.name!.length>=2?staffModel.name!.replaceAll(" ", "")!.substring(0,2).toUpperCase():""}",style: TextStyle(color: Colors.white,fontSize: 16,fontWeight: FontWeight.w800),),
                ),
              ),
              SizedBox(
                width: getProportionateScreenWidth(11),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    staffModel.name!,
                    style: GoogleFonts.poppins(
                        fontSize: 12,
                        color: const Color(0xFF1E1E1E),
                        fontWeight: FontWeight.w600),
                  ),
                  const SizedBox(
                    height: 3,
                  ),
                  Text(
                    "Mobile : ${staffModel.mobile}",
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
            staffModel.role??"",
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