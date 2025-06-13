import 'dart:io';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:pinput/pinput.dart';
import 'package:provider/provider.dart';

import '../providers/event_provider.dart';
import '../utils/constants.dart';
import '../utils/shared_preferences.dart';
import '../utils/size_config.dart';

class EditEventPage extends StatefulWidget {
  const EditEventPage({super.key});

  @override
  State<EditEventPage> createState() => _EditEventPageState();
}

class _EditEventPageState extends State<EditEventPage> {
  String dropdownvalue = '';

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
  }

  @override
  void initState() {
    // TODO: implement initState
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      final provider = Provider.of<EventProvider>(context, listen: false);
      _startDateController.setText(
          DateFormat('dd-MM-yyyy').format(provider.currentEvent!.startData));
      _endDateController.setText(
          DateFormat('dd-MM-yyyy').format(provider.currentEvent!.endDate));

      provider.fieldId=provider.currentEvent!.fieldId;

      _startTimeController
          .setText(provider.currentEvent!.startTime.format(context).toString());
      _endTimeController
          .setText(provider.currentEvent!.endTime.format(context).toString());
      _closingDateController.setText(
          DateFormat('dd-MM-yyyy').format(provider.currentEvent!.deadline!));
      _descriptionController.setText(provider.currentEvent!.description);
      _descCharCount = _descriptionController.length;
      setState(() {

      });
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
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
                Navigator.pop(context);
              },
            ),
            title: Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'Edit Event',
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
            return SingleChildScrollView(
              child: Padding(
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
                    Center(
                      child: TextFormField(
                        initialValue:
                            eventProviderModel.currentEvent?.eventTitle ?? "",
                        onChanged: (value) {
                          eventProviderModel.currentEvent?.eventTitle = value;
                        },
                        style: GoogleFonts.poppins(
                          color: Colors.black,
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                        ),
                        cursorColor: secondaryGrey,
                        decoration: InputDecoration(
                          hintText: 'Event Title',
                          hintStyle: GoogleFonts.poppins(
                            color: const Color(0xFF6E6E6E),
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                          ),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(4),
                            borderSide:  const BorderSide(width: 1, color: colorGreyDark),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(4),
                            borderSide:  const BorderSide(width: 1, color: colorGreyDark),
                          ),
                          contentPadding: const EdgeInsets.all(10),
                        ),
                      ),
                    ),
                    SizedBox(
                      height: getProportionateScreenHeight(16),
                    ),
                    Stack(
                      children: [
                        TextFormField(
                          style: GoogleFonts.poppins(
                            color: Colors.black,
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                          ),
                          onChanged: (value) {
                            eventProviderModel.currentEvent!.description = value;
                            setState(() {
                              _descCharCount = _descriptionController.length;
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
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(4),
                              borderSide:  const BorderSide(width: 1, color: colorGreyDark),
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(4),
                              borderSide:  const BorderSide(width: 1, color: colorGreyDark),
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
                      child: TextFormField(
                        style: GoogleFonts.poppins(
                          color: Colors.black,
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                        ),
                        initialValue:
                            eventProviderModel.currentEvent?.mobile ?? "",
                        onChanged: (value) {
                          eventProviderModel.currentEvent?.mobile = value;
                        },
                        cursorColor: secondaryGrey,
                        decoration: InputDecoration(
                          hintText: 'Mobile Number',
                          hintStyle: GoogleFonts.poppins(
                            color: const Color(0xFF6E6E6E),
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                          ),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(4),
                            borderSide:  const BorderSide(width: 1, color: colorGreyDark),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(4),
                            borderSide:  const BorderSide(width: 1, color: colorGreyDark),
                          ),
                          contentPadding: const EdgeInsets.all(10),
                        ),
                      ),
                    ),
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
                      height: getProportionateScreenHeight(16),),
                    GridView.count(
                      shrinkWrap: true,
                      crossAxisCount: 2,
                      crossAxisSpacing: 10,
                      mainAxisSpacing: 8,
                      childAspectRatio: 3,
                      physics: const NeverScrollableScrollPhysics(),
                      padding: const EdgeInsets.all(0),
                      children: [
                        TextFormField(
                          readOnly: true,
                          style: GoogleFonts.poppins(
                            color: Colors.black,
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                          ),
                          onTap: () async {
                            DateTime? pickedDate =
                            await _selectDate(context,DateTime.now().add(Duration(days: 1)),DateTime.now().add(Duration(days: 1)),DateTime.now().add(Duration(days: 365)));
                            setState(() async {
                              eventProviderModel.currentEvent!.startData =
                                  pickedDate;
                              _startDateController.text = DateFormat('dd-MM-yyyy')
                                  .format(eventProviderModel.startDate!);
                            });
                          },
                          controller: _startDateController,
                          cursorColor: secondaryGrey,
                          decoration: InputDecoration(
                            suffixIcon: const Icon(
                              Icons.calendar_today,
                              color: secondaryGrey,
                            ),
                            hintText: 'Start Date',
                            hintStyle: GoogleFonts.poppins(
                              color: const Color(0xFF6E6E6E),
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                            ),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(4),
                              borderSide:  const BorderSide(width: 1, color: colorGreyDark),
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(4),
                              borderSide:  const BorderSide(width: 1, color: colorGreyDark),
                            ),
                            contentPadding: const EdgeInsets.all(10),
                          ),
                        ),

                        TextFormField(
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
                              eventProviderModel.currentEvent!.startTime =
                              pickedTime!;
                              _startTimeController.text = eventProviderModel
                                  .startTime!
                                  .format(context)
                                  .toString();
                            });
                          },
                          cursorColor: secondaryGrey,
                          decoration: InputDecoration(
                            suffixIcon: const Icon(
                              Icons.watch_later_outlined,
                              color: secondaryGrey,
                            ),
                            hintText: 'Start Time',
                            hintStyle: GoogleFonts.poppins(
                              color: const Color(0xFF6E6E6E),
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                            ),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(4),
                              borderSide:  const BorderSide(width: 1, color: colorGreyDark),
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(4),
                              borderSide:  const BorderSide(width: 1, color: colorGreyDark),
                            ),
                            contentPadding: const EdgeInsets.all(10),
                          ),
                        ),
                        TextFormField(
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
                            setState(() async {
                              eventProviderModel.currentEvent!.endDate =
                                  pickedDate;
                              _endDateController.text = DateFormat('dd-MM-yyyy')
                                  .format(eventProviderModel.endDate!);
                            });
                          },
                          controller: _endDateController,
                          decoration: InputDecoration(
                            suffixIcon: const Icon(
                              Icons.calendar_today,
                              color: secondaryGrey,
                            ),
                            hintText: 'End Date',
                            hintStyle: GoogleFonts.poppins(
                              color: const Color(0xFF6E6E6E),
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                            ),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(4),
                              borderSide:  const BorderSide(width: 1, color: colorGreyDark),
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(4),
                              borderSide:  const BorderSide(width: 1, color: colorGreyDark),
                            ),
                            contentPadding: const EdgeInsets.all(10),
                          ),
                        ),
                        TextFormField(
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
                              eventProviderModel.currentEvent!.endTime =
                                  pickedTime!;
                              _endTimeController.text = eventProviderModel
                                  .endTime!
                                  .format(context)
                                  .toString();
                            });
                          },
                          decoration: InputDecoration(
                            suffixIcon: const Icon(
                              Icons.watch_later_outlined,
                              color: secondaryGrey,
                            ),
                            hintText: 'End Time',
                            hintStyle: GoogleFonts.poppins(
                              color: const Color(0xFF6E6E6E),
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                            ),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(4),
                              borderSide:  const BorderSide(width: 1, color: colorGreyDark),
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(4),
                              borderSide:  const BorderSide(width: 1, color: colorGreyDark),
                            ),
                            contentPadding: const EdgeInsets.all(10),
                          ),
                        ),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            TextFormField(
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
                                setState(() async {
                                  eventProviderModel.deadline = pickedDate;
                                  _closingDateController.text =
                                      DateFormat('dd-MM-yyyy')
                                          .format(eventProviderModel.deadline!);
                                });
                              },
                              decoration: InputDecoration(
                                hintText: 'Closing Date',
                                hintStyle: GoogleFonts.poppins(
                                  color: const Color(0xFF6E6E6E),
                                  fontSize: 12,
                                  fontWeight: FontWeight.w600,
                                ),
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(4),
                                  borderSide:  const BorderSide(width: 1, color: colorGreyDark),
                                ),
                                focusedBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(4),
                                  borderSide:  const BorderSide(width: 1, color: colorGreyDark),
                                ),
                                contentPadding: const EdgeInsets.all(10),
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
                    SizedBox(
                      height: getProportionateScreenHeight(16),
                    ),
                    Align(
                        alignment: Alignment.centerLeft,
                        child: Text('Participation Details',
                            style: TextStyle(
                                fontSize: 16,
                                color: Color(0xFF1E1E1E),
                                fontFamily: 'Poppins',
                                fontWeight: FontWeight.w600))),
                    SizedBox(
                      height: getProportionateScreenHeight(16),),
                    GridView.count(
                      shrinkWrap: true,
                      crossAxisCount: 2,
                      crossAxisSpacing: 10,
                      mainAxisSpacing: 8,
                      childAspectRatio: 3,
                      physics: const NeverScrollableScrollPhysics(),
                      padding: const EdgeInsets.all(0),
                      children: [
                        TextFormField(
                          style: GoogleFonts.poppins(
                            color: Colors.black,
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                          ),
                          initialValue: eventProviderModel
                              .currentEvent!.maxParticipation
                              .toString(),
                          cursorColor: secondaryGrey,
                          onChanged: (value) {
                            eventProviderModel.currentEvent!.maxParticipation =
                                int.parse(value);
                            setState(() {});
                          },
                          decoration: InputDecoration(
                            hintText: 'Max Participants',
                            hintStyle: GoogleFonts.poppins(
                              color: const Color(0xFF6E6E6E),
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                            ),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(4),
                              borderSide:  const BorderSide(width: 1, color: colorGreyDark),
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(4),
                              borderSide:  const BorderSide(width: 1, color: colorGreyDark),
                            ),
                            contentPadding: const EdgeInsets.all(10),
                          ),
                        ),
                        TextFormField(
                          style: GoogleFonts.poppins(
                            color: Colors.black,
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                          ),
                          initialValue: eventProviderModel.currentEvent!.eventFee
                              .toString(),
                          onChanged: (value) {
                            eventProviderModel.currentEvent!.eventFee =
                                double.parse(value);
                            setState(() {});
                          },
                          cursorColor: secondaryGrey,
                          decoration: InputDecoration(
                            hintText: 'Price',
                            enabled: UserSimplePreference.checkStaffPermission("UPDATE_EVENT_RATES"),
                            hintStyle: GoogleFonts.poppins(
                              color: const Color(0xFF6E6E6E),
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                            ),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(4),
                              borderSide:  const BorderSide(width: 1, color: colorGreyDark),
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(4),
                              borderSide:  const BorderSide(width: 1, color: colorGreyDark),
                            ),
                            contentPadding: const EdgeInsets.all(10),
                          ),
                        ),
                        TextFormField(
                          style: GoogleFonts.poppins(
                            color: Colors.black,
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                          ),
                          initialValue: eventProviderModel.currentEvent!.min_points
                              .toString(),
                          onChanged: (value) {
                            if(value.isNotEmpty){
                              eventProviderModel.currentEvent!.min_points =
                                  int.parse(value);
                              setState(() {});
                            }
                          },
                          cursorColor: secondaryGrey,
                          decoration: InputDecoration(
                            hintText: 'Minimum Points',
                            hintStyle: GoogleFonts.poppins(
                              color: const Color(0xFF6E6E6E),
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                            ),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(4),
                              borderSide:  const BorderSide(width: 1, color: colorGreyDark),
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(4),
                              borderSide:  const BorderSide(width: 1, color: colorGreyDark),
                            ),
                            contentPadding: const EdgeInsets.all(10),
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
                    SizedBox(height: getProportionateScreenHeight(16)),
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
                              value: eventProviderModel.currentEvent!.isActive,
                              onChanged: (value) {
                                setState(() {
                                  eventProviderModel.currentEvent!.isActive =
                                      value;
                                });
                              },
                            ),
                          ),
                        ),
                        const SizedBox(
                          width: 16,
                        ),
                        GestureDetector(
                          onTap: () {
                            eventProviderModel.isEventLoading = false;
                            setState(() {});
                          },
                          child: Text(
                            'Active',
                            style: GoogleFonts.poppins(
                              color: const Color(0xFF1E1E1E),
                              fontSize: 16,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        )
                      ],
                    ),
                    SizedBox(height: getProportionateScreenHeight(16)),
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
                          (eventProviderModel.imgFile != null || eventProviderModel.currentEvent!.imageUrl.isNotEmpty)
                              ? Column(
                            children: [
                              SizedBox(
                                height: SizeConfig.screenHeight * 0.16,
                                child: dataCard(eventProviderModel.imgFile,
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
                        ? const Center(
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

                                  if(eventProviderModel.currentEvent!.eventTitle.isEmpty){
                                    showToast("Enter event title",isError:true);
                                    return;
                                  }

                                  if(eventProviderModel.currentEvent!.description.isEmpty){
                                    showToast("Enter event description",isError: true);
                                    return;
                                  }

                                  eventProviderModel.updateEvent(context);
                                },
                                child: Text(
                                  'UPDATE',
                                  textAlign: TextAlign.center,
                                  style: GoogleFonts.poppins(
                                    color: Colors.white,
                                    fontSize: 14,
                                    fontWeight: FontWeight.w600,
                                  ),
                                )),
                          ),

                    SizedBox(height: getProportionateScreenHeight(40)),

                  ],
                ),
              ),
            );
          }),
        ),
      ),
    );
  }

  Widget dataCard(File? value, EventProvider provider) {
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
            child: value!=null?Image.file(File(value.path),fit: BoxFit.cover,):CachedNetworkImage(imageUrl: provider.currentEvent!.imageUrl,fit: BoxFit.cover,),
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
