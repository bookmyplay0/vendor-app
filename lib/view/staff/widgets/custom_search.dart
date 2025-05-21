


import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:futsal_arena_vendor/utils/constants.dart';

class CustomSearch extends StatefulWidget{
  Color? borderColor;
  Color? iconColor;
  String hint;
  TextEditingController controller;
  Widget? suffix;
  FocusNode? focusNode;


  CustomSearch(
      {this.borderColor=Colors.white,
      this.iconColor=primaryOrange,
      this.hint="",
      required this.controller,this.suffix,this.focusNode});

  @override
  State<StatefulWidget> createState() =>_CustomSearchState();
}

class _CustomSearchState extends State<CustomSearch>{
  FocusNode _focusNode=FocusNode();
  bool isSearchFocused=false;

  @override
  void initState() {
    super.initState();

    if(widget.focusNode!=null){
      _focusNode=widget.focusNode!;
    }

    _focusNode.addListener((){
      setState(() {
        isSearchFocused=_focusNode.hasFocus;
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.all(Radius.circular(10)),
        border: Border.all(color: widget.borderColor!,width: 1),
        color: Colors.grey.withValues(alpha: 0.12)
      ),
      child: TextFormField(
        controller: widget.controller,
        focusNode: _focusNode,
        textInputAction: TextInputAction.search,
        decoration: InputDecoration(
          hintText: "${widget.hint}",
          suffixIcon: widget.suffix,
          border: InputBorder.none,
          prefixIcon: Padding(
            padding: EdgeInsets.all(12),
              child: Icon(Icons.search_sharp,color: isSearchFocused?widget.iconColor:Colors.grey,))
        ),
      ),
    );
  }

}