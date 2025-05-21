



import 'package:contacts_service/contacts_service.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:futsal_arena_vendor/providers/booking_provider.dart';
import 'package:futsal_arena_vendor/utils/constants.dart';
import 'package:futsal_arena_vendor/view/staff/models/contact_model.dart';
import 'package:futsal_arena_vendor/view/staff/widgets/custom_search.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:permission_handler/permission_handler.dart';

import '../../utils/size_config.dart';

class ContactPickerScreen extends StatefulWidget {
  @override
  _ContactPickerScreenState createState() => _ContactPickerScreenState();
}

class _ContactPickerScreenState extends State<ContactPickerScreen> {
  List<ContactModel>contacts=[];
  List<ContactModel> filteredContacts = [];
  List<String>phones=[];
  FocusNode _focusNode=FocusNode();

  bool isLoading=false;
  TextEditingController _controller=TextEditingController();

  @override
  void initState() {
    super.initState();
    _requestPermission();
    _controller.addListener(_onSearchChanged);

    Future.delayed(Duration(milliseconds: 100), () {
      FocusScope.of(context).requestFocus(_focusNode);
    });
  }


  @override
  void dispose() {
    _controller.removeListener(_onSearchChanged);
    _controller.dispose();
    super.dispose();
  }


  Future<void> _requestPermission() async {
    PermissionStatus permissionStatus = await Permission.contacts.status;
    if (permissionStatus.isGranted) {
      print("Permission already granted");
      _pickContact();
    } else if (permissionStatus.isDenied) {
      // If denied, request permission
      print("Permission denied, requesting...");
      permissionStatus = await Permission.contacts.request();
      if (permissionStatus.isGranted) {
        print("Permission granted after request");
        _pickContact();
      } else {
        showToast("Contacts permission denied");
        print("Permission denied");
      }
    } else if (permissionStatus.isPermanentlyDenied) {
      // Handle permanently denied permission
      print("Permission permanently denied");
      showToast("Contacts permission permanently denied. Please enable it in settings.");
    }
  }

  // Function to clean and validate phone numbers
  String _cleanPhoneNumber(String phoneNumber) {
    // Remove all non-digit characters
    String cleanedNumber = phoneNumber.replaceAll(RegExp(r'[^0-9]'), '');

    // Remove country code (for India country code +91 or 91)
    if (cleanedNumber.startsWith('91') && cleanedNumber.length > 10) {
      cleanedNumber = cleanedNumber.substring(2);  // Remove the country code (91)
    }

    // Ensure the number has exactly 10 digits
    if (cleanedNumber.length == 10) {
      return cleanedNumber;
    } else {
      return '';  // Invalid number (not 10 digits)
    }
  }

  // Open contact picker and select contact
  Future<void> _pickContact() async {
    try {
      setState(() {
        isLoading=true;
      });
      // Open the contact picker
      final Iterable<Contact> cts = await ContactsService.getContacts();
      final List<ContactModel> loadedContacts=[];

      cts.forEach((c){
        if(c.phones!=null){
          c.phones!.forEach((phone){
            String cleanPhone=_cleanPhoneNumber(phone.value??'');
            if(cleanPhone.isNotEmpty && !phones.contains(cleanPhone)){
              loadedContacts.add(ContactModel(cleanPhone, c.displayName));
              phones.add(cleanPhone);
            }
          });
        }
      });

      setState(() {
        contacts=loadedContacts;
        filteredContacts=loadedContacts;
        isLoading=false;
      });
    } catch (e) {
      setState(() {
        isLoading=false;
      });
      showToast("Failed to fetch contacts");
      print("Error: $e");
    }
  }


  void _onSearchChanged() {
    String query = _controller.text.toLowerCase();
    setState(() {
      filteredContacts = contacts.where((contact) {
        return (contact.name??"").toLowerCase().contains(query) ||
            contact.contact!.contains(query);
      }).toList();
    });
  }




