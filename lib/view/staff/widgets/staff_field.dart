



import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../utils/constants.dart';
import '../models/staff_field.dart';
import '../service/staff_provider.dart';

class StaffField extends StatefulWidget{
  StaffFieldModel staffFieldModel;

  StaffField(this.staffFieldModel);

  @override
  State<StatefulWidget> createState() =>_StaffFieldState();
}

class _StaffFieldState extends State<StaffField>{
  late StaffProvider _staffProvider;

  @override
  void initState() {
    super.initState();
    _staffProvider=Provider.of<StaffProvider>(context,listen: false);
  }

  @override
  Widget build(BuildContext context) {
    _staffProvider=Provider.of<StaffProvider>(context,listen: true);

    return Container(
      padding: EdgeInsets.symmetric(horizontal: 8,vertical: 4),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("${widget.staffFieldModel.field_name}",style: TextStyle(color: Colors.black,fontWeight: FontWeight.w700,fontSize: 14),),
                Text("${widget.staffFieldModel.address}",maxLines: 2,overflow: TextOverflow.ellipsis,style: TextStyle(color: Colors.black,fontSize: 14,fontWeight: FontWeight.w500),)
              ],
            ),
          ),
          Checkbox(
              activeColor: primaryOrange,
              value: _staffProvider.manageStaffModel!.fields!.contains(widget.staffFieldModel.id), onChanged: (value){
            setState(() {
              if( _staffProvider.manageStaffModel!.fields!.contains(widget.staffFieldModel.id)){
                _staffProvider.manageStaffModel!.fields!.remove(widget.staffFieldModel.id!);
              }else{
                _staffProvider.manageStaffModel!.fields!.add(widget.staffFieldModel.id!);
              }
            });
          })
        ],
      ),
    );
  }
}