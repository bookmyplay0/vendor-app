import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class TermsConditionsPage extends StatelessWidget {
  const TermsConditionsPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {

    SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
        statusBarColor: Colors.white,
        statusBarIconBrightness: Brightness.dark
    ));

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
        title: Align(
          alignment: Alignment.centerLeft,
          child: Text('Terms of Service',style: TextStyle(fontSize:20,color: Color(0xFF3C3744),fontFamily: 'Poppins',fontWeight: FontWeight.w700)),
        ),
      ),
      body: SafeArea(
        child: Column(
          children: [
            const Padding(
              padding: EdgeInsets.all(20),
              child: Text(
                  'Don’t misuse our services. You may use our services only as permitted by law, including applicable expert and re-expert control laws and regulations. We may suspend or stop providing our services to you if you do not comply with our terms or policies or if we are investing suspected misconduct.\n\n'
                      'Don’t misuse our services. You may use our services only as permitted by law, including applicable expert and re-expert control laws and regulations. We may suspend or stop providing our services to you if you do not comply with our terms or policies or if we are investing suspected misconduct.\n\n'
                      'Don’t misuse our services. You may use our services only as permitted by law, including applicable expert and re-expert control laws and regulations. We may suspend or stop providing our services to you if you do not comply with our terms or policies or if we are investing suspected misconduct.\n\n'
                      'Don’t misuse our services. You may use our services only as permitted by law, including applicable expert and re-expert control laws and regulations. We may suspend or stop providing our services to you if you do not comply with our terms or policies or if we are investing suspected misconduct.\n\n',
                  style: TextStyle(fontSize:14,color: Color(0xFF615D68),fontFamily: 'Poppins',fontWeight: FontWeight.w400),
              ),
            ),
          ],
        ),
      ) ,
    );
  }
}
