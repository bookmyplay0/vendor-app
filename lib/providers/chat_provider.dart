import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/chat_model.dart';
import '../utils/constants.dart';
import 'package:http/http.dart' as http;
import 'package:fluttertoast/fluttertoast.dart';

import '../utils/shared_preferences.dart';

class ChatProvider extends ChangeNotifier {
  List demoChatMessages = [
    ChatMessage(
      text: "Hi Sajol,",
      messageType: ChatMessageType.text,
      isSender: false,
    ),
    ChatMessage(
      text: "Hello, How are you?",
      messageType: ChatMessageType.text,
      isSender: true,
    ),
    ChatMessage(
      text: "What",
      messageType: ChatMessageType.text,
      isSender: false,
    ),
    ChatMessage(
      text: "",
      messageType: ChatMessageType.image,
      isSender: true,
    ),
    ChatMessage(
      text: "Error happend",
      messageType: ChatMessageType.text,
      isSender: true,
    ),
    ChatMessage(
      text: "This looks great man!!",
      messageType: ChatMessageType.text,
      isSender: false,
    ),
    ChatMessage(
      text: "Glad you like it",
      messageType: ChatMessageType.text,
      isSender: true,
    ),
    ChatMessage(
        text: "May 05, 2023",
        messageType: ChatMessageType.text,
        isTicket: true,
        isSender: true),
    ChatMessage(
      text: "Error happend",
      messageType: ChatMessageType.text,
      isSender: true,
    ),
    ChatMessage(
      text: "This looks great man!!",
      messageType: ChatMessageType.text,
      isSender: false,
    ),
    ChatMessage(
      text: "Glad you like it",
      messageType: ChatMessageType.text,
      isSender: true,
    ),
    ChatMessage(
        text: "May 05, 2023",
        messageType: ChatMessageType.text,
        isTicket: true,
        isSender: true),
  ];

  void sendText(String text) {
    demoChatMessages.add(ChatMessage(
        isSender: true, text: text, messageType: ChatMessageType.text));

    notifyListeners();
  }

  //get message provider
  bool isEnd = false;
  List<Datum> dataMessageList = [];
  String vendorId = "";

  final _urlGetMessage = "${baseUrl}get_vendor_chat_messages";
  GetMessageModel? getMessageModel;
  String defaultCode = "";
  String lastID = "";
  Future<void> getSupportMessage(String fromId) async{

    //showToast("loading chats....");

    SharedPreferences prefs = await SharedPreferences.getInstance();
    vendorId=await UserSimplePreference.getVendorId().toString();

    int? staffId= await UserSimplePreference.getSelectedStaffId();

    if(!isEnd){
      try {
        var url = Uri.parse(_urlGetMessage);
        var queryParams = {
          "vendor_id": vendorId.toString(),
          'staff_id': staffId.toString(),
          "from_id": fromId
        };
        var response = await http.post(url, body: queryParams);
            if (response.statusCode == 200) {
              var jsonResponse = jsonDecode(response.body);
              print(jsonResponse);
              getMessageModel = GetMessageModel.fromJson(jsonResponse);
              defaultCode = getMessageModel?.code ?? "";
            } else {
              showToast("Something went wrong !");
            }

        if (defaultCode == "FC_01") {
          showToast(getMessageModel?.message ??"  Validation Error  ");
        }
        else if (defaultCode == "SC_01") {

          if(getMessageModel!.data.length<20)
            {
              isEnd = true;
            }

          if(fromId=="0"){
            dataMessageList = getMessageModel?.data ?? [];
            lastID = (dataMessageList[0].id - 19).toString();
          }

          if(fromId!="0")
          {
            dataMessageList.addAll(getMessageModel?.data ??[]);
          }

        }
      } catch (e) {
        print(e.toString());
      }
    }

    notifyListeners();
  }

  //send message provider
  final _urlSendMessage = "${baseUrl}send_vendor_chat_message";
  SendMessageModel? sendMessageModel;
  String defaultSendCode = "";
  Datum? messageData;
  Future<void> sendSupportMessage(String message) async {

    vendorId=await UserSimplePreference.getVendorId().toString();

    int? staffId= await UserSimplePreference.getSelectedStaffId();

    try {
      var url = Uri.parse(_urlSendMessage);
      var queryParams = {
        "vendor_id": vendorId.toString(),
        'staff_id': staffId.toString(),
        "message": message
      };
      var response = await http.post(url, body: queryParams);
          if (response.statusCode == 200) {
            var jsonResponse = jsonDecode(response.body);
            print(jsonResponse);
            sendMessageModel = SendMessageModel.fromJson(jsonResponse);
            defaultSendCode = sendMessageModel?.code ?? "";
          } else {
            showToast("Something went wrong !");
          }

          print(defaultSendCode);

      if (defaultSendCode == "FC_01") {
        showToast(sendMessageModel?.message ??"  Validation Error  ");
      }
      else if (defaultSendCode == "FC_02") {
        showToast(sendMessageModel?.message ??"  Failed to send  ");
      }
      else if (defaultSendCode == "SC_01") {
        messageData = sendMessageModel?.data;

        if(messageData!=null)
          {
            dataMessageList.insert(0, messageData!);
          }
      }
    } catch (e) {
      print(e.toString());
    }

    notifyListeners();
  }


}
