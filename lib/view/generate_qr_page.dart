import 'dart:async';
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:futsal_arena_vendor/models/generate_qr_model.dart';
import 'package:futsal_arena_vendor/providers/generate_qr_provider.dart';
import 'package:futsal_arena_vendor/utils/constants.dart';
import 'package:futsal_arena_vendor/widgets/loading_dialog.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:image_gallery_saver/image_gallery_saver.dart';
import 'package:provider/provider.dart';
import '../utils/size_config.dart';
import 'package:qr_flutter/qr_flutter.dart';


class GenerateQrPage extends StatefulWidget {
  const GenerateQrPage({Key? key}) : super(key: key);

  @override
  State<GenerateQrPage> createState() => _GenerateQrPageState();
}

class _GenerateQrPageState extends State<GenerateQrPage> {

  TextEditingController nameController = TextEditingController();
  TextEditingController qrController = TextEditingController();
  TextEditingController fieldIdController = TextEditingController();
  String fieldName="My Futsal Field";

  int selectedIndex = -1;
  GlobalKey _qrCodeKey = GlobalKey();

  void initState() {
    super.initState();
    qrController.text = "not";

    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      Provider.of<QrProvider>(context, listen: false).getQrFields(1);
    });
  }

  @override
  Widget build(BuildContext context) {

    SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
        statusBarColor: Colors.white,
        statusBarIconBrightness: Brightness.dark
    ));

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Consumer<QrProvider>(
            builder: (context, value, child){

              if(value.isLoading)
                {
                  return Center(child: Padding(
                    padding: EdgeInsets.only(top: 50),
                    child: CircularProgressIndicator(color: primaryOrange),
                  ));
                }

              return Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Padding(
                    padding: const EdgeInsets.fromLTRB(0,2, 10, 0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            IconButton(
                                onPressed: (){
                                  Navigator.pop(context);
                                },
                                icon: const Icon(Icons.arrow_back_rounded,color: Color(0xFF232329))
                            ),
                            const Text('  Generate QR Code',style: TextStyle(fontSize:16,color: Color(0xFF232329),fontFamily: 'Poppins',fontWeight: FontWeight.w700)),
                          ],
                        ),
                      ],
                    ),
                  ),

                  if(value.dataFields.isEmpty)
                  Center(child: Text('No fields added',style: TextStyle(fontSize:14,color: Colors.grey,fontFamily: 'Poppins'))),
                  Container(
                    height: SizeConfig.screenHeight*0.12,
                    width: SizeConfig.screenWidth,
                    decoration:  BoxDecoration(
                      color: Colors.white,
                    ),
                    child: ListView.builder(
                            scrollDirection: Axis.horizontal,
                              itemCount: value.dataFields.length,
                              itemBuilder: (BuildContext context, int index) {
                                return GestureDetector(
                                  onTap: (){
                                    setState(() {
                                      nameController.text = value.dataFields[index].fieldOwner;
                                      qrController.text = value.dataFields[index].fieldLink;
                                      fieldIdController.text = value.dataFields[index].id.toString();
                                      fieldName=value.dataFields[index].fieldName;
                                      selectedIndex = index;
                                    });
                                  },
                                    child: generateCard(value.dataFields[index],selectedIndex == index ? true : false)
                                );
                              })
                  ),
                  SizedBox(height: SizeConfig.screenHeight*0.05),
                  RepaintBoundary(
                    key: _qrCodeKey,
                      child: Container(
                        color: Colors.white,
                        child: Container(
                          height: SizeConfig.screenHeight*0.45,
                          width: SizeConfig.screenWidth*0.65,
                          decoration: BoxDecoration(
                            color: Colors.grey[300],
                            boxShadow: [BoxShadow(
                              offset: Offset(0,4),
                              blurRadius: 15,
                              color: Colors.black.withOpacity(0.25)
                            )],
                            borderRadius: BorderRadius.circular(18),
                            image: DecorationImage(
                              image: AssetImage('assets/images/qrCard.png'), // Replace with your image path
                              fit: BoxFit.fill,
                            ),
                          ),
                          child: Column(
                            children: [
                              SizedBox(height: SizeConfig.screenHeight*0.06 ),
                              fieldName.split(" ").length>1?RichText(
                                text: TextSpan(
                                  text: fieldName.split(" ").first+" ",
                                  style: TextStyle(color: primaryBlue,fontWeight: FontWeight.bold,fontSize: 18),
                                  children: [
                                    
                                    if(fieldName.split(" ").length>1)
                                    TextSpan(
                                      text: fieldName.split(" ").sublist(1).join(" "),
                                      style: TextStyle(color: Colors.black,fontWeight: FontWeight.w600,fontSize: 18)
                                    )
                                  ]
                                ),
                              ): Text(fieldName,style: TextStyle(fontSize:16,color: Color(0xFF333333),fontFamily: 'Poppins',fontWeight: FontWeight.bold)),
                              Text(nameController.text.toString(),style: TextStyle(fontSize:12,color: Color(0xFF333333),fontFamily: 'Poppins',fontWeight: FontWeight.w700)),

                              SizedBox(height: SizeConfig.screenHeight*0.01 ),
                              if(qrController.text=="not")
                                Text("Choose any field to \ngenerate QR code",textAlign:TextAlign.center,style: TextStyle(fontSize:8,color: Color(0xFF333333),fontFamily: 'Poppins',fontWeight: FontWeight.w500)),
                              if(qrController.text!="not")
                              QrImageView(
                                    data: qrController.text,
                                    version: QrVersions.auto,
                                    size: SizeConfig.screenHeight*0.15,
                                  ),

                              // Image.network(qrController.text,
                              //   height: SizeConfig.screenHeight*0.15,
                              // )
                            ],
                          ),
                        ),
                      ),
                  ),
                  if(qrController.text!="not")
                  Padding(
                    padding: const EdgeInsets.all(15.0),
                    child: GestureDetector(
                      onTap: (){
                        showModalBottomSheet(
                            isScrollControlled: true,
                            context: context,
                            useRootNavigator: true,
                            shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.all(Radius.circular(SizeConfig.screenWidth * 0.05))),
                            builder: (context) {
                              return bottomSheet();
                            });
                      },
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.edit,color: Color(0xFF1E1E1E),size: 15),
                          Text(' Edit Name',
                              style: TextStyle(
                                  fontSize: 12,
                                  color: Color(0xFF1E1E1E),
                                  fontFamily: 'Poppins',
                                  fontWeight: FontWeight.w600)),
                        ],
                      ),
                    ),
                  ),
                  if(qrController.text!="not")
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 15),
                      child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Container(
                              width: SizeConfig.screenWidth*0.7,
                              child: Text(qrController.text,
                                  style: TextStyle(
                                      fontSize: 12,
                                      color: primaryBlue,
                                      fontFamily: 'Poppins',
                                      fontWeight: FontWeight.w800),
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                            IconButton(
                              onPressed: (){
                                _copyToClipboard(qrController.text);
                              },
                                icon: Icon(Icons.copy,color: primaryBlue,size: 15),
                            )
                          ],
                      ),
                    ),
                  if(qrController.text!="not")
                  GestureDetector(
                    onTap: (){
                      _saveQrCodeToGallery();
                    },
                    child: Container(
                      margin: const EdgeInsets.symmetric(vertical: 20),
                      width: SizeConfig.screenWidth*0.45,
                      height: SizeConfig.screenHeight*0.06,
                      decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(width: 1,color:primaryOrange)
                      ),
                      child:  Center(
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(Icons.file_download_outlined,color: primaryOrange,size: 15),
                              Text('  DOWNLOAD',style: TextStyle(fontSize:14,color: primaryOrange,fontFamily: 'Poppins',fontWeight: FontWeight.w500)),
                            ],
                          )),
                    ),
                  ),
                ],
              );
            }
          ),
        ),
      ),
    );
  }

  Widget generateCard(Datum data,bool check){

    return Container(
          height: SizeConfig.screenHeight*0.1,
          width: SizeConfig.screenWidth*0.6,
          padding: EdgeInsets.fromLTRB(20, 10, 0, 10),
          margin: EdgeInsets.symmetric(horizontal: 15),
          decoration: BoxDecoration(
            color: Color(0xFFE6E8E6),
              border: check ? Border.all(width: 1,color: primaryOrange) :null ,
              borderRadius: BorderRadius.circular(8)
          ),
          child:
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Text(data.fieldName,
                      style: TextStyle(
                          fontSize: 15,
                          color: Color(0xFF606063),
                          fontFamily: 'Poppins',
                          fontWeight: FontWeight.w600)),
                  Text(data.address,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                          fontSize: 11,
                          color: Color(0xFF606063),
                          fontFamily: 'Poppins',
                          fontWeight: FontWeight.w500)),
                  Text("Rs.${data.hourlyRate}/hr",
                      style: TextStyle(
                          fontSize: 11,
                          color: primaryOrange,
                          fontFamily: 'Poppins',
                          fontWeight: FontWeight.w600)),
            ],
          )
    );
  }
  Widget bottomSheet()
  {
    return Container(
      padding:
      EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom),
      decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.only(
              topLeft: Radius.circular(40), topRight: Radius.circular(40))),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
            decoration: const BoxDecoration(
                border:
                Border(bottom: BorderSide(color: borderGrey, width: 2))),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Edit Name',
                  style: GoogleFonts.poppins(
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                IconButton(
                  onPressed: () {

                    Navigator.of(context).pop();
                  },
                  icon: const Icon(
                    Icons.cancel,
                    size: 26,
                    color: Color.fromRGBO(111, 111, 111, 0.3),
                  ),
                ),
              ],
            ),
          ),
          Container(
            width: SizeConfig.screenWidth*0.9,
            margin: const EdgeInsets.only(top: 40),
            child: TextField(
              controller: nameController,
              decoration: InputDecoration(
                labelText: 'Enter Name',
                labelStyle: const TextStyle(fontSize:14,color: primaryOrange,fontFamily: 'Poppins',fontWeight: FontWeight.w600),
                alignLabelWithHint: true,
                contentPadding: const EdgeInsets.symmetric(vertical: 15.0,horizontal: 10),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(6),
                  borderSide:  const BorderSide(width: 1, color: Color(0xFF6F6F6F)),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(4),
                  borderSide:  const BorderSide(width: 1, color: primaryOrange),
                ),
              ),
            ),
          ),
          GestureDetector(
            onTap: (){
              Provider.of<QrProvider>(context, listen: false).getFieldOwner(fieldIdController.text, nameController.text);
              Navigator.of(context).pop();
            },
            child: Container(
              margin: const EdgeInsets.symmetric(vertical: 30),
              width: SizeConfig.screenWidth*0.25,
              height: SizeConfig.screenHeight*0.05,
              decoration: BoxDecoration(
                color: primaryOrange,
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Center(child: Text('SAVE',style: TextStyle(fontSize:14,color: Colors.white,fontFamily: 'Poppins',fontWeight: FontWeight.w500))),
            ),
          ),
        ],
      ),
    );
  }

  bool loading = false;

  Future<void> _saveQrCodeToGallery() async {

    showDialog(
      context: context,
      builder: (context) => LoadingDialog(Message: 'Downloading...',)
    );
    try {
      RenderRepaintBoundary boundary =
      _qrCodeKey.currentContext?.findRenderObject() as RenderRepaintBoundary;
      var image = await boundary.toImage(pixelRatio: 10.0); // Set pixelRatio to 10.0 for better clarity
      ByteData? byteData = await image.toByteData(format: ImageByteFormat.png); // Convert to PNG format
      Uint8List? pngBytes = byteData?.buffer.asUint8List();

      final result = await ImageGallerySaver.saveImage(
        Uint8List.fromList(pngBytes as List<int>),
        name: 'qr_code_${DateTime.now().millisecondsSinceEpoch}.jpg', // Change the extension to .jpg
        isReturnImagePathOfIOS: true, // Add this line if using ImageGallerySaver v0.4.1 or higher on iOS
      );

      if (result['isSuccess']) {
        showToast('QR code saved to gallery',isError: false);
      } else {
        showToast('Failed to save QR code to gallery');
      }
      Navigator.of(context, rootNavigator: true).pop();
    } catch (e) {
      print('Error saving QR code: $e');
    }

  }

  void _copyToClipboard(String text) {
    Clipboard.setData(ClipboardData(text: text));
    showToast("Link is copied",isError: false);
  }
}
