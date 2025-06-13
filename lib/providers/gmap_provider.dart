import 'dart:convert';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:geocoding/geocoding.dart';
import 'package:http/http.dart' as http;

class ProviderMaps with ChangeNotifier {
  late LatLng _gpsactual;
  LatLng? _initialposition = null;
  bool activegps = true;
  TextEditingController locationController = TextEditingController();
  TextEditingController addressController = TextEditingController();
  GoogleMapController? _mapController;
  LatLng get gpsPosition => _gpsactual;
  LatLng? get initialPos => _initialposition;
  final Set<Marker> _markers = {};
  Set<Marker> get markers => _markers;
  GoogleMapController? get mapController => _mapController;
  Position? position;
  final googleApiKey = Platform.isAndroid?"AIzaSyAMEI8HeIRYFcwkK79hQMCn3D5jCo9EJNQ":"AIzaSyAlhtBafAhTZnfbyzjNiQtmazBUx8lJ43o";
  String finalAddres = "";
  List<dynamic> placesList = [];


  void setInitialPosition(double lat,double lng){
    _initialposition=LatLng(lat, lng);
  }

  void clearLocation(){
    _initialposition=null;
    locationController.clear();
    addressController.clear();
  }

  void placesAutoComplete(String query) async {
    print("Search query "+query);
    var response = await http.get(Uri.https(
      "maps.googleapis.com",
      "/maps/api/place/autocomplete/json",
      {
        "input": query,
        "key": googleApiKey,
        "types": "geocode", // Ensures city-level results
        "components": "country:in", // Restricts results to India
      },
    ));

    print("Search response");
    print(response.body);
    placesList = jsonDecode(response.body)["predictions"];
    notifyListeners();
    // _scrollController.animateTo(placesList.length * 50 + 100,
    //     duration: const Duration(milliseconds: 500), curve: Curves.linear);
  }

  void getMoveCamera() async {
    // List<Placemark> placemarks = await placemarkFromCoordinates(
    //     _initialposition!.latitude, _initialposition!.longitude);
    // Placemark place=placemarks.first;
    // String address = "${place.street}, ${place.locality}, ${place.subAdministrativeArea}, "
    //     "${place.administrativeArea}, ${place.postalCode}, ${place.country}";
    //
    String? address=await getAddressFromLatLng(_initialposition!.latitude, _initialposition!.longitude);

    locationController.text = address??"";
    finalAddres =address??"";
    notifyListeners();
  }

  Future<void> getUserLocation() async {
    if (!(await Geolocator.isLocationServiceEnabled())) {
      activegps = false;
    } else {
      activegps = true;
      LocationPermission permission;
      permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
        if (permission == LocationPermission.denied) {
          return Future.error('Location permissions are denied');
        }
      }

      if (permission == LocationPermission.deniedForever) {
        // Permissions are denied forever, handle appropriately.
        return Future.error(
            'Location permissions are permanently denied, we cannot request permissions.');
      }

      position = await Geolocator.getCurrentPosition(
          desiredAccuracy: LocationAccuracy.high);
      //
      // List<Placemark> placemark = await placemarkFromCoordinates(
      //     position!.latitude, position!.longitude);
      _initialposition = LatLng(position!.latitude, position!.longitude);
      //
      // Placemark place=placemark.first;
      // String address = "${place.street}, ${place.locality}, ${place.subAdministrativeArea}, "
      //     "${place.administrativeArea}, ${place.postalCode}, ${place.country}";

      String? address=await getAddressFromLatLng(position!.latitude, position!.longitude);

      locationController.text = address??"";
      // _addMarker(_initialposition, placemark[0].name!);
      if(_mapController!=null){
        _mapController!.moveCamera(CameraUpdate.newLatLng(_initialposition!));
      }
      // print("initial position is : ${placemark[0].name}");
      notifyListeners();
    }
  }

  void onCreated(GoogleMapController controller) {
    _mapController = controller;
    notifyListeners();
  }

  void _addMarker(LatLng location, String address) {
    _markers.add(Marker(
        markerId: MarkerId(location.toString()),
        position: location,
        infoWindow: InfoWindow(title: address, snippet: "go here"),
        icon: BitmapDescriptor.defaultMarker));
    notifyListeners();
  }

  void onCameraMove(CameraPosition position) async {
    print(position.target);
    _initialposition = position.target;
    notifyListeners();
  }

  Future<void> getCoordinates(String city) async {
    print("Cordinate fetch called");
    print(city);

    try {
      List<Location> locations = await locationFromAddress(city ?? "");
      if (locations.isNotEmpty) {
        print(locations.first);
        // latitude = locations[0].latitude;
        // longitude = locations[0].longitude;
        _initialposition =
            LatLng(locations[0].latitude, locations[0].longitude);
        if(_mapController!=null){
          _mapController!.moveCamera(CameraUpdate.newLatLng(_initialposition!));
        }
        notifyListeners();
        print(_initialposition.toString());
      } else {
        print("No location found");
      }
    } catch (e) {
      print(e);
    }
  }


  Future<String?> getAddressFromLatLng(double lat, double lng) async {
    final String url =
        'https://maps.googleapis.com/maps/api/geocode/json?latlng=$lat,$lng&key=$googleApiKey';

    print(url);

    try {
      final response = await http.get(Uri.parse(url));

      if (response.statusCode == 200) {
        final data = json.decode(response.body);

        if (data['status'] == 'OK') {
          return data['results'][0]['formatted_address'];
        } else {
          print('Geocoding API Error: ${data['status']}');
          return null;
        }
      } else {
        print('Failed to fetch address. Status code: ${response.statusCode}');
        return null;
      }
    } catch (e) {
      print('Error occurred: $e');
      return null;
    }
  }

}
