



import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:futsal_arena_vendor/utils/constants.dart';
import 'package:futsal_arena_vendor/view/staff/models/staff_event_model.dart';
import 'package:futsal_arena_vendor/view/staff/service/staff_provider.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

class StaffEvent extends StatefulWidget{
  StaffEventModel staffEventModel;

  StaffEvent(this.staffEventModel);

  @override
  State<StatefulWidget> createState() =>_StaffEventState();
}

class _StaffEventState extends State<StaffEvent>{
  late StaffProvider _staffProvider;

  @override
  void initState() {
    super.initState();
    _staffProvider=Provider.of<StaffProvider>(context,listen: false);

    print(widget.staffEventModel.start_date!+" "+widget.staffEventModel.start_time!);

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
                Text("${widget.staffEventModel.event_title}",style: TextStyle(color: Colors.black,fontWeight: FontWeight.w700,fontSize: 16),),
                Text("${widget.staffEventModel.field_name}",style: TextStyle(color: Colors.black,fontSize: 14,fontWeight: FontWeight.w500),),
                SizedBox(height: 4,),
                Text("Starts at ${DateFormat("hh:mm a MMM dd, yyyy").format(DateTime.parse(widget.staffEventModel.start_date!+" "+widget.staffEventModel.start_time!))}",style: TextStyle(color: primaryOrange,fontWeight: FontWeight.w600,fontSize: 12),)
              ],
            ),
          ),
          Checkbox(
              activeColor: primaryOrange,
              value: _staffProvider.manageStaffModel!.events!.contains(widget.staffEventModel.id), onChanged: (value){
            setState(() {
              if(_staffProvider.manageStaffModel!.events!.contains(widget.staffEventModel.id)){
                _staffProvider.manageStaffModel!.events!.remove(widget.staffEventModel.id!);
              }else{
                _staffProvider.manageStaffModel!.events!.add(widget.staffEventModel.id!);
              }
            });
          })
        ],
      ),
    );
  }
}