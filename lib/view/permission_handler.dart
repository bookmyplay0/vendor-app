

import 'dart:io';
import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:permission_handler/permission_handler.dart';

import '../utils/constants.dart';

enum PermissionType { location, camera, gallery }

class CommonPermissionScreen extends StatefulWidget {
  final PermissionType permission;
  final VoidCallback onPermissionGranted;

  const CommonPermissionScreen({
    Key? key,
    required this.permission,
    required this.onPermissionGranted,
  }) : super(key: key);

  @override
  State<CommonPermissionScreen> createState() =>
      _CommonPermissionScreenState();
}

class _CommonPermissionScreenState extends State<CommonPermissionScreen>
    with WidgetsBindingObserver {
  bool _isRequesting = false;
  String _message = '';
  bool _cameFromSettings = false;


  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _message = _getPermissionDescription(widget.permission);
    _checkAndRequestPermission(false);
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed && !_isRequesting && mounted) {
      if(_cameFromSettings){
        _cameFromSettings=false;
        Future.delayed(Duration(microseconds: 300),(){
          _checkAndRequestPermission(false);
        });
      }
    }
  }

  String _getPermissionDescription(PermissionType type) {
    switch (type) {
      case PermissionType.location:
        return "We need your location to help you add and manage new fields at your Futsal Arena.";
      case PermissionType.camera:
        return "We need access to your camera to allow you to take photos for fields, events, or your profile.";
      case PermissionType.gallery:
        return "We need access to your photo library to let you select photos for fields, events, or your profile.";
      default:
        return "Permission is required to proceed.";
    }
  }

  Future<void> _checkAndRequestPermission(bool openSetting) async {
    print("step1");
    setState(() => _isRequesting = true);
    bool granted = false;

    print(widget.permission);

    switch (widget.permission) {
      case PermissionType.location:
        granted = await _handleLocationPermission(openSetting);
        break;
      case PermissionType.camera:
        granted = await _handleCameraPermission(openSetting);
        break;
      case PermissionType.gallery:
        granted = await _handleGalleryPermission(openSetting);
        break;
    }


    print("Is location granted "+granted.toString());
    if (granted) {
      widget.onPermissionGranted();
    } else {
      setState(() => _isRequesting = false);
    }
  }

  Future<bool> _handleLocationPermission(bool openSetting) async {
    bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      setState(() {
        _message = "Location services are disabled. Please enable GPS.";
      });
      if(openSetting){
        _cameFromSettings = true;
        await Geolocator.openLocationSettings();
      }
      return false;
    }

    LocationPermission permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
    }

    if (permission == LocationPermission.deniedForever) {
      setState(() {
        _message =
        "Location permission is permanently denied. Enable it in app settings.";
      });
      if(openSetting){
        _cameFromSettings = true;
        await Geolocator.openAppSettings();
      }
      return false;
    }

    return permission == LocationPermission.whileInUse ||
        permission == LocationPermission.always;
  }

  Future<bool> _handleCameraPermission(bool openSetting) async {
    PermissionStatus status = await Permission.camera.request();

    if (status.isGranted) return true;

    if (status.isPermanentlyDenied) {
      setState(() {
        _message = "Camera permission is permanently denied. Please enable it in app settings.";
      });
      if(openSetting){
        _cameFromSettings = true;
        await openAppSettings();
      }
    }

    return false;
  }

  Future<bool> _handleGalleryPermission(bool openSetting) async {
    try{
      final permission = Platform.isIOS ? Permission.photos : Permission.storage;

      final status = await permission.status;

      if (status.isGranted) return true;

      if (status.isDenied) {
        final result = await permission.request();
        if (result.isGranted) return true;
        if (result.isPermanentlyDenied) {
          setState(() {
            _message = "Gallery permission is permanently denied. Please enable it in app settings.";
          });
          if(openSetting){
            _cameFromSettings = true;
            await openAppSettings();
          }
        }
        return false;
      }

      if (status.isPermanentlyDenied) {
        setState(() {
          _message = "Gallery permission is permanently denied. Please enable it in app settings.";
        });
        if(openSetting){
          _cameFromSettings = true;
          await openAppSettings();
        }
        return false;
      }

      return false;
    }catch(e){
      print(e);
      return false;
    }
  }


  void _closeScreen() {
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    IconData icon;
    switch (widget.permission) {
      case PermissionType.location:
        icon = Icons.location_on;
        break;
      case PermissionType.camera:
        icon = Icons.camera_alt;
        break;
      case PermissionType.gallery:
        icon = Icons.photo_library;
        break;
    }

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: const Text('Permission Required'),
        automaticallyImplyLeading: false,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 80, color:primaryOrange),
            const SizedBox(height: 20),
            Text(
              _message,
              style: const TextStyle(fontSize: 18),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 40),
            ElevatedButton.icon(
              onPressed: _isRequesting ? null : (){
                _checkAndRequestPermission(true);
              },
              icon: const Icon(Icons.security,color: Colors.white,),
              label: Text(_isRequesting ? "Requesting..." : "Grant Permission",style: TextStyle(color: Colors.white),),
              style: ElevatedButton.styleFrom(
                minimumSize: const Size(double.infinity, 50),
                backgroundColor: primaryOrange
              ),
            ),
            const SizedBox(height: 20),
            OutlinedButton.icon(
              onPressed: _closeScreen,
              icon: const Icon(Icons.close,color: Colors.black,),
              label: const Text("Back",style: TextStyle(color: Colors.black),),
              style: OutlinedButton.styleFrom(
                minimumSize: const Size(double.infinity, 50),
              ),
            ),
          ],
        ),
      ),
    );
  }
}


