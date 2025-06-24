import 'package:RegisterMyPlayOwner/view/myvendor/my_vendor_model.dart';
import 'package:RegisterMyPlayOwner/view/myvendor/my_vendor_provider.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:RegisterMyPlayOwner/utils/constants.dart';

class VendorDropdown extends StatelessWidget {
  final int selectedStaffId;
  final Function(MyVendorModel) onChanged;

  const VendorDropdown({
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

    final selectedVendor = myVendorProvider.vendors.firstWhere(
      (vendor) => vendor.staff_id == selectedStaffId,
      orElse: () => myVendorProvider.vendors.first,
    );

    return DropdownButtonHideUnderline(
      child: DropdownButton<MyVendorModel>(
        value: selectedVendor,
        dropdownColor: Colors.white,
        isExpanded: false,
        icon: const Icon(Icons.arrow_drop_down, color: Colors.black),
        items: myVendorProvider.vendors.map((vendor) {
          return DropdownMenuItem<MyVendorModel>(
            value: vendor,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  vendor.role ?? 'No Role',
                  style: GoogleFonts.poppins(
                    color: primaryOrange,
                    fontSize: 14,
                    height: 1.2,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  vendor.name ?? 'No Name',
                  style: GoogleFonts.poppins(
                    fontSize: 12,
                    color: Colors.black87,
                    height: 1.1,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          );
        }).toList(),
        onChanged: (value) {
          if (value != null) {
            onChanged(value);
          }
        },
      ),
    );
  }
}
