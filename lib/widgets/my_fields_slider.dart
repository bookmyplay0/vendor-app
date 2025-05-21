import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:futsal_arena_vendor/providers/my_fields_provider.dart';
import 'package:futsal_arena_vendor/utils/size_config.dart';
import 'package:futsal_arena_vendor/view/my_fields_page.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:persistent_bottom_nav_bar_v2/persistent_bottom_nav_bar_v2.dart';
import 'package:provider/provider.dart';
import '../models/dashboard_model.dart';
import '../utils/constants.dart';

class MyFieldsSlider extends StatefulWidget {
  final List<Field> fields;
  const MyFieldsSlider({required this.fields, super.key});

  @override
  State<MyFieldsSlider> createState() => _MyFieldsSliderState();
}

class _MyFieldsSliderState extends State<MyFieldsSlider> {
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'My Fields',
              style: GoogleFonts.poppins(
                  fontSize: 16,
                  color: Colors.black,
                  fontWeight: FontWeight.w600),
            ),
            TextButton(
                onPressed: () {
                  Provider.of<MyFieldsProvider>(context, listen: false)
                      .getAllFields();
                  pushScreen(context,
                      withNavBar: false, screen: const MyFieldsPage());
                },
                style: TextButton.styleFrom(padding: EdgeInsets.zero),
                child: Text(
                  'view all',
                  style: GoogleFonts.poppins(
                      fontSize: 12,
                      color: primaryOrange,
                      decoration: TextDecoration.underline,
                      decorationColor: primaryOrange),
                ))
          ],
        ),
        SizedBox(
          height: getProportionateScreenHeight(10),
        ),
        if (widget.fields.isEmpty)
          const Center(
              child: Text("No fields added",
                  style: TextStyle(color: Colors.grey))),
        if (widget.fields.length == 1)
          Align(
            alignment: Alignment.centerLeft,
            child: GestureDetector(
              onTap: () {
                // PersistentNavBarNavigator.pushNewScreen(context,
                //     withNavBar: false, screen: const FieldDetailsPage());
                Provider.of<MyFieldsProvider>(context, listen: false)
                    .fetchCurrentField(widget.fields[0].id, context);
              },
              child: Container(
                margin: EdgeInsets.only(right: getProportionateScreenWidth(18)),
                height: getProportionateScreenHeight(140),
                width: getProportionateScreenWidth(190),
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: Colors.white,
                  image: widget.fields[0].image!=null?DecorationImage(
                      image: CachedNetworkImageProvider(widget.fields[0].image!),
                      fit: BoxFit.cover,
                      opacity: 0.7):DecorationImage(image: AssetImage("assets/images/poster.png")),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.end,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      widget.fields[0].fieldName,
                      style: GoogleFonts.poppins(
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                          color: Colors.white),
                    ),
                    Text(
                      widget.fields[0].address,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: GoogleFonts.poppins(
                          fontSize: 8,
                          fontWeight: FontWeight.w600,
                          color: const Color(0xFFC4C4C4)),
                    )
                  ],
                ),
              ),
            ),
          ),
        if (widget.fields.length >= 2)
          SizedBox(
            height: getProportionateScreenHeight(140),
            child: ListView.builder(
                shrinkWrap: true,
                scrollDirection: Axis.horizontal,
                itemCount: widget.fields.length,
                itemBuilder: (context, index) {
                  return GestureDetector(
                    onTap: () {
                      Provider.of<MyFieldsProvider>(context, listen: false)
                          .fetchCurrentField(widget.fields[index].id, context);
                    },
                    child: Container(
                      margin: EdgeInsets.only(
                          right: getProportionateScreenWidth(18)),
                      height: getProportionateScreenHeight(140),
                      width: getProportionateScreenWidth(190),
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: const Color(0xff1e1e1e),
                        image: widget.fields[index].image!=null?DecorationImage(
                            image: CachedNetworkImageProvider(widget.fields[index].image!),
                            fit: BoxFit.cover,
                            opacity: 0.7):null,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.end,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            widget.fields[index].fieldName,
                            style: GoogleFonts.poppins(
                                fontSize: 12,
                                fontWeight: FontWeight.w700,
                                color: Colors.white),
                          ),
                          Text(
                            widget.fields[index].address,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: GoogleFonts.poppins(
                                fontSize: 8,
                                fontWeight: FontWeight.w600,
                                color: const Color(0xFFC4C4C4)),
                          )
                        ],
                      ),
                    ),
                  );
                }),
          ),
      ],
    );
  }
}
