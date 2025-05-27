import 'package:RegisterMyPlayOwner/view/privacy_policy_page.dart';
import 'package:RegisterMyPlayOwner/view/staff/staffs.dart';
import 'package:RegisterMyPlayOwner/view/terms_conditions_page.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:persistent_bottom_nav_bar_v2/persistent_bottom_nav_bar_v2.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/profile_options.dart';
import '../providers/dashboard_provider.dart';
import '../providers/vendor_profile_provider.dart';
import '../providers/wallet_transaction_provider.dart';
import '../utils/constants.dart';
import '../utils/shared_preferences.dart';
import '../utils/size_config.dart';
import 'contact_support_chat_page.dart';
import 'edit_bank_details_page.dart';
import 'edit_profile_page.dart';
import 'generate_qr_page.dart';
import 'login_page.dart';
import 'my_events_page.dart';
import 'my_fields_page.dart';
import 'myvendor/my_vendor_provider.dart';

const Color primaryBlue = Color(0xFF488CCA);
const Color iconColor = Color(0xFF3C3744);
const double iconSize = 16;

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  final List<ProfileOptions> profileOptions = [];
  late MyVendorProvider _myVendorProvider;

  @override
  void initState() {
    super.initState();
    setLabelIcons();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<VendorProfileProvider>(context, listen: false).getVendorDetails();
    });
  }

  void setLabelIcons() {
    void addOption(String title, String type, String asset) =>
        profileOptions.add(ProfileOptions(title, type, ImageIcon(AssetImage(asset), color: iconColor, size: iconSize)));

    if (UserSimplePreference.checkStaffPermission("VIEW_FIELDS")) {
      addOption("My Fields", "MY_FIELDS", "assets/icons/p1.png");
    }
    if (UserSimplePreference.checkStaffPermission("MANAGE_STAFF")) {
      addOption("Staff", "STAFF", "assets/icons/p2.png");
    }
    if (UserSimplePreference.checkStaffPermission("GENERATE_QR_CODE")) {
      addOption("Generate QR Code", "GENERATE_QR_CODE", "assets/icons/qr.png");
    }
    if (UserSimplePreference.checkStaffPermission("VIEW_EVENTS")) {
      addOption("My Events", "MY_EVENTS", "assets/icons/events.png");
    }

    if(UserSimplePreference.checkStaffPermission("WALLET_TRANSACTIONS")){
      addOption("Bank Details", "BANK_DETAILS", "assets/icons/img_bank.png");
    }

    addOption("Terms and Conditions", "TERMS", "assets/icons/p4.png");
    addOption("Privacy Policy", "PRIVACY", "assets/icons/p5.png");
    addOption("Contact Support", "SUPPORT", "assets/icons/p6.png");
    addOption("Logout", "LOGOUT", "assets/icons/p7.png");
    addOption("Delete Account", "DELETE_ACCOUNT", "assets/icons/p8.png");
  }

  @override
  Widget build(BuildContext context) {
    _myVendorProvider=Provider.of<MyVendorProvider>(context,listen: true);
    SystemChrome.setSystemUIOverlayStyle(
      const SystemUiOverlayStyle(statusBarColor: Colors.white, statusBarIconBrightness: Brightness.dark),
    );

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Consumer<VendorProfileProvider>(builder: (context, value, _) {
          if (value.isLoading) {
            return const Center(child: CircularProgressIndicator(color: primaryOrange));
          }
          return Column(
            children: [
              Flexible(
                flex: 6,
                child: Container(
                  color: primaryBlue,
                  child: Container(
                    padding: const EdgeInsets.all(10),
                    decoration: const BoxDecoration(color: Colors.white),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SizedBox(height: SizeConfig.screenHeight * 0.02),
                        _buildProfileHeader(value),
                        SizedBox(height: SizeConfig.screenHeight * 0.015),
                        const Divider(color: Color(0xFF9EA3A7), thickness: 1),
                        SizedBox(height: SizeConfig.screenHeight * 0.015),
                        Expanded(child: _buildOptionsList()),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          );
        }),
      ),
    );
  }

  Widget _buildProfileHeader(VendorProfileProvider value) {
    final profileUrl = value.vendorDetails?.data.profile;
    final hasValidProfile = profileUrl != null && !profileUrl.endsWith('/');

    return Center(
      child: Column(
        children: [
          CircleAvatar(
            radius: SizeConfig.screenHeight * 0.10,
            backgroundColor: Colors.white,
            child: Stack(
              children: [
                Positioned(
                  child: CircleAvatar(
                    radius: SizeConfig.screenHeight * 0.08,
                    backgroundImage: hasValidProfile
                        ? CachedNetworkImageProvider(profileUrl!)
                        : CachedNetworkImageProvider('https://cdn-icons-png.flaticon.com/512/64/64572.png'),
                  ),
                ),
                Positioned(
                  bottom: 1,
                  right: 1,
                  child: _buildEditButton(value),
                )
              ],
            ),
          ),
          SizedBox(height: SizeConfig.screenHeight * 0.012),
          Column(
            children: [
              Text(
                value.vendorDetails?.data.name ?? '',
                style: GoogleFonts.poppins(
                  color: const Color(0xFF3C3744),
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                ),
              ),
              Text(
                "+91 ${value.vendorDetails?.data.mobile ?? ''}",
                style: GoogleFonts.poppins(
                  color: const Color(0xFF757576),
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          )
        ],
      ),
    );
  }

  Widget _buildEditButton(VendorProfileProvider value) => Container(
    decoration: BoxDecoration(
      shape: BoxShape.circle,
      boxShadow: [
        BoxShadow(
          color: Colors.grey.withOpacity(0.5),
          spreadRadius: 2,
          blurRadius: 5,
          offset: const Offset(0, 3),
        ),
      ],
    ),
    child: CircleAvatar(
      backgroundColor: Colors.white,
      radius: SizeConfig.screenHeight * 0.02,
      child: IconButton(
        onPressed: () {
          pushScreen(
            context,
            screen: EditProfilePage(
              vendorName: value.vendorDetails?.data.name ?? "",
              vendorMobile: value.vendorDetails?.data.mobile ?? "",
              vendorUrl: value.vendorDetails?.data.profile ?? "",
            ),
            withNavBar: false,
          );
        },
        icon: const Icon(Icons.mode_edit_outline_outlined, color: Color(0xFFF15025), size: 18),
      ),
    ),
  );

  Widget _buildOptionsList() => ListView.builder(
    padding: EdgeInsets.zero,
    itemCount: profileOptions.length,
    itemBuilder: (context, index) {
      final option = profileOptions[index];
      return InkWell(
        onTap: () => _handleOptionTap(option.type),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  option.icon,
                  const SizedBox(width: 10),
                  Text(
                    option.title,
                    style: GoogleFonts.poppins(fontSize: 14, color: iconColor, fontWeight: FontWeight.w500),
                  ),
                ],
              ),
              const Icon(Icons.arrow_forward_ios_rounded, color: Color(0xFF5C5C5C))
            ],
          ),
        ),
      );
    },
  );

  void _handleOptionTap(String type) {
    switch (type) {
      case "MY_FIELDS":
        pushScreen(context, withNavBar: false, screen: const MyFieldsPage());
        break;
      case "STAFF":
        pushScreen(context, withNavBar: false, screen: Staffs());
        break;
      case "GENERATE_QR_CODE":
        pushScreen(context, withNavBar: false, screen: const GenerateQrPage());
        break;
      case "BANK_DETAILS":
        pushScreen(context,
            screen: const EditBankDetailsPage(),
            withNavBar: false).whenComplete((){
          (Provider.of<WalletTransactionProvider>(context, listen: false).checkID());
        });
      case "MY_EVENTS":
        pushScreen(context, withNavBar: false, screen: const MyEventsPage());
        break;
      case "TERMS":
        pushScreen(context, withNavBar: false, screen: const TermsConditionsPage());
        break;
      case "PRIVACY":
        pushScreen(context, withNavBar: false, screen: const PrivacyPolicyPage());
        break;
      case "SUPPORT":
        pushScreen(context, withNavBar: false, screen: const ContactSupportChatPage());
        break;
      case "LOGOUT":
        logout();
        break;
      case "DELETE_ACCOUNT":
        deleteAccount();
        break;
    }
  }

  void logout() {
    showDialog(
        context: context,
        builder: (context) {
          return AlertDialog(
            insetPadding: const EdgeInsets.symmetric(horizontal: 20),
            backgroundColor: Colors.white,
            shape: const RoundedRectangleBorder(
                borderRadius: BorderRadius.all(Radius.circular(20))),
            title: Text(
              'Log Out',
              style: GoogleFonts.poppins(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: const Color(0xFFF15025)),
            ),
            content: Text(
              'Are you sure you want to logout?',
              style: GoogleFonts.poppins(
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                  color: const Color(0xFF615D68)),
            ),
            actionsPadding: const EdgeInsets.only(bottom: 30),
            actions: [
              Row(
                mainAxisSize: MainAxisSize.max,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Flexible(
                    child: OutlinedButton(
                      style: OutlinedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(
                              vertical: 10, horizontal: 20),
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10)),
                          side: const BorderSide(
                              color: Color(0xFFF15025), width: 2)),
                      onPressed: () {
                        Navigator.pop(context);
                      },
                      child: Text(
                        'Cancel',
                        style: GoogleFonts.poppins(
                            fontSize: 14, color: const Color(0xFFF15025)),
                      ),
                    ),
                  ),
                  SizedBox(
                    width: SizeConfig.screenWidth * 0.05,
                  ),
                  Flexible(
                    child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                            padding: const EdgeInsets.symmetric(
                                vertical: 10, horizontal: 20),
                            elevation: 0,
                            backgroundColor: const Color(0xFFF15025),
                            shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(10))),
                        onPressed: () async {
                          SharedPreferences prefs =
                              await SharedPreferences.getInstance();
                          await prefs.clear();
                          await UserSimplePreference.clear();

                          Provider.of<DashboardProvider>(context, listen: false).clear();

                          Navigator.pushAndRemoveUntil(
                            context,
                            MaterialPageRoute(
                              builder: (BuildContext context) =>
                                  const LoginPage(),
                            ),
                            (Route<dynamic> route) => false,
                          );
                        },
                        child: Text(
                          'Logout',
                          style: GoogleFonts.poppins(
                            color: Colors.white,
                            fontSize: 14,
                          ),
                        )),
                  )
                ],
              ),
            ],
          );
        });
  }

  void deleteAccount() {
    showDialog(
        context: context,
        builder: (context) {
          return AlertDialog(
            insetPadding: const EdgeInsets.symmetric(horizontal: 20),
            backgroundColor: Colors.white,
            shape: const RoundedRectangleBorder(
                borderRadius: BorderRadius.all(Radius.circular(20))),
            title: Text(
              'Delete Account',
              style: GoogleFonts.poppins(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: const Color(0xFFF15025)),
            ),
            content: Text(
              'Are you sure you want to delete account?',
              style: GoogleFonts.poppins(
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                  color: const Color(0xFF615D68)),
            ),
            actionsPadding: const EdgeInsets.only(bottom: 30),
            actions: [
              Row(
                mainAxisSize: MainAxisSize.max,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Flexible(
                    child: OutlinedButton(
                      style: OutlinedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(
                              vertical: 10, horizontal: 20),
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10)),
                          side: const BorderSide(
                              color: Color(0xFFF15025), width: 2)),
                      onPressed: () {
                        Navigator.pop(context);
                      },
                      child: Text(
                        'Cancel',
                        style: GoogleFonts.poppins(
                            fontSize: 14, color: const Color(0xFFF15025)),
                      ),
                    ),
                  ),
                  SizedBox(
                    width: SizeConfig.screenWidth * 0.05,
                  ),
                  Flexible(
                    child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                            padding: const EdgeInsets.symmetric(
                                vertical: 10, horizontal: 20),
                            elevation: 0,
                            backgroundColor: const Color(0xFFF15025),
                            shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(10))),
                        onPressed: () async {
                          _myVendorProvider.deleteVendorAccount().then((value)async{
                            SharedPreferences prefs =
                                await SharedPreferences.getInstance();
                            await prefs.clear();
                            await UserSimplePreference.clear();

                            Provider.of<DashboardProvider>(context, listen: false).clear();

                            Navigator.pushAndRemoveUntil(
                              context,
                              MaterialPageRoute(
                                builder: (BuildContext context) =>
                                const LoginPage(),
                              ),
                                  (Route<dynamic> route) => false,
                            );
                          }).onError((error,stack){
                            showToast("Failed to delete account",isError:true);
                          });
                        },
                        child: _myVendorProvider.isLoading?Center(child: CircularProgressIndicator(color: Colors.white,),):Text(
                          'Delete',
                          style: GoogleFonts.poppins(
                            color: Colors.white,
                            fontSize: 14,
                          ),
                        )),
                  )
                ],
              ),
            ],
          );
        });
  }
}
