import 'dart:developer';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:pinput/pinput.dart';
import 'package:provider/provider.dart';

import '../providers/event_provider.dart';
import '../utils/constants.dart';
import '../utils/size_config.dart';

class CreateEventPage extends StatefulWidget {
  const CreateEventPage({super.key});

  @override
  State<CreateEventPage> createState() => _CreateEventPageState();
}

class _CreateEventPageState extends State<CreateEventPage> {
  String dropdownvalue = '';
  bool isLoading=false;

  // List of items in our dropdown menu

  final _descriptionController = TextEditingController();
  int _descCharCount = 0;
  final _maxCharCount = 1000;
  // bool isActive = false;
  // DateTime startDate = DateTime.now();
  // DateTime endDate = DateTime.now();
  // DateTime closingDate = DateTime.now();
  final TextEditingController _startDateController = TextEditingController();
  final TextEditingController _endDateController = TextEditingController();
  final TextEditingController _closingDateController = TextEditingController();
  final TextEditingController _startTimeController = TextEditingController();
  final TextEditingController _endTimeController = TextEditingController();

  Future<DateTime> _selectDate(BuildContext context,DateTime firstDate,DateTime initialDate,DateTime endDate) async {
    final DateTime? picked = await showDatePicker(
        context: context,
        initialDate: initialDate,
        firstDate: firstDate,
        lastDate: endDate,
        builder: (context, child) {
          return Theme(
            data: Theme.of(context).copyWith(
              colorScheme: const ColorScheme.light(
                  primary: primaryOrange, // header background color
                  onPrimary: Colors.black, // header text color
                  onSurface: greyText, // body text color
                  background: Colors.white),
              textButtonTheme: TextButtonThemeData(
                style: TextButton.styleFrom(
                  foregroundColor: Colors.red, // button text color
                ),
              ),
            ),
            child: child!,
          );
        });
    return picked!;
  }

  TimeOfDay startTime = const TimeOfDay(hour: 00, minute: 00);
  TimeOfDay endTime = const TimeOfDay(hour: 00, minute: 00);

