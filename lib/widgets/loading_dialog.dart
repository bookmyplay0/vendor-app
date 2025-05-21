import 'package:flutter/material.dart';

import '../utils/constants.dart';
class LoadingDialog extends StatefulWidget {
  final String Message;
  const LoadingDialog({ required this.Message,Key? key}) : super(key: key);

  @override
  State<LoadingDialog> createState() => _LoadingDialogState();
}

class _LoadingDialogState extends State<LoadingDialog> {
  @override
  Widget build(BuildContext context) {
    return Center(
      child: AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
        ),
        backgroundColor: Colors.white,
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            CircularProgressIndicator(color: primaryOrange),
            SizedBox(height: 16),
            Text(
              widget.Message,
              style: TextStyle(fontSize:18,color: primaryOrange,fontFamily: 'Poppins',fontWeight: FontWeight.w700),
            ),
          ],
        ),
      ),
    );
  }
}
