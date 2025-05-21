


import 'package:flutter/material.dart';
import 'package:futsal_arena_vendor/utils/constants.dart';
import 'package:futsal_arena_vendor/view/staff/models/staff_role.dart';
import 'package:futsal_arena_vendor/view/staff/service/staff_provider.dart';
import 'package:provider/provider.dart';

class SelectableChipsWrap extends StatefulWidget {
  List<StaffRoleModel>roles;
  Function(int) onRoleSelected;

  SelectableChipsWrap(this.roles,this.onRoleSelected);

  @override
  _SelectableChipsWrapState createState() => _SelectableChipsWrapState();
}

class _SelectableChipsWrapState extends State<SelectableChipsWrap> {
  late StaffProvider _staffProvider;

  @override
  void initState() {
    super.initState();
    _staffProvider=Provider.of<StaffProvider>(context,listen: false);
  }

  @override
  Widget build(BuildContext context) {
    _staffProvider=Provider.of<StaffProvider>(context,listen: true);

    return Wrap(
      spacing: 4.0, // gap between chips horizontally
      runSpacing: 0.0, // gap between lines
      children: widget.roles.asMap().entries.map((entry) {
        int index = entry.key;
        var option = entry.value;
        return ChoiceChip(
          label: Text(option.title!,style: TextStyle(fontSize: 12),),
          backgroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.all(Radius.circular(20))
          ),
          showCheckmark: false,
          labelStyle: TextStyle(
            color: _staffProvider.manageStaffModel!.role_id == option.id?Colors.white:Colors.black
          ),
          selectedColor: primaryOrange,
          selected: _staffProvider.manageStaffModel!.role_id == option.id,
          onSelected: (bool selected) {
            widget.onRoleSelected(index);
            setState(() {
              _staffProvider.manageStaffModel!.role_id=option.id;
            });
          },
        );
      }).toList(),
    );
  }
}