  Future<TimeOfDay?> _show() async {
    return await showTimePicker(
        context: context,
        initialTime: TimeOfDay.now(),
        builder: (context, child) {
          return Theme(
            data: Theme.of(context).copyWith(
              colorScheme: const ColorScheme.light(
                  primary: primaryOrange, // header background color
                  onPrimary: Colors.black, // header text color
                  onSurface: greyText, // body text color
                  background: Colors.white),
              textButtonTheme: TextButtonThemeData(
                style: TextButton.styleFrom(
                  foregroundColor: Colors.red, // button text color
                ),
              ),
            ),
            child: child!,
          );
        });
    // if (result != null) {
    //   setState(() {
    //     _selectedTime = result.format(context);
    //   });
    // }
  }


  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if(Provider.of<EventProvider>(context, listen: false).fields!.isNotEmpty){
        dropdownvalue=Provider.of<EventProvider>(context, listen: false).fields!.first.name;
        Provider.of<EventProvider>(context, listen: false).changeField(0);
      }else{
        setState(() {
          isLoading=true;
        });
        Provider.of<EventProvider>(context,listen:false).fetchAllFields().then((value){
          setState(() {
            isLoading=false;
          });
          if(Provider.of<EventProvider>(context, listen: false).fields!.isNotEmpty){
            dropdownvalue=Provider.of<EventProvider>(context, listen: false).fields!.first.name;
            Provider.of<EventProvider>(context, listen: false).changeField(0);
          }
        }).onError((error,stack){
          setState(() {
            isLoading=false;
          });
          showToast("Something went wrong",isError: true);
          Navigator.of(context).pop();
        });
      }
    });

  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        Provider.of<EventProvider>(context, listen: false).clearAll();
        return true;
      },
      child: GestureDetector(
        onTap: (){
          FocusScope.of(context).unfocus();
        },
        child: Scaffold(
          backgroundColor: Colors.white,
          appBar: AppBar(
            backgroundColor: Colors.white,
            leading: IconButton(
              icon: const Icon(Icons.arrow_back),
              onPressed: () {
                Provider.of<EventProvider>(context, listen: false).clearAll();
                Navigator.pop(context);
              },
            ),
            title: Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'Create Event',
                style: GoogleFonts.poppins(
                  color: const Color(0xFF1E1E1E),
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ),
          body: Consumer<EventProvider>(
              builder: (context, eventProviderModel, child) {

                if(isLoading){
                  return Center(child: CircularProgressIndicator(color: primaryOrange,),);
                }

            return SingleChildScrollView(
              child: eventProviderModel.fields!.isEmpty
                  ? const Center(
                      child: Text('Please Make a field first'),
                    )
                  : Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 14.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [

                          SizedBox(
                            height: getProportionateScreenHeight(120),
                            child: ListView.builder(
                                shrinkWrap: true,
                                itemCount: eventProviderModel.fields!.length,
                                scrollDirection: Axis.horizontal,
                                itemBuilder: (context, index) {
                                  return GestureDetector(
                                    onTap: () async {
                                      eventProviderModel.changeField(index);
                                    },
                                    child: Container(
                                      width: getProportionateScreenWidth(160),
                                      margin: const EdgeInsets.symmetric(horizontal: 4, vertical: 16),
                                      alignment: Alignment.centerLeft,
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 14, vertical: 16),
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(8),
                                        color: eventProviderModel.fields!.elementAt(index).id==eventProviderModel.fieldId?primaryOrange.withOpacity(0.05):Colors.white,
                                        border: eventProviderModel.fields!.elementAt(index).id==eventProviderModel.fieldId
                                            ? Border.all(
                                            color: primaryOrange,
                                            width: 1)
                                            : Border.all(color: borderGrey,width: 1),
                                      ),
                                      child: Column(
                                        mainAxisAlignment: MainAxisAlignment.center,
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            eventProviderModel.fields![index].name,
                                            style: GoogleFonts.poppins(
                                              color: const Color(0xFF606063),
                                              fontSize: 12,
                                              fontWeight: FontWeight.w600,
                                            ),
                                          ),
                                          Text(
                                            eventProviderModel.fields![index].address,
                                            maxLines: 3,
                                            style: GoogleFonts.poppins(
                                              color: const Color(0xFF606063),
                                              fontSize: 8,
                                              fontWeight: FontWeight.w500,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  );
                                }),
                          ),

                          // Container(
                          //   padding: const EdgeInsets.symmetric(
                          //       vertical: 4, horizontal: 10),
                          //   decoration: BoxDecoration(
                          //     color: colorGrey,
                          //     borderRadius: BorderRadius.circular(8.0),
                          //   ),
                          //   child: DropdownButton(
                          //     hint: const Text(
                          //       'Select Ground',
                          //       style: TextStyle(
                          //         color: Color(0xFF6E6E6E),
                          //         fontSize: 12,
                          //         fontFamily: 'Poppins',
                          //         fontWeight: FontWeight.w600,
                          //       ),
                          //     ),
                          //     alignment: Alignment.center,
                          //     // Initial Value
                          //     value: dropdownvalue,
                          //     dropdownColor: Colors.white,
                          //     isExpanded: true,
                          //     underline: const SizedBox(),
                          //     style: GoogleFonts.poppins(
                          //       color: const Color(0xFF6E6E6E),
                          //       fontSize: 14,
                          //       fontWeight: FontWeight.w600,
                          //     ),
                          //
                          //     // Down Arrow Icon
                          //     icon: const Icon(Icons.keyboard_arrow_down),
                          //     // Array list of items
                          //     items: List.generate(
                          //         eventProviderModel.fields!.length, (index) {
                          //       return DropdownMenuItem(
                          //         value: eventProviderModel.fields![index].name
                          //             .toString(),
                          //         child: Text(
                          //             eventProviderModel.fields![index].name),
                          //         onTap: () {
                          //           eventProviderModel.changeField(index);
                          //         },
                          //       );
                          //     }),
                          //     // After selecting the desired option,it will
                          //     // change button value to selected value
                          //     onChanged: (String? newValue) {
                          //       setState(() {
                          //         dropdownvalue = newValue!;
                          //       });
                          //     },
                          //   ),
                          // ),
                          // SizedBox(height: getProportionateScreenHeight(16)),
                          Center(
                            child: TextField(
                              autofocus: true,
                              style: GoogleFonts.poppins(
                                color: Colors.black,
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                              ),
                              onChanged: (value) {
                                eventProviderModel.eventTitle = value;
                              },
                              cursorColor: secondaryGrey,
                              decoration: InputDecoration(
                                labelText: 'Event Title',
                                labelStyle: const TextStyle(fontSize:14,color: colorGreyDark2,fontFamily: 'Poppins',fontWeight: FontWeight.w600),
                                alignLabelWithHint: true,
                                contentPadding: const EdgeInsets.symmetric(vertical: 15.0,horizontal: 10),
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(4),
                                  borderSide:  const BorderSide(width: 1, color: colorGreyDark),
                                ),
                                focusedBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(4),
                                  borderSide:  const BorderSide(width: 1, color: colorGreyDark),
                                ),
                              ),
                            ),
                          ),
                          SizedBox(height: getProportionateScreenHeight(16)),
                          Stack(
                            children: [
                              TextField(
                                style: GoogleFonts.poppins(
                                  color: Colors.black,
                                  fontSize: 12,
                                  fontWeight: FontWeight.w600,
                                ),
                                onChanged: (value) {
                                  eventProviderModel.description = value;
                                  setState(() {
                                    _descCharCount =
                                        _descriptionController.length;
                                  });
                                },
                                controller: _descriptionController,
                                cursorColor: secondaryGrey,
                                maxLines: 4,
                                minLines: 4,
                                maxLength: 1000,
                                decoration: InputDecoration(
                                  counterText: '',
                                  hintText: 'Add a description about the event',
                                  hintStyle: GoogleFonts.poppins(
                                    color: const Color(0xFF6E6E6E),
                                    fontSize: 12,
                                    fontWeight: FontWeight.w600,
                                  ),
                                  enabledBorder: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(4),
                                    borderSide: const BorderSide(
                                        width: 1, color: secondaryGrey),
                                  ),
                                  focusedBorder: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(4),
                                    borderSide: const BorderSide(
                                        width: 1, color: secondaryGrey),
                                  ),
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(4),
                                    borderSide: const BorderSide(
                                        width: 1, color: secondaryGrey),
                                  ),
                                  contentPadding: const EdgeInsets.all(10),
                                ),
                              ),
                              Positioned(
                                bottom: 10,
                                right: 10,
                                child: Text(
                                  '$_descCharCount/$_maxCharCount',
                                  style: GoogleFonts.poppins(
                                    color: Colors.black,
                                    fontSize: 8,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              )
                            ],
                          ),
                          SizedBox(
                            height: getProportionateScreenHeight(16),
                          ),
                          Center(
                            child: TextField(
                              keyboardType: TextInputType.number,
                              autofocus: true,
                              style: GoogleFonts.poppins(
                                color: Colors.black,
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                              ),
                              onChanged: (value) {
                                eventProviderModel.mobile = value;
                              },
                              cursorColor: secondaryGrey,
                              decoration: InputDecoration(
                                labelText: 'Mobile Number',
                                labelStyle: const TextStyle(fontSize:14,color: colorGreyDark2,fontFamily: 'Poppins',fontWeight: FontWeight.w600),
                                alignLabelWithHint: true,
                                contentPadding: const EdgeInsets.symmetric(vertical: 15.0,horizontal: 10),
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(4),
                                  borderSide:  const BorderSide(width: 1, color: colorGreyDark),
                                ),
                                focusedBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(4),
                                  borderSide:  const BorderSide(width: 1, color: colorGreyDark),
                                ),
                              ),
                            ),
                          ),
                          // SizedBox(height: getProportionateScreenHeight(16)),
                          SizedBox(height: getProportionateScreenHeight(16)),
                          Align(
                              alignment: Alignment.centerLeft,
                              child: Text('Date & Time',
                                  style: TextStyle(
                                      fontSize: 16,
                                      color: Color(0xFF1E1E1E),
                                      fontFamily: 'Poppins',
                                      fontWeight: FontWeight.w600))),
                          SizedBox(
                            height: getProportionateScreenHeight(16),
                          ),
                          GridView.count(
                            shrinkWrap: true,
                            crossAxisCount: 2,
                            crossAxisSpacing: 10,
                            mainAxisSpacing: 8,
                            childAspectRatio: 3,
                            physics: const NeverScrollableScrollPhysics(),
                            padding: const EdgeInsets.all(0),
                            children: [
                              TextField(
                                readOnly: true,
                                style: GoogleFonts.poppins(
                                  color: Colors.black,
                                  fontSize: 12,
                                  fontWeight: FontWeight.w600,
                                ),
                                onTap: () async {
                                  DateTime? pickedDate =
                                      await _selectDate(context,DateTime.now().add(Duration(days: 1)),DateTime.now().add(Duration(days: 1)),DateTime.now().add(Duration(days: 365)));
                                  setState(() {
                                    eventProviderModel.startDate = pickedDate;
                                    _startDateController.text =
                                        DateFormat('dd-MM-yyyy').format(
                                            eventProviderModel.startDate!);
                                  });
                                },
                                controller: _startDateController,
                                cursorColor: secondaryGrey,
                                decoration: InputDecoration(
                                  labelText: 'Start Date',
                                  labelStyle: const TextStyle(fontSize:14,color: colorGreyDark2,fontFamily: 'Poppins',fontWeight: FontWeight.w600),
                                  alignLabelWithHint: true,
                                  contentPadding: const EdgeInsets.symmetric(vertical: 15.0,horizontal: 10),
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(4),
                                    borderSide:  const BorderSide(width: 1, color: colorGreyDark),
                                  ),
                                  focusedBorder: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(4),
                                    borderSide:  const BorderSide(width: 1, color: colorGreyDark),
                                  ),
                                ),
                              ),
                              TextField(
                                readOnly: true,
                                style: GoogleFonts.poppins(
                                  color: Colors.black,
                                  fontSize: 12,
                                  fontWeight: FontWeight.w600,
                                ),
                                controller: _startTimeController,
                                onTap: () async {
                                  final TimeOfDay? pickedTime = await _show();
                                  setState(() {
                                    eventProviderModel.startTime = pickedTime!;
                                    _startTimeController.text = eventProviderModel
                                        .startTime!
                                        .format(context)
                                        .toString();
                                  });
                                },
                                cursorColor: secondaryGrey,
                                decoration: InputDecoration(
                                  labelText: 'Start Time',
                                  labelStyle: const TextStyle(fontSize:14,color: colorGreyDark2,fontFamily: 'Poppins',fontWeight: FontWeight.w600),
                                  alignLabelWithHint: true,
                                  contentPadding: const EdgeInsets.symmetric(vertical: 15.0,horizontal: 10),
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(4),
                                    borderSide:  const BorderSide(width: 1, color: colorGreyDark),
                                  ),
                                  focusedBorder: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(4),
                                    borderSide:  const BorderSide(width: 1, color: colorGreyDark),
                                  ),
                                ),
                              ),
                              TextField(
                                readOnly: true,
                                style: GoogleFonts.poppins(
                                  color: Colors.black,
                                  fontSize: 12,
                                  fontWeight: FontWeight.w600,
                                ),
                                cursorColor: secondaryGrey,
                                onTap: () async {
                                  DateTime? pickedDate =
                                      await _selectDate(context,eventProviderModel.startDate??DateTime.now().add(Duration(days: 1)),eventProviderModel.startDate??DateTime.now().add(Duration(days: 1)),eventProviderModel.startDate!=null?eventProviderModel.startDate!.add(Duration(days: 365)):DateTime.now().add(Duration(days: 365)));
                                  setState(() {
                                    eventProviderModel.endDate = pickedDate;
                                    _endDateController.text =
                                        DateFormat('dd-MM-yyyy')
                                            .format(eventProviderModel.endDate!);
                                  });
                                },
                                controller: _endDateController,
                                decoration: InputDecoration(
                                  labelText: 'End Date',
                                  labelStyle: const TextStyle(fontSize:14,color: colorGreyDark2,fontFamily: 'Poppins',fontWeight: FontWeight.w600),
                                  alignLabelWithHint: true,
                                  contentPadding: const EdgeInsets.symmetric(vertical: 15.0,horizontal: 10),
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(4),
                                    borderSide:  const BorderSide(width: 1, color: colorGreyDark),
                                  ),
                                  focusedBorder: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(4),
                                    borderSide:  const BorderSide(width: 1, color: colorGreyDark),
                                  ),
                                ),
                              ),
                              TextField(
                                controller: _endTimeController,
                                readOnly: true,
                                style: GoogleFonts.poppins(
                                  color: Colors.black,
                                  fontSize: 12,
                                  fontWeight: FontWeight.w600,
                                ),
                                cursorColor: secondaryGrey,
                                onTap: () async {
                                  final TimeOfDay? pickedTime = await _show();
                                  setState(() {
                                    eventProviderModel.endTime = pickedTime!;
                                    _endTimeController.text = eventProviderModel
                                        .endTime!
                                        .format(context)
                                        .toString();
                                  });
                                },
                                decoration: InputDecoration(
                                  labelText: 'End Time',
                                  labelStyle: const TextStyle(fontSize:14,color: colorGreyDark2,fontFamily: 'Poppins',fontWeight: FontWeight.w600),
                                  alignLabelWithHint: true,
                                  contentPadding: const EdgeInsets.symmetric(vertical: 15.0,horizontal: 10),
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(4),
                                    borderSide:  const BorderSide(width: 1, color: colorGreyDark),
                                  ),
                                  focusedBorder: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(4),
                                    borderSide:  const BorderSide(width: 1, color: colorGreyDark),
                                  ),
                                ),
                              ),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  TextField(
                                    readOnly: true,
                                    style: GoogleFonts.poppins(
                                      color: Colors.black,
                                      fontSize: 12,
                                      fontWeight: FontWeight.w600,
                                    ),
                                    controller: _closingDateController,
                                    cursorColor: secondaryGrey,
                                    onTap: () async {
                                      DateTime? pickedDate =
                                          await _selectDate(context,eventProviderModel.startDate??DateTime.now(),eventProviderModel.endDate??DateTime.now().add(Duration(days: 1)),eventProviderModel.endDate??DateTime.now().add(Duration(days: 1)));
                                      setState(() {
                                        eventProviderModel.deadline = pickedDate;
                                        _closingDateController.text =
                                            DateFormat('dd-MM-yyyy').format(
                                                eventProviderModel.deadline!);
                                      });
                                    },
                                    decoration: InputDecoration(
                                      labelText: 'Closing Date',
                                      labelStyle: const TextStyle(fontSize:14,color: colorGreyDark2,fontFamily: 'Poppins',fontWeight: FontWeight.w600),
                                      alignLabelWithHint: true,
                                      contentPadding: const EdgeInsets.symmetric(vertical: 15.0,horizontal: 10),
                                      border: OutlineInputBorder(
                                        borderRadius: BorderRadius.circular(4),
                                        borderSide:  const BorderSide(width: 1, color: colorGreyDark),
                                      ),
                                      focusedBorder: OutlineInputBorder(
                                        borderRadius: BorderRadius.circular(4),
                                        borderSide:  const BorderSide(width: 1, color: colorGreyDark),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                          Text(
                            'Optional',
                            style: GoogleFonts.poppins(
                              color: const Color(0xFF6E6E6E),
                              fontSize: 8,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          SizedBox(height: getProportionateScreenHeight(16)),
                          Align(
                              alignment: Alignment.centerLeft,
                              child: Text('Participation Details',
                                  style: TextStyle(
                                      fontSize: 16,
                                      color: Color(0xFF1E1E1E),
                                      fontFamily: 'Poppins',
                                      fontWeight: FontWeight.w600))),
                          SizedBox(height: getProportionateScreenHeight(16)),
                          GridView.count(
                            shrinkWrap: true,
                            crossAxisCount: 2,
                            crossAxisSpacing: 10,
                            mainAxisSpacing: 8,
                            childAspectRatio: 3,
                            physics: const NeverScrollableScrollPhysics(),
                            padding: const EdgeInsets.all(0),
                            children: [
                              TextField(
                                keyboardType: TextInputType.number,
                                style: GoogleFonts.poppins(
                                  color: Colors.black,
                                  fontSize: 12,
                                  fontWeight: FontWeight.w600,
                                ),
                                cursorColor: secondaryGrey,
                                onChanged: (value) {
                                  eventProviderModel.maxParticipation =
                                      int.parse(value);
                                  setState(() {});
                                },
                                decoration: InputDecoration(
                                  labelText: 'Max Participants',
                                  labelStyle: const TextStyle(fontSize:14,color: colorGreyDark2,fontFamily: 'Poppins',fontWeight: FontWeight.w600),
                                  alignLabelWithHint: true,
                                  contentPadding: const EdgeInsets.symmetric(vertical: 15.0,horizontal: 10),
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(4),
                                    borderSide:  const BorderSide(width: 1, color: colorGreyDark),
                                  ),
                                  focusedBorder: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(4),
                                    borderSide:  const BorderSide(width: 1, color: colorGreyDark),
                                  ),
                                ),
                              ),
                              TextField(
                                keyboardType: TextInputType.number,
                                style: GoogleFonts.poppins(
                                  color: Colors.black,
                                  fontSize: 12,
                                  fontWeight: FontWeight.w600,
                                ),
                                onChanged: (value) {
                                  eventProviderModel.eventFee =
                                      double.parse(value);
                                  setState(() {});
                                },
                                cursorColor: secondaryGrey,
                                decoration: InputDecoration(
                                  labelText: 'Price',
                                  labelStyle: const TextStyle(fontSize:14,color: colorGreyDark2,fontFamily: 'Poppins',fontWeight: FontWeight.w600),
                                  alignLabelWithHint: true,
                                  contentPadding: const EdgeInsets.symmetric(vertical: 15.0,horizontal: 10),
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(4),
                                    borderSide:  const BorderSide(width: 1, color: colorGreyDark),
                                  ),
                                  focusedBorder: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(4),
                                    borderSide:  const BorderSide(width: 1, color: colorGreyDark),
                                  ),
                                ),
                              ),
                              TextField(
                                keyboardType: TextInputType.number,
                                style: GoogleFonts.poppins(
                                  color: Colors.black,
                                  fontSize: 12,
                                  fontWeight: FontWeight.w600,
                                ),
                                onChanged: (value) {
                                  eventProviderModel.min_points =
                                      int.parse(value);
                                  setState(() {});
                                },
                                cursorColor: secondaryGrey,
                                decoration: InputDecoration(
                                  labelText: 'Minimum Points',
                                  labelStyle: const TextStyle(fontSize:14,color: colorGreyDark2,fontFamily: 'Poppins',fontWeight: FontWeight.w600),
                                  alignLabelWithHint: true,
                                  contentPadding: const EdgeInsets.symmetric(vertical: 15.0,horizontal: 10),
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(4),
                                    borderSide:  const BorderSide(width: 1, color: colorGreyDark),
                                  ),
                                  focusedBorder: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(4),
                                    borderSide:  const BorderSide(width: 1, color: colorGreyDark),
                                  ),
                                ),
                              ),
                            ],
                          ),
                          Text(
                            'Optional',
                            style: GoogleFonts.poppins(
                              color: const Color(0xFF6E6E6E),
                              fontSize: 8,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          SizedBox(
                            height: getProportionateScreenHeight(16),
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              SizedBox(
                                height: getProportionateScreenHeight(30),
                                child: FittedBox(
                                  fit: BoxFit.fill,
                                  child: Switch(
                                    activeColor: Colors.white,
                                    activeTrackColor: primaryOrange,
                                    value: eventProviderModel.isActive,
                                    onChanged: (value) {
                                      setState(() {
                                        eventProviderModel.isActive = value;
                                      });
                                    },
                                  ),
                                ),
                              ),
                              const SizedBox(
                                width: 16,
                              ),
                              Text(
                                'Active',
                                style: GoogleFonts.poppins(
                                  color: const Color(0xFF1E1E1E),
                                  fontSize: 16,
                                  fontWeight: FontWeight.w700,
                                ),
                              )
                            ],
                          ),
                          SizedBox(
                            height: getProportionateScreenHeight(16),
                          ),
                          Align(
                              alignment: Alignment.centerLeft,
                              child: Text('Upload Poster Image',
                                  style: TextStyle(
                                      fontSize: 16,
                                      color: Color(0xFF1E1E1E),
                                      fontFamily: 'Poppins',
                                      fontWeight: FontWeight.w600))),
                          Padding(
                            padding: EdgeInsets.symmetric(vertical: 8),
                            child: Row(
                              children: [
                                (eventProviderModel.imgFile != null)
                                    ? Column(
                                  children: [
                                    SizedBox(
                                      height: SizeConfig.screenHeight * 0.16,
                                      child: dataCard(eventProviderModel.imgFile!,
                                          eventProviderModel),
                                    ),
                                  ],
                                ) : const Text("No file found   ",
                                    style: TextStyle(
                                        fontSize: 12.0,
                                        color: Color(0xFf333333),
                                        fontFamily: 'Poppins',
                                        fontWeight: FontWeight.bold)),

                                ElevatedButton(
                                  style: ElevatedButton.styleFrom(
                                    elevation: 0,
                                    backgroundColor: const Color(0xffDDDEEE),
                                    minimumSize: Size(
                                        SizeConfig.screenWidth * 0.2,
                                        SizeConfig.screenHeight * 0.04),
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(4.5),
                                    ),
                                  ),
                                  onPressed: () {
                                    eventProviderModel.openGallery();
                                  },
                                  child: const Text("Choose File",
                                      style: TextStyle(
                                          fontSize: 12.0,
                                          color: Color(0xFf333333),
                                          fontFamily: 'Poppins',
                                          fontWeight: FontWeight.w500)),
                                ),
                              ],
                            ),
                          ),
                          SizedBox(
                            height: getProportionateScreenHeight(16),
                          ),
                          eventProviderModel.isEventLoading
                              ? Center(
                                  child: CircularProgressIndicator(
                                    color: primaryOrange,
                                  ),
                                )
                              : Center(
                                  child: ElevatedButton(
                                      style: ElevatedButton.styleFrom(
                                        backgroundColor: primaryOrange,
                                        shape: RoundedRectangleBorder(
                                          borderRadius: BorderRadius.circular(8),
                                        ),
                                        minimumSize: Size(
                                          getProportionateScreenWidth(160),
                                          getProportionateScreenHeight(40),
                                        ),
                                      ),
                                      onPressed: () {
                                        FocusScope.of(context).unfocus();

                                        eventProviderModel.setIsCreatingEvent();
                                        eventProviderModel.createEvent(context);
                                      },
                                      child: Text(
                                        'SAVE',
                                        textAlign: TextAlign.center,
                                        style: GoogleFonts.poppins(
                                          color: Colors.white,
                                          fontSize: 14,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      )),
                                ),
                          const SizedBox(
                            height: 40,
                          ),
                        ],
                      ),
                    ),
            );
          }),
        ),
      ),
    );
  }


  Widget dataCard(File value, EventProvider provider) {
    return SizedBox(
      height: SizeConfig.screenHeight * 0.13,
      width: SizeConfig.screenHeight * 0.13,
      child: Align(
        alignment: Alignment.centerLeft,
        child: ClipRRect(
          borderRadius: BorderRadius.all(Radius.circular(12)),
          child: Container(
              height: SizeConfig.screenHeight * 0.12,
              width: SizeConfig.screenHeight * 0.12,
            child: Image.file(value,fit: BoxFit.cover,),

          ),
        ),
      ),
    );
  }

  // Widget dataCard(File value, EventProvider provider) {
  //   return SizedBox(
  //     height: SizeConfig.screenHeight * 0.13,
  //     child: Stack(
  //       children: [
  //         Align(
  //           alignment: Alignment.centerLeft,
  //           child: Container(
  //               height: SizeConfig.screenHeight * 0.16,
  //               decoration: BoxDecoration(
  //                   image: DecorationImage(
  //                     image: FileImage(value),
  //                     fit: BoxFit.cover,
  //                   ),
  //                   border: Border.all(color: Colors.grey, width: 1),
  //                   borderRadius: BorderRadius.circular(12),
  //                   color: const Color(0xffC4C4C4))),
  //         ),
  //         Positioned(
  //           top: 0,
  //           right: 0,
  //           child: GestureDetector(
  //             onTap: () {
  //               provider.clearImage();
  //             },
  //             child: Container(
  //               decoration: BoxDecoration(
  //                 shape: BoxShape.circle,
  //                 border: Border.all(color: Colors.white, width: 2),
  //               ),
  //               child: const CircleAvatar(
  //                 radius: 9,
  //                 backgroundColor: primaryOrange,
  //                 child: Icon(
  //                   Icons.close,
  //                   color: Colors.white,
  //                   size: 12,
  //                 ),
  //               ),
  //             ),
  //           ),
  //         ),
  //       ],
  //     ),
  //   );
  // }
}
