import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:RegisterMyPlayOwner/view/myvendor/my_vendor_model.dart';
import 'package:RegisterMyPlayOwner/view/myvendor/my_vendor_provider.dart';
import 'package:RegisterMyPlayOwner/utils/constants.dart'; // For primaryOrange
import 'package:RegisterMyPlayOwner/utils/size_config.dart'; // For getProportionateScreenWidth

class ModernVendorDropdown extends StatelessWidget {
  final int selectedStaffId;
  final Function(MyVendorModel) onChanged;

  const ModernVendorDropdown({
    Key? key,
    required this.selectedStaffId,
    required this.onChanged,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final myVendorProvider = Provider.of<MyVendorProvider>(context);

    if (myVendorProvider.vendors.isEmpty) {
      return const SizedBox.shrink();
    }

    MyVendorModel selectedVendor;
    try {
      selectedVendor = myVendorProvider.vendors.firstWhere(
        (vendor) => vendor.staff_id == selectedStaffId,
      );
    } catch (e) {
      // Fallback to the first vendor if no match or if selectedStaffId is invalid
      selectedVendor = myVendorProvider.vendors.first;
      // Optionally, call onChanged if the selectedStaffId was invalid and you want to update the state
      // WidgetsBinding.instance.addPostFrameCallback((_) => onChanged(selectedVendor));
    }

    return PopupMenuButton<MyVendorModel>(
      tooltip: "Select Vendor",
      onSelected: onChanged,
      offset: const Offset(
          0, 40), // Offset the dropdown menu slightly below the button
      itemBuilder: (BuildContext context) {
        return myVendorProvider.vendors.map((MyVendorModel vendor) {
          return PopupMenuItem<MyVendorModel>(
            value: vendor,
            child: SizedBox(
              width: getProportionateScreenWidth(
                  150), // Ensure items have a good width
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    vendor.role ?? 'No Role',
                    style: GoogleFonts.poppins(
                      color: primaryOrange,
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                  Text(
                    vendor.name ?? 'No Name',
                    style: GoogleFonts.poppins(
                      fontSize: 11,
                      color: Colors.black87,
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
          );
        }).toList();
      },
      child: Container(
        padding: const EdgeInsets.symmetric(
            horizontal: 12, vertical: 5), // Adjusted padding
        decoration: BoxDecoration(
          color: Colors.black.withValues(
              alpha: 0.1), // Increased opacity for better visibility
          borderRadius:
              BorderRadius.circular(12), // Slightly less rounded corners
          border: Border.all(
              color: Colors.white
                  .withValues(alpha: 0.1)), // Slightly more visible border
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.storefront, color: Colors.white, size: 16),
            const SizedBox(width: 6),
            ConstrainedBox(
              constraints: BoxConstraints(
                  maxWidth: getProportionateScreenWidth(
                      100)), // Increased width slightly for more text
              child: Text(
                _getDisplayText(selectedVendor),
                style: GoogleFonts.poppins(
                  color: Colors.white,
                  fontSize: 12, // Slightly larger for better readability
                  fontWeight: FontWeight.w600, // Bolder text
                  letterSpacing: 0.2, // Slightly more spacing between letters
                ),
                overflow: TextOverflow.ellipsis,
              ),
            ),
            const Icon(Icons.arrow_drop_down, color: Colors.white, size: 20),
          ],
        ),
      ),
    );
  }

  String _getDisplayText(MyVendorModel vendor) {
    String role = vendor.role ?? "";
    String name = vendor.name ?? "";

    if (role.isNotEmpty && name.isNotEmpty) {
      return "$role - $name";
    }
    if (role.isNotEmpty) {
      return role;
    }
    if (name.isNotEmpty) {
      return name;
    }
    return "Select Vendor";
  }
}
