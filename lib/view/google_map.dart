import 'package:flutter/material.dart';
import 'package:futsal_arena_vendor/providers/add_field_provider.dart';
import 'package:futsal_arena_vendor/utils/size_config.dart';
import 'package:futsal_arena_vendor/widgets/location_card.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import '../providers/gmap_provider.dart';
import 'package:provider/provider.dart';

import '../utils/constants.dart';

class Gmap extends StatefulWidget {
  bool isEditing=false;

  Gmap(this.isEditing);

  @override
  _GmapState createState() => _GmapState();
}

class _GmapState extends State<Gmap> {
  bool isListOpen = false;
  FocusNode _focusNode=FocusNode();

  @override
  void initState() {
    super.initState();
    final provmaps = Provider.of<ProviderMaps>(context,listen: false);

    if(!widget.isEditing){
      provmaps.getUserLocation().then((v){
        if(mounted){
          _focusNode.requestFocus();
        }
      });
    }

  }
  @override
  Widget build(BuildContext context) {
    final provmaps = Provider.of<ProviderMaps>(context,listen: true);
    final FieldProvider = Provider.of<AddFieldProvider>(context);

    return provmaps.activegps == false
        ? Scaffold(
            backgroundColor: Colors.white,
            body: Container(
            height: MediaQuery.of(context).size.height,
            width: MediaQuery.of(context).size.width,
            padding: const EdgeInsets.symmetric(horizontal: 50),
            child: Center(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.center,
                children: <Widget>[
                  SizedBox(
                    height: 250,
                    width: 250,
                    child: Image.asset('assets/images/nogps.png'),
                  ),
                  const SizedBox(
                    height: 20,
                  ),
                  const Text(
                    'You must activate GPS to get your location',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                        color: Colors.black, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(
                    height: 40,
                  ),
                  ElevatedButton(
                    onPressed: () {
                      provmaps.getUserLocation();
                    },
                    child: const Text('try again'),
                  )
                ],
              ),
            ),
          ))
        : Scaffold(
            backgroundColor: Colors.white,
            resizeToAvoidBottomInset: false,
            body: SafeArea(
              child: Stack(
                alignment: Alignment.center,
                children: <Widget>[
                  Positioned(
                    top: 0,
                    child: provmaps.initialPos!=null?SizedBox(
                      height: MediaQuery.of(context).size.height,
                      width: MediaQuery.of(context).size.width,
                      child: GoogleMap(
                        zoomControlsEnabled: false,
                        mapType: MapType.normal,
                        markers: provmaps.markers,
                        myLocationEnabled: true,
                        onCameraMove: provmaps.onCameraMove,
                        initialCameraPosition: CameraPosition(
                            target: provmaps.initialPos!, zoom: 18.0),
                        onMapCreated: provmaps.onCreated,
                        onCameraIdle: () async {
                          print("On move camera");
                          provmaps.getMoveCamera();
                        },
                      ),
                    ):SizedBox(),
                  ),
                  Align(
                    alignment: Alignment.center,
                    // child: Icon(
                    //   Icons.pin,
                    //   size: 50,
                    //   color: Colors.redAccent,
                    // ),
                    child: provmaps.initialPos!=null?Image(
                        image: AssetImage('assets/images/map_pin.png'),
                        height: 50):SizedBox(
                        height: 32,
                        width: 32,
                        child: CircularProgressIndicator(color: primaryOrange,)),
                  ),
                  Positioned(
                    top: 0,
                    left: 0,
                    child: Container(
                      // height: 100,
                      color: Colors.white,
                      width: SizeConfig.screenWidth,

                      child: Column(
                        children: [
                          TextField(
                            onTap: () {
                              setState(() {
                                isListOpen = true;
                              });
                            },
                            onChanged: (value) {
                              setState(() {
                                isListOpen=true;
                              });
                              provmaps.placesAutoComplete(value);
                            },
                            onEditingComplete: () {
                              setState(() {
                                isListOpen = false;
                              });
                            },
                            maxLines: 1,
                            controller: provmaps.locationController,
                            focusNode: _focusNode,
                            onSubmitted: (value){
                              FocusScope.of(context).unfocus();
                            },
                            decoration: InputDecoration(
                                prefixIcon: const Icon(Icons.search),
                                suffixIcon: provmaps.locationController.text.isNotEmpty?InkWell(
                                    onTap: (){
                                      _focusNode.requestFocus();
                                      setState(() {
                                        provmaps.locationController.text="";
                                      });
                                    },
                                    child: Icon(Icons.close)):SizedBox(),
                                //hintText: 'CoNstr@seña',
                                border: OutlineInputBorder(
                                    borderSide: BorderSide.none,
                                    borderRadius: BorderRadius.circular(10))),
                          ),
                          if (isListOpen)
                            ListView.builder(
                                shrinkWrap: true,
                                physics: const NeverScrollableScrollPhysics(),
                                itemCount: provmaps.placesList.length,
                                itemBuilder: (BuildContext context, int index) {
                                  debugPrint(provmaps.placesList[index]
                                      ['structured_formatting']['main_text']);
                                  return GestureDetector(
                                    onTap: () async {
                                      FocusScope.of(context).unfocus();
                                      setState(() {
                                        // provmaps.locationController.text =
                                        //     provmaps.placesList[index]
                                        //             ['structured_formatting']
                                        //         ['main_text'];
                                        isListOpen = false;
                                      });
                                      // provmaps.setTeamCity((_placesList[index]
                                      //         ['structured_formatting']
                                      //     ['main_text']));
                                      await provmaps
                                          .getCoordinates(
                                              provmaps.placesList[index]
                                                      ['description'])
                                          .then((value) async {

                                      });
                                    },
                                    child: LocationCard(
                                        location: provmaps.placesList[index]
                                            ['description']),
                                  );
                                }),
                        ],
                      ),
                    ),
                  ),

                  /*,*/
                  Positioned(
                      bottom: 0,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          FloatingActionButton(
                            onPressed: provmaps.getUserLocation,
                            backgroundColor: Colors.transparent,
                            elevation: 0,
                            child: const Icon(
                              Icons.gps_fixed,
                              color: primaryOrange,
                            ),
                          ),
                          Container(
                              color: Colors.white,
                              // height: 150,
                              width: MediaQuery.of(context).size.width,
                              child: Container(
                                padding:
                                    const EdgeInsets.symmetric(horizontal: 0),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: <Widget>[
                                    const Padding(
                                      padding: EdgeInsets.all(8.0),
                                      child: Text(
                                        'Select Field Location',
                                        style: TextStyle(
                                            fontSize: 18,
                                            fontWeight: FontWeight.w600),
                                      ),
                                    ),
                                    const Divider(
                                      color: Colors.black,
                                      thickness: 1,
                                    ),
                                    Padding(
                                      padding: const EdgeInsets.all(8.0),
                                      child: Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.start,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.center,
                                        children: [
                                          const Icon(
                                            Icons.location_pin,
                                            color: primaryOrange,
                                          ),
                                          const SizedBox(
                                            width: 20,
                                          ),
                                          Flexible(
                                              child: Text(
                                            provmaps.finalAddres,
                                            style: const TextStyle(
                                                fontSize: 16,
                                                color: Colors.black,
                                                fontWeight: FontWeight.w500),
                                          ))
                                        ],
                                      ),
                                    ),
                                    Center(
                                      child: ElevatedButton(
                                          onPressed: () {
                                            provmaps.addressController.text =
                                                provmaps.finalAddres;

                                            FieldProvider.lat=provmaps.initialPos!.latitude;
                                            FieldProvider.lng=provmaps.initialPos!.longitude;
                                            FieldProvider.address = provmaps.finalAddres;
                                            Navigator.pop(context,provmaps.finalAddres);
                                          },
                                          style: ElevatedButton.styleFrom(
                                              fixedSize: Size(
                                                  SizeConfig.screenWidth * 0.9,
                                                  50),
                                              shape: RoundedRectangleBorder(
                                                  borderRadius:
                                                      BorderRadius.circular(
                                                          10)),
                                              backgroundColor:primaryOrange),
                                          child: const Text(
                                            'Confirm Location',
                                            style: TextStyle(
                                              fontSize: 16,
                                              color: Colors.white,
                                            ),
                                          )),
                                    ),
                                    const SizedBox(
                                      height: 10,
                                    )
                                  ],
                                ),
                              )),
                        ],
                      )),
                ],
              ),
            ),
          );
  }
}