class PermissionHelper {
  static Future<bool> checkLocationPermission({
    required BuildContext context,
    required VoidCallback onPermissionGranted,
  }) async {
    bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      await Geolocator.openLocationSettings();
      return false;
    }

    LocationPermission permission = await Geolocator.checkPermission();

    if (permission == LocationPermission.whileInUse ||
        permission == LocationPermission.always) {
      return true;
    }

    if (permission == LocationPermission.denied) {
      LocationPermission requested = await Geolocator.requestPermission();
      if (requested == LocationPermission.whileInUse ||
          requested == LocationPermission.always) {
        return true;
      } else if (requested == LocationPermission.deniedForever) {
        _navigateToPermissionScreen(context, PermissionType.location, onPermissionGranted);
      }
      return false;
    }

    if (permission == LocationPermission.deniedForever) {
      _navigateToPermissionScreen(context, PermissionType.location, onPermissionGranted);
    }

    return false;
  }

  static Future<bool> checkCameraPermission({
    required BuildContext context,
    required VoidCallback onPermissionGranted,
  }) async {
    PermissionStatus status = await Permission.camera.status;

    if (status.isGranted) return true;

    if (status.isDenied) {
      PermissionStatus result = await Permission.camera.request();
      if (result.isGranted) return true;
      if (result.isPermanentlyDenied) {
        _navigateToPermissionScreen(context, PermissionType.camera, onPermissionGranted);
      }
      return false;
    }

    if (status.isPermanentlyDenied) {
      _navigateToPermissionScreen(context, PermissionType.camera, onPermissionGranted);
    }

    return false;
  }

  static Future<bool> checkGalleryPermission({
    required BuildContext context,
    required VoidCallback onPermissionGranted,
  }) async {
    Permission permission = Platform.isIOS ? Permission.photos : Permission.storage;
    PermissionStatus status = await permission.status;

    if (status.isGranted) return true;

    if (status.isDenied) {
      PermissionStatus result = await permission.request();
      if (result.isGranted) return true;
      if (result.isPermanentlyDenied) {
        _navigateToPermissionScreen(context, PermissionType.gallery, onPermissionGranted);
      }
      return false;
    }

    if (status.isPermanentlyDenied) {
      _navigateToPermissionScreen(context, PermissionType.gallery, onPermissionGranted);
    }

    return false;
  }


  static Future<bool> checkCameraAndGalleryPermissions({
    required BuildContext context,
    required VoidCallback onPermissionGranted,
  }) async {
    // Determine platform-specific gallery permission
    final galleryPermission = Platform.isIOS ? Permission.photos : Permission.storage;

    // Request both camera and gallery permissions together
    Map<Permission, PermissionStatus> statuses = await [
      Permission.camera,
      galleryPermission,
    ].request();

    // Extract statuses
    final cameraStatus = statuses[Permission.camera];
    final galleryStatus = statuses[galleryPermission];

    // If both granted, return true
    if (cameraStatus?.isGranted == true && galleryStatus?.isGranted == true) {
      return true;
    }

    // Handle permanently denied cases
    if (cameraStatus?.isPermanentlyDenied == true) {
      _navigateToPermissionScreen(
        context,
        PermissionType.camera,
        onPermissionGranted,
      );
      return false;
    }

    if (galleryStatus?.isPermanentlyDenied == true) {
      _navigateToPermissionScreen(
        context,
        PermissionType.gallery,
        onPermissionGranted,
      );
      return false;
    }

    // If either is denied (not permanently), return false
    return false;
  }

  static void _navigateToPermissionScreen(
      BuildContext context,
      PermissionType type,
      VoidCallback onGranted,
      ) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => CommonPermissionScreen(
          permission: type,
          onPermissionGranted: onGranted,
        ),
      ),
    );
  }
}