  // Function to show the custom dialog
  Future<String?> _showContactNameDialog(BuildContext context) async{
    TextEditingController _controller = TextEditingController(); // TextController for input

    return showDialog<String>(
      context: context,
      builder: (context) {
        return AlertDialog(
          backgroundColor: Colors.white, // Set the background color of the dialog
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16.0), // Adjust the radius here
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min, // Make sure the dialog takes minimum space
            children: [
              Text('Enter contact name',style: TextStyle(fontSize: 16,fontWeight: FontWeight.w700),),
              SizedBox(height: 40),
              TextField(
                controller: _controller, // Assign the TextEditingController
                decoration:  InputDecoration(
                  labelText: 'Contact name',
                  labelStyle: const TextStyle(
                      fontSize: 14,
                      color: Color(0xFF6F6F6F),
                      fontFamily: 'Poppins',
                      fontWeight: FontWeight.w600),
                  alignLabelWithHint: true,
                  contentPadding: const EdgeInsets.symmetric(
                      vertical: 15.0, horizontal: 10),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(6),
                    borderSide: const BorderSide(
                        width: 1, color: Color(0xFF6F6F6F)),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(4),
                    borderSide:
                    const BorderSide(width: 1, color: primaryOrange),
                  ),
                ),
              ),
            ],
          ),
          actions: [
            // Cancel button
            TextButton(
              onPressed: () {
                Navigator.of(context).pop(""); // Close the dialog
              },
              child: Text('Cancel',style: TextStyle(color: Colors.black),),
            ),
            // Submit button
            ElevatedButton(
              onPressed: () {
                // Get the contact name from the text field
                String contactName = _controller.text;
                print('Contact Name: $contactName'); // You can process the name here
                Navigator.of(context).pop(contactName); // Close the dialog
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: primaryOrange
              ),
              child: Text('Submit',style: TextStyle(color: Colors.white),),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        leadingWidth: SizeConfig.screenWidth*0.07,
        leading: IconButton(
          onPressed: (){
            Navigator.pop(context);
          },
          icon: Icon(Icons.arrow_back_rounded,color: Color(0xFF232329)),
        ),
        title: Text(
            'Select contact',
            style: TextStyle(fontSize:18,color: Color(0xFF232329),fontFamily: 'Poppins',fontWeight: FontWeight.w700)
        ),
      ),
      body: SafeArea(
        child: Column(
          children: [
            Padding(
                padding: EdgeInsets.symmetric(horizontal: 12,vertical: 12),
                child: CustomSearch(hint: "Search by name or phone number",controller: _controller,focusNode: _focusNode,)),
            Expanded(child: isLoading?Center(child: CircularProgressIndicator(color: primaryOrange,),):contacts.isNotEmpty?ListView.builder(
                itemCount: filteredContacts.length,
                shrinkWrap: true,
                itemBuilder: (context,index){
                  ContactModel contact=filteredContacts.elementAt(index);

                  return InkWell(
                    onTap: () async{
                      if(contact.name==null || contact.name!.isEmpty){
                        String? name= await _showContactNameDialog(context);
                        if(name!=null && name.isNotEmpty){
                          contact.name=name;
                          Navigator.of(context).pop(contact);
                        }
                      }else{
                        Navigator.of(context).pop(contact);
                      }
                    },
                    child: Container(
                      margin: const EdgeInsets.symmetric(horizontal: 10,vertical: 6),
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                          color: const Color(0xFFF7F7F7),
                          borderRadius: BorderRadius.circular(8),
                          boxShadow: [
                            BoxShadow(
                                color: Colors.black.withOpacity(0.05),
                                offset: const Offset(0, 3),
                                blurRadius: 1)
                          ]),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            children: [
                              Container(
                                width: 60,
                                height: 60,
                                color: primaryOrange,
                                child: ClipRRect(
                                    borderRadius: BorderRadius.circular(100),
                                    child: Center(
                                      child: Text("${contact.name!=null && contact.name!.length>=2?contact.name!.substring(0,2).toUpperCase():""}",style: TextStyle(color: Colors.white,fontSize: 16,fontWeight: FontWeight.w800),),
                                    )
                                ),
                              ),
                              SizedBox(
                                width: getProportionateScreenWidth(11),
                              ),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    contact.name??"",
                                    style: GoogleFonts.poppins(
                                        fontSize: 12,
                                        color: const Color(0xFF1E1E1E),
                                        fontWeight: FontWeight.w600),
                                  ),
                                  const SizedBox(
                                    height: 3,
                                  ),
                                  Text(
                                    "${contact.contact}",
                                    style: GoogleFonts.poppins(
                                        fontSize: 10,
                                        color: const Color(0xFF606063),
                                        fontWeight: FontWeight.w600),
                                  )
                                ],
                              )
                            ],
                          ),
                        ],
                      ),
                    ),
                  );
                }):Center(child: Text("No contacts found",style: TextStyle(color: Colors.black,fontSize: 16,fontWeight: FontWeight.w600),),))
          ],
        ),
      ),
    );
  }
}