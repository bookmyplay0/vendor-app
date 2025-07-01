import 'package:cached_network_image/cached_network_image.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:persistent_bottom_nav_bar_v2/persistent_bottom_nav_bar_v2.dart';
import 'package:provider/provider.dart';
import '../models/dashboard_model.dart';
import '../providers/my_fields_provider.dart';
import '../utils/constants.dart';
import '../utils/size_config.dart';
import '../view/my_fields_page.dart';
import '../widgets/modern_section_header.dart';

class MyFieldsSlider extends StatefulWidget {
  final List<Field> fields;
  const MyFieldsSlider({required this.fields, super.key});

  @override
  State<MyFieldsSlider> createState() => _MyFieldsSliderState();
}

class _MyFieldsSliderState extends State<MyFieldsSlider> {
  int _currentPage = 0;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0),
          child: ModernSectionHeader(
            title: 'My Fields',
            actionText: 'View All',
            onAction: () {
              Provider.of<MyFieldsProvider>(context, listen: false)
                  .getAllFields();
              pushScreen(context,
                  withNavBar: false, screen: const MyFieldsPage());
            },
          ),
        ),
        const SizedBox(height: 16),
        if (widget.fields.isEmpty)
          const Center(
            child: Padding(
              padding: EdgeInsets.symmetric(vertical: 40.0),
              child:
                  Text("No Fields Added", style: TextStyle(color: Colors.grey)),
            ),
          )
        else
          _buildFieldsCarousel(context),
      ],
    );
  }

  Widget _buildFieldsCarousel(BuildContext context) {
    return SizedBox(
      height: 220,
      child: Stack(
        children: [
          CarouselSlider.builder(
            itemCount: widget.fields.length,
            itemBuilder: (context, index, realIndex) {
              return _buildFieldCard(context, widget.fields[index]);
            },
            options: CarouselOptions(
              height: 220,
              viewportFraction: 1.0,
              enlargeCenterPage: false,
              enableInfiniteScroll: widget.fields.length > 1,
              onPageChanged: (index, reason) {
                setState(() {
                  _currentPage = index;
                });
              },
            ),
          ),
          if (widget.fields.length > 1)
            Positioned(
              bottom: 12,
              right: 32,
              child: _buildPageIndicator(),
            ),
        ],
      ),
    );
  }

  Widget _buildPageIndicator() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(widget.fields.length, (index) {
        return AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          margin: const EdgeInsets.symmetric(horizontal: 4),
          height: 8,
          width: _currentPage == index ? 24 : 8,
          decoration: BoxDecoration(
            color: _currentPage == index
                ? primaryOrange
                : Colors.white.withOpacity(0.7),
            borderRadius: BorderRadius.circular(12),
          ),
        );
      }),
    );
  }

  Widget _buildFieldCard(BuildContext context, Field field) {
    return GestureDetector(
      onTap: () {
        Provider.of<MyFieldsProvider>(context, listen: false)
            .fetchCurrentField(field.id, context);
      },
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 16.0),
        child: Card(
          elevation: 4,
          shadowColor: Colors.grey.withOpacity(0.3),
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          clipBehavior: Clip.antiAlias,
          child: Stack(
            fit: StackFit.expand,
            children: [
              _buildBackgroundImage(field),
              _buildGradientOverlay(),
              _buildCardContent(field),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildBackgroundImage(Field field) {
    return CachedNetworkImage(
      imageUrl: field.image ?? '',
      fit: BoxFit.cover,
      placeholder: (context, url) =>
          const Center(child: CircularProgressIndicator()),
      errorWidget: (context, url, error) =>
          Image.asset("assets/images/poster.png", fit: BoxFit.cover),
    );
  }

  Widget _buildGradientOverlay() {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [Colors.black.withOpacity(0.7), Colors.transparent],
          begin: Alignment.bottomCenter,
          end: Alignment.center,
        ),
      ),
    );
  }

  String _capitalize(String text) {
    if (text.isEmpty) return text;
    return text.split(' ').map((word) {
      if (word.isEmpty) return word;
      return word[0].toUpperCase() + word.substring(1).toLowerCase();
    }).join(' ');
  }

  Widget _buildCardContent(Field field) {
    return Positioned(
      bottom: 12,
      left: 12,
      right: 12,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            _capitalize(field.fieldName),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: GoogleFonts.poppins(
                fontSize: 15, fontWeight: FontWeight.bold, color: Colors.white),
          ),
          const SizedBox(height: 4),
          Text(
            _capitalize(field.address),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: GoogleFonts.poppins(
                fontSize: 11,
                fontWeight: FontWeight.w500,
                color: Colors.white.withOpacity(0.9)),
          ),
        ],
      ),
    );
  }
}
