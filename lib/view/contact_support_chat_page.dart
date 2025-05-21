import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:image_picker/image_picker.dart';
import 'package:provider/provider.dart';
import '../utils/constants.dart';
import '../utils/size_config.dart';
import '../providers/chat_provider.dart';
import '../widgets/message_card.dart';

class ContactSupportChatPage extends StatefulWidget {
  const ContactSupportChatPage({super.key});

  @override
  _ContactSupportChatPageState createState() => _ContactSupportChatPageState();
}

class _ContactSupportChatPageState extends State<ContactSupportChatPage> {
  final TextEditingController _textEditingController = TextEditingController();
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {

    final provider = Provider.of<ChatProvider>(context, listen: false);
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      provider.getSupportMessage("0");

      if (_scrollController.hasClients) {
        _scrollController.animateTo(
          _scrollController.position.maxScrollExtent,
          duration: Duration(milliseconds: 0),
          curve: Curves.easeOut,
        );
      }

    });



    _scrollController.addListener(() {
      if (_scrollController.position.atEdge && _scrollController.position.pixels != 0) {
        WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
          provider.getSupportMessage(provider.lastID); // Fetch older messages
        });
      }
    });

    super.initState();
  }


  @override
  Widget build(BuildContext context) {
    SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
        statusBarColor: Color(0xffF7F7F7),
        statusBarIconBrightness: Brightness.dark));

    return Scaffold(
      resizeToAvoidBottomInset: true,
      backgroundColor: bgColor,
      appBar: AppBar(
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
        title: Align(
          alignment: Alignment.centerLeft,
          child: Text(
            'Contact Support',
            style: GoogleFonts.poppins(
              color: const Color(0xFF1E1E1E),
              fontSize: 16,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
        backgroundColor: bgColor,
        iconTheme: const IconThemeData(color: Colors.black),
      ),
      body:
          Consumer<ChatProvider>(builder: (context, chatProviderModel, child) {
            return Padding(
              padding: const EdgeInsets.all(10),
              child: Column(
                children: [
                  Expanded(
                    child: ListView.builder(
                        reverse: true,
                        controller: _scrollController,
                        itemCount: chatProviderModel.dataMessageList.length,
                          itemBuilder: (context, index) {
                            return Message(vendorId: chatProviderModel.vendorId,
                                message: chatProviderModel.dataMessageList[index]);
                          }
                    ),
                  ),
                  SizedBox(height: SizeConfig.screenHeight*0.02),

                  Row(
                    children: [
                      Flexible(
                        flex: 6,
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 10.0, vertical: 0),
                          decoration: const BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.all(Radius.circular(100))),
                          child: Row(
                            children: [
                              Expanded(
                                child: TextField(
                                  controller: _textEditingController,
                                  decoration: const InputDecoration(
                                    hintText: 'Send Message',
                                    border: InputBorder.none,
                                    enabledBorder: InputBorder.none,
                                    focusedBorder: InputBorder.none,
                                  ),
                                ),
                              ),
                              // IconButton(
                              //   icon: const Icon(Icons.attach_file),
                              //   onPressed: () {
                              //     showOptionsDialog(context);
                              //   },
                              // ),
                            ],
                          ),
                        ),
                      ),
                      Flexible(
                        flex: 1,
                        child: IconButton(
                            onPressed: () {
                                chatProviderModel.sendSupportMessage(_textEditingController.text.trim());
                                _textEditingController.clear();
                                chatProviderModel.getSupportMessage("0");
                                if (_scrollController.hasClients) {
                                  _scrollController.animateTo(
                                    _scrollController.position.maxScrollExtent,
                                    duration: Duration(milliseconds: 0),
                                    curve: Curves.easeOut,
                                  );
                                }
                            },
                            icon: const Icon(
                              Icons.send_sharp,
                              color: Color(0xFFF15025),
                            )),
                      )
                    ],
                  ),
                  SizedBox(
                    height: SizeConfig.screenHeight * 0.01,
                  ),
                ],
              ),
        );
      }),
    );
  }

// ...

  File? imgFile;
  final imgPicker = ImagePicker();

  Future<void> showOptionsDialog(BuildContext context) {
    return showDialog(
        context: context,
        builder: (BuildContext context) {
          return AlertDialog(
            content: SingleChildScrollView(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  TextButton.icon(
                    label: Text(
                      "Camera",
                      style: GoogleFonts.poppins(
                          fontSize: 18, color: Colors.black),
                    ),
                    icon: const Icon(
                      Icons.camera_alt,
                      color: primaryBlue,
                    ),
                    onPressed: () {
                      openCamera();
                      Navigator.pop(context);
                    },
                  ),
                  const Padding(padding: EdgeInsets.all(10)),
                  TextButton.icon(
                    label: Text(
                      "Gallery",
                      style: GoogleFonts.poppins(
                          fontSize: 18, color: Colors.black),
                    ),
                    icon: const Icon(
                      Icons.image,
                      color: primaryBlue,
                    ),
                    onPressed: () {
                      openGallery();
                      Navigator.pop(context);
                    },
                  ),
                ],
              ),
            ),
          );
        });
  }

  void openCamera() async {
    var imgCamera = await imgPicker.pickImage(source: ImageSource.camera);
    setState(() {
      imgFile = File(imgCamera!.path);
    });
  }

  void openGallery() async {
    var imgGallery = await imgPicker.pickImage(source: ImageSource.gallery);
    setState(() {
      imgFile = File(imgGallery!.path);
    });
  }
}
