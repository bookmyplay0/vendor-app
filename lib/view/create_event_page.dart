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
  bool isLoading = false;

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

  Future<DateTime> _selectDate(BuildContext context, DateTime firstDate,
      DateTime initialDate, DateTime endDate) async {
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
      if (Provider.of<EventProvider>(context, listen: false)
          .fields!
          .isNotEmpty) {
        dropdownvalue = Provider.of<EventProvider>(context, listen: false)
            .fields!
            .first
            .name;
        Provider.of<EventProvider>(context, listen: false).changeField(0);
      } else {
        setState(() {
          isLoading = true;
        });
        Provider.of<EventProvider>(context, listen: false)
            .fetchAllFields()
            .then((value) {
          setState(() {
            isLoading = false;
          });
          if (Provider.of<EventProvider>(context, listen: false)
              .fields!
              .isNotEmpty) {
            dropdownvalue = Provider.of<EventProvider>(context, listen: false)
                .fields!
                .first
                .name;
            Provider.of<EventProvider>(context, listen: false).changeField(0);
          }
        }).onError((error, stack) {
          setState(() {
            isLoading = false;
          });
          showToast("Something went wrong", isError: true);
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
        onTap: () {
          FocusScope.of(context).unfocus();
        },
        child: Scaffold(
          backgroundColor: Colors.white,
          appBar: AppBar(
            backgroundColor: Colors.white,
            elevation: 0,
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
                style: textStyle(
                  color: const Color(0xFF1E1E1E),
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ),
          body: Consumer<EventProvider>(
              builder: (context, eventProviderModel, child) {
            if (isLoading) {
              return Center(
                child: CircularProgressIndicator(
                  color: primaryOrange,
                ),
              );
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
                            height: getProportionateScreenHeight(110),
                            child: ListView.separated(
                              padding: EdgeInsets.only(left: 8),
                              separatorBuilder: (_, __) => SizedBox(width: 12),
                              shrinkWrap: true,
                              itemCount: eventProviderModel.fields!.length,
                              scrollDirection: Axis.horizontal,
                              itemBuilder: (context, index) {
                                final field = eventProviderModel.fields![index];
                                final isSelected =
                                    field.id == eventProviderModel.fieldId;
                                return GestureDetector(
                                  onTap: () async {
                                    eventProviderModel.changeField(index);
                                  },
                                  child: AnimatedScale(
                                    scale: isSelected ? 1.04 : 1.0,
                                    duration: Duration(milliseconds: 180),
                                    child: AnimatedContainer(
                                      duration: Duration(milliseconds: 200),
                                      width: getProportionateScreenWidth(180),
                                      padding: const EdgeInsets.symmetric(
                                          vertical: 4, horizontal: 12),
                                      decoration: BoxDecoration(
                                        gradient: isSelected
                                            ? LinearGradient(
                                                colors: [
                                                  primaryOrange,
                                                  primaryOrange
                                                      .withOpacity(0.7),
                                                ],
                                                begin: Alignment.topLeft,
                                                end: Alignment.bottomRight,
                                              )
                                            : null,
                                        color: isSelected ? null : Colors.white,
                                        borderRadius: BorderRadius.circular(18),
                                        boxShadow: [
                                          if (isSelected)
                                            BoxShadow(
                                              color: primaryOrange
                                                  .withOpacity(0.18),
                                              blurRadius: 18,
                                              offset: Offset(0, 8),
                                            ),
                                          BoxShadow(
                                            color:
                                                Colors.black.withOpacity(0.04),
                                            blurRadius: 8,
                                            offset: Offset(0, 2),
                                          ),
                                        ],
                                      ),
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        children: [
                                          Text(
                                            field.name,
                                            style: textStyle(
                                              fontSize: 15,
                                              fontWeight: FontWeight.w700,
                                              color: isSelected
                                                  ? Colors.white
                                                  : Colors.black87,
                                            ),
                                            maxLines: 1,
                                            overflow: TextOverflow.ellipsis,
                                          ),
                                          SizedBox(height: 4),
                                          Row(
                                            children: [
                                              Icon(Icons.location_on,
                                                  color: isSelected
                                                      ? Colors.white70
                                                      : borderGrey,
                                                  size: 16),
                                              SizedBox(width: 4),
                                              Expanded(
                                                child: Text(
                                                  field.address,
                                                  style: textStyle(
                                                    fontSize: 11,
                                                    color: isSelected
                                                        ? Colors.white70
                                                        : borderGrey,
                                                    fontWeight: FontWeight.w500,
                                                  ),
                                                  maxLines: 2,
                                                  overflow:
                                                      TextOverflow.ellipsis,
                                                ),
                                              ),
                                            ],
                                          ),
                                          SizedBox(height: 4),
                                          Row(
                                            children: [
                                              Image.asset(
                                                'assets/icons/rupee-symbol.png',
                                                width: 16,
                                                height: 16,
                                                color: isSelected
                                                    ? Colors.white
                                                    : primaryOrange,
                                              ),
                                              SizedBox(width: 4),
                                              Text(
                                                'Rs.${field.hourlyRate}/hr',
                                                style: textStyle(
                                                  color: isSelected
                                                      ? Colors.white
                                                      : primaryOrange,
                                                  fontSize: 12,
                                                  fontWeight: FontWeight.w700,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                );
                              },
                            ),
                          ),
                          SizedBox(height: 18),
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Container(
                                width: 5,
                                color: primaryOrange,
                                height: 22,
                              ),
                              SizedBox(width: 8),
                              Text('Event Details',
                                  style: textStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.black)),
                            ],
                          ),
                          SizedBox(height: 12),
                          TextField(
                            style: textStyle(
                                color: Colors.black,
                                fontSize: 15,
                                fontWeight: FontWeight.w600),
                            onChanged: (value) {
                              eventProviderModel.eventTitle = value;
                            },
                            cursorColor: secondaryGrey,
                            decoration: InputDecoration(
                              labelText: 'Event Title',
                              labelStyle: textStyle(
                                  fontSize: 14,
                                  color: colorGreyDark2,
                                  fontWeight: FontWeight.w700),
                              floatingLabelStyle: textStyle(
                                  fontWeight: FontWeight.w700,
                                  color: primaryOrange),
                              filled: true,
                              fillColor: Color(0xFFF7F7F9),
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12),
                                borderSide: BorderSide.none,
                              ),
                              contentPadding: EdgeInsets.symmetric(
                                  vertical: 18, horizontal: 16),
                            ),
                          ),
                          SizedBox(height: 16),
                          Stack(
                            children: [
                              TextField(
                                style: textStyle(
                                    color: Colors.black,
                                    fontSize: 14,
                                    fontWeight: FontWeight.w500),
                                onChanged: (value) {
                                  eventProviderModel.description = value;
                                  setState(() {
                                    _descCharCount = value.length;
                                  });
                                },
                                controller: _descriptionController,
                                cursorColor: secondaryGrey,
                                maxLines: 4,
                                minLines: 4,
                                maxLength: 1000,
                                decoration: InputDecoration(
                                  counterText: '',
                                  labelText: 'Description',
                                  labelStyle: textStyle(
                                      fontSize: 14,
                                      color: colorGreyDark2,
                                      fontWeight: FontWeight.w700),
                                  floatingLabelStyle: textStyle(
                                      fontWeight: FontWeight.w700,
                                      color: primaryOrange),
                                  filled: true,
                                  fillColor: Color(0xFFF7F7F9),
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(12),
                                    borderSide: BorderSide.none,
                                  ),
                                  contentPadding: EdgeInsets.symmetric(
                                      vertical: 18, horizontal: 16),
                                ),
                              ),
                              Positioned(
                                bottom: 10,
                                right: 18,
                                child: Text(
                                  '$_descCharCount/$_maxCharCount',
                                  style: textStyle(
                                      color: Colors.black54,
                                      fontSize: 11,
                                      fontWeight: FontWeight.w500),
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: 16),
                          TextField(
                            keyboardType: TextInputType.number,
                            style: textStyle(
                                color: Colors.black,
                                fontSize: 15,
                                fontWeight: FontWeight.w600),
                            onChanged: (value) {
                              eventProviderModel.mobile = value;
                            },
                            cursorColor: secondaryGrey,
                            decoration: InputDecoration(
                              labelText: 'Mobile Number',
                              labelStyle: textStyle(
                                  fontSize: 14,
                                  color: colorGreyDark2,
                                  fontWeight: FontWeight.w700),
                              floatingLabelStyle: textStyle(
                                  fontWeight: FontWeight.w700,
                                  color: primaryOrange),
                              filled: true,
                              fillColor: Color(0xFFF7F7F9),
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12),
                                borderSide: BorderSide.none,
                              ),
                              contentPadding: EdgeInsets.symmetric(
                                  vertical: 18, horizontal: 16),
                            ),
                          ),
                          SizedBox(height: 24),
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Container(
                                width: 5,
                                color: primaryOrange,
                                height: 22,
                              ),
                              SizedBox(width: 8),
                              Text('Date & Time',
                                  style: textStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.black)),
                            ],
                          ),
                          SizedBox(height: 12),
                          GridView.count(
                            shrinkWrap: true,
                            crossAxisCount: 2,
                            crossAxisSpacing: 12,
                            mainAxisSpacing: 12,
                            childAspectRatio: 2.8,
                            physics: const NeverScrollableScrollPhysics(),
                            padding: const EdgeInsets.all(0),
                            children: [
                              TextField(
                                readOnly: true,
                                style: textStyle(
                                    color: Colors.black,
                                    fontSize: 14,
                                    fontWeight: FontWeight.w600),
                                onTap: () async {
                                  DateTime? pickedDate = await _selectDate(
                                      context,
                                      DateTime.now().add(Duration(days: 1)),
                                      DateTime.now().add(Duration(days: 1)),
                                      DateTime.now().add(Duration(days: 365)));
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
                                  labelStyle: textStyle(
                                      fontSize: 14,
                                      color: colorGreyDark2,
                                      fontWeight: FontWeight.w700),
                                  floatingLabelStyle: textStyle(
                                      fontWeight: FontWeight.w700,
                                      color: primaryOrange),
                                  filled: true,
                                  fillColor: Color(0xFFF7F7F9),
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(12),
                                    borderSide: BorderSide.none,
                                  ),
                                  suffixIcon: Icon(Icons.calendar_today,
                                      color: primaryOrange, size: 20),
                                  contentPadding: EdgeInsets.symmetric(
                                      vertical: 18, horizontal: 16),
                                ),
                              ),
                              TextField(
                                readOnly: true,
                                style: textStyle(
                                    color: Colors.black,
                                    fontSize: 14,
                                    fontWeight: FontWeight.w600),
                                controller: _startTimeController,
                                onTap: () async {
                                  final TimeOfDay? pickedTime = await _show();
                                  setState(() {
                                    eventProviderModel.startTime = pickedTime!;
                                    _startTimeController.text =
                                        eventProviderModel.startTime!
                                            .format(context)
                                            .toString();
                                  });
                                },
                                cursorColor: secondaryGrey,
                                decoration: InputDecoration(
                                  labelText: 'Start Time',
                                  labelStyle: textStyle(
                                      fontSize: 14,
                                      color: colorGreyDark2,
                                      fontWeight: FontWeight.w700),
                                  floatingLabelStyle: textStyle(
                                      fontWeight: FontWeight.w700,
                                      color: primaryOrange),
                                  filled: true,
                                  fillColor: Color(0xFFF7F7F9),
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(12),
                                    borderSide: BorderSide.none,
                                  ),
                                  suffixIcon: Icon(Icons.access_time,
                                      color: primaryOrange, size: 20),
                                  contentPadding: EdgeInsets.symmetric(
                                      vertical: 18, horizontal: 16),
                                ),
                              ),
                              TextField(
                                readOnly: true,
                                style: textStyle(
                                    color: Colors.black,
                                    fontSize: 14,
                                    fontWeight: FontWeight.w600),
                                cursorColor: secondaryGrey,
                                onTap: () async {
                                  DateTime? pickedDate = await _selectDate(
                                      context,
                                      eventProviderModel.startDate ??
                                          DateTime.now().add(Duration(days: 1)),
                                      eventProviderModel.startDate ??
                                          DateTime.now().add(Duration(days: 1)),
                                      eventProviderModel.startDate != null
                                          ? eventProviderModel.startDate!
                                              .add(Duration(days: 365))
                                          : DateTime.now()
                                              .add(Duration(days: 365)));
                                  setState(() {
                                    eventProviderModel.endDate = pickedDate;
                                    _endDateController.text =
                                        DateFormat('dd-MM-yyyy').format(
                                            eventProviderModel.endDate!);
                                  });
                                },
                                controller: _endDateController,
                                decoration: InputDecoration(
                                  labelText: 'End Date',
                                  labelStyle: textStyle(
                                      fontSize: 14,
                                      color: colorGreyDark2,
                                      fontWeight: FontWeight.w700),
                                  floatingLabelStyle: textStyle(
                                      fontWeight: FontWeight.w700,
                                      color: primaryOrange),
                                  filled: true,
                                  fillColor: Color(0xFFF7F7F9),
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(12),
                                    borderSide: BorderSide.none,
                                  ),
                                  suffixIcon: Icon(Icons.calendar_today,
                                      color: primaryOrange, size: 20),
                                  contentPadding: EdgeInsets.symmetric(
                                      vertical: 18, horizontal: 16),
                                ),
                              ),
                              TextField(
                                controller: _endTimeController,
                                readOnly: true,
                                style: textStyle(
                                    color: Colors.black,
                                    fontSize: 14,
                                    fontWeight: FontWeight.w600),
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
                                  labelStyle: textStyle(
                                      fontSize: 14,
                                      color: colorGreyDark2,
                                      fontWeight: FontWeight.w700),
                                  floatingLabelStyle: textStyle(
                                      fontWeight: FontWeight.w700,
                                      color: primaryOrange),
                                  filled: true,
                                  fillColor: Color(0xFFF7F7F9),
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(12),
                                    borderSide: BorderSide.none,
                                  ),
                                  suffixIcon: Icon(Icons.access_time,
                                      color: primaryOrange, size: 20),
                                  contentPadding: EdgeInsets.symmetric(
                                      vertical: 18, horizontal: 16),
                                ),
                              ),
                              TextField(
                                readOnly: true,
                                style: textStyle(
                                    color: Colors.black,
                                    fontSize: 14,
                                    fontWeight: FontWeight.w600),
                                controller: _closingDateController,
                                cursorColor: secondaryGrey,
                                onTap: () async {
                                  DateTime? pickedDate = await _selectDate(
                                      context,
                                      DateTime.now().add(Duration(days: 1)),
                                      eventProviderModel.startDate ??
                                          DateTime.now(),
                                      eventProviderModel.startDate ??
                                          DateTime.now());
                                  setState(() {
                                    eventProviderModel.deadline = pickedDate;
                                    _closingDateController.text =
                                        DateFormat('dd-MM-yyyy').format(
                                            eventProviderModel.deadline!);
                                  });
                                },
                                decoration: InputDecoration(
                                  labelText: 'Closing Date',
                                  labelStyle: textStyle(
                                      fontSize: 14,
                                      color: colorGreyDark2,
                                      fontWeight: FontWeight.w700),
                                  floatingLabelStyle: textStyle(
                                      fontWeight: FontWeight.w700,
                                      color: primaryOrange),
                                  filled: true,
                                  fillColor: Color(0xFFF7F7F9),
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(12),
                                    borderSide: BorderSide.none,
                                  ),
                                  suffixIcon: Icon(Icons.calendar_today,
                                      color: primaryOrange, size: 20),
                                  contentPadding: EdgeInsets.symmetric(
                                      vertical: 18, horizontal: 16),
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: 24),
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Container(
                                width: 5,
                                color: primaryOrange,
                                height: 22,
                              ),
                              SizedBox(width: 8),
                              Text('Participation Details',
                                  style: textStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.black)),
                            ],
                          ),
                          SizedBox(height: 12),
                          GridView.count(
                            shrinkWrap: true,
                            crossAxisCount: 2,
                            crossAxisSpacing: 12,
                            mainAxisSpacing: 12,
                            childAspectRatio: 2.8,
                            physics: const NeverScrollableScrollPhysics(),
                            padding: const EdgeInsets.all(0),
                            children: [
                              TextField(
                                keyboardType: TextInputType.number,
                                style: textStyle(
                                    color: Colors.black,
                                    fontSize: 14,
                                    fontWeight: FontWeight.w600),
                                cursorColor: secondaryGrey,
                                onChanged: (value) {
                                  eventProviderModel.maxParticipation =
                                      int.tryParse(value) ?? 0;
                                  setState(() {});
                                },
                                decoration: InputDecoration(
                                  labelText: 'Max Participants',
                                  labelStyle: textStyle(
                                      fontSize: 14,
                                      color: colorGreyDark2,
                                      fontWeight: FontWeight.w700),
                                  floatingLabelStyle: textStyle(
                                      fontWeight: FontWeight.w700,
                                      color: primaryOrange),
                                  filled: true,
                                  fillColor: Color(0xFFF7F7F9),
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(12),
                                    borderSide: BorderSide.none,
                                  ),
                                  contentPadding: EdgeInsets.symmetric(
                                      vertical: 18, horizontal: 16),
                                ),
                              ),
                              TextField(
                                keyboardType: TextInputType.number,
                                style: textStyle(
                                    color: Colors.black,
                                    fontSize: 14,
                                    fontWeight: FontWeight.w600),
                                onChanged: (value) {
                                  eventProviderModel.eventFee =
                                      double.tryParse(value) ?? 0.0;
                                  setState(() {});
                                },
                                cursorColor: secondaryGrey,
                                decoration: InputDecoration(
                                  labelText: 'Price',
                                  labelStyle: textStyle(
                                      fontSize: 14,
                                      color: colorGreyDark2,
                                      fontWeight: FontWeight.w700),
                                  floatingLabelStyle: textStyle(
                                      fontWeight: FontWeight.w700,
                                      color: primaryOrange),
                                  filled: true,
                                  fillColor: Color(0xFFF7F7F9),
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(12),
                                    borderSide: BorderSide.none,
                                  ),
                                  contentPadding: EdgeInsets.symmetric(
                                      vertical: 18, horizontal: 16),
                                ),
                              ),
                              TextField(
                                keyboardType: TextInputType.number,
                                style: textStyle(
                                    color: Colors.black,
                                    fontSize: 14,
                                    fontWeight: FontWeight.w600),
                                onChanged: (value) {
                                  eventProviderModel.min_points =
                                      int.tryParse(value) ?? 0;
                                  setState(() {});
                                },
                                cursorColor: secondaryGrey,
                                decoration: InputDecoration(
                                  labelText: 'Minimum Points',
                                  labelStyle: textStyle(
                                      fontSize: 14,
                                      color: colorGreyDark2,
                                      fontWeight: FontWeight.w700),
                                  floatingLabelStyle: textStyle(
                                      fontWeight: FontWeight.w700,
                                      color: primaryOrange),
                                  filled: true,
                                  fillColor: Color(0xFFF7F7F9),
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(12),
                                    borderSide: BorderSide.none,
                                  ),
                                  contentPadding: EdgeInsets.symmetric(
                                      vertical: 18, horizontal: 16),
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: 24),
                          Row(
                            children: [
                              Switch(
                                activeColor: Colors.white,
                                activeTrackColor: primaryOrange,
                                value: eventProviderModel.isActive,
                                onChanged: (value) {
                                  setState(() {
                                    eventProviderModel.isActive = value;
                                  });
                                },
                              ),
                              SizedBox(width: 10),
                              Text('Active',
                                  style: textStyle(
                                      color: Color(0xFF1E1E1E),
                                      fontSize: 15,
                                      fontWeight: FontWeight.w700)),
                            ],
                          ),
                          SizedBox(height: 24),
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Container(
                                width: 5,
                                color: primaryOrange,
                                height: 22,
                              ),
                              SizedBox(width: 8),
                              Text('Upload Poster Image',
                                  style: textStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.black)),
                            ],
                          ),
                          SizedBox(height: 12),
                          Row(
                            children: [
                              (eventProviderModel.imgFile != null)
                                  ? ClipRRect(
                                      borderRadius: BorderRadius.circular(12),
                                      child: Image.file(
                                        eventProviderModel.imgFile!,
                                        height: 80,
                                        width: 80,
                                        fit: BoxFit.cover,
                                      ),
                                    )
                                  : Container(
                                      height: 80,
                                      width: 80,
                                      decoration: BoxDecoration(
                                        color: Color(0xFFF7F7F9),
                                        borderRadius: BorderRadius.circular(12),
                                        border: Border.all(
                                            color: borderGrey.withOpacity(0.2)),
                                      ),
                                      child: Icon(Icons.image,
                                          color: borderGrey, size: 32),
                                    ),
                              SizedBox(width: 16),
                              ElevatedButton(
                                style: ElevatedButton.styleFrom(
                                  elevation: 0,
                                  backgroundColor: const Color(0xffDDDEEE),
                                  minimumSize: Size(120, 40),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                ),
                                onPressed: () {
                                  eventProviderModel.openGallery();
                                },
                                child: Text("Choose File",
                                    style: textStyle(
                                        fontSize: 13,
                                        color: Color(0xFf333333),
                                        fontWeight: FontWeight.w600)),
                              ),
                            ],
                          ),
                          SizedBox(height: 32),
                          Center(
                            child: eventProviderModel.isEventLoading
                                ? CircularProgressIndicator(
                                    color: primaryOrange)
                                : SizedBox(
                                    width: double.infinity,
                                    child: ElevatedButton(
                                      style: ElevatedButton.styleFrom(
                                        backgroundColor: primaryOrange,
                                        shape: RoundedRectangleBorder(
                                          borderRadius:
                                              BorderRadius.circular(12),
                                        ),
                                        padding:
                                            EdgeInsets.symmetric(vertical: 18),
                                      ),
                                      onPressed: () {
                                        FocusScope.of(context).unfocus();
                                        eventProviderModel.setIsCreatingEvent();
                                        eventProviderModel.createEvent(context);
                                      },
                                      child: Text(
                                        'SAVE',
                                        textAlign: TextAlign.center,
                                        style: textStyle(
                                          color: Colors.white,
                                          fontSize: 15,
                                          fontWeight: FontWeight.w700,
                                          letterSpacing: 1.1,
                                        ),
                                      ),
                                    ),
                                  ),
                          ),
                          const SizedBox(height: 40),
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
            child: Image.file(
              value,
              fit: BoxFit.cover,
            ),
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
