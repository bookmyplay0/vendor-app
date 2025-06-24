



import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../utils/constants.dart';

class CustomButton extends StatefulWidget{
  String text;
  bool hasBackground;
  bool isBordered;
  Color borderColor;
  Function onButtonClicked;
  bool isLoading;


  CustomButton({required this.text, this.hasBackground=true,this.isBordered=false,this.borderColor=primaryOrange,required this.onButtonClicked,this.isLoading=false, required TextStyle textStyle});

  @override
  State<StatefulWidget> createState() =>_CustomButtonState();
}

class _CustomButtonState extends State<CustomButton>{
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 54,
      child: ElevatedButton(
          onPressed: (){
            if(widget.isLoading){
              return;
            }
            widget.onButtonClicked();
          },
          style: ElevatedButton.styleFrom(
              backgroundColor: !widget.isBordered?widget.hasBackground?primaryOrange:Colors.white:Colors.white,
              foregroundColor: !widget.isBordered?widget.hasBackground?Colors.white:primaryOrange:widget.borderColor,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12), // Rounded corners
              ),
              side: BorderSide(
                  color: widget.isBordered?widget.borderColor:widget.hasBackground?primaryOrange:Colors.white,
                  width: 1
              )
          ),
          child: widget.isLoading?SizedBox(width: 16,height: 16, child: CircularProgressIndicator(color: widget.hasBackground?Colors.white:Theme.of(context).primaryColorDark,)):Text(widget.text,style: TextStyle(fontWeight: FontWeight.w800),)),
    );
  }
}