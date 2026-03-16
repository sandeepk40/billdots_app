import 'package:billdot/common_widgets/custom_button.dart';
import 'package:billdot/core/them/const_color.dart';
import 'package:billdot/helper/shared_preferences_service.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'profile_controller.dart';

class ProfileScreen extends StatelessWidget {
  ProfileScreen({super.key});

  final ProfileController controller =
  Get.put(ProfileController());

  final Color bgColor = const Color(0xFF8FA3B3);
  final Color cardColor = const Color(0xFF4F6B7D);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: bgColor,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _profileHeader(),
              const SizedBox(height: 12),
              _savedCard(),
              _sectionTitle('Settings'),
              _settingsItem(Icons.settings, 'Account'),
              _settingsItem(Icons.account_balance_wallet, 'Payment & Wallet'),
              _settingsItem(Icons.notifications, 'Notifications'),
              _settingsItem(Icons.language, 'Language & Display'),
              _settingsItem(Icons.accessibility, 'Accessibility'),
              _settingsItem(Icons.security, 'Privacy & Security'),
              const SizedBox(height: 6),
              _bioMetricMenuTile(Icons.fingerprint, 'Enable Biometric'),
              const SizedBox(height: 6),
              Row(
                children: [
                  Expanded(child: _infoCard('About', [
                    'App Info',
                    'How App Works',
                    'Support'
                  ])),
                  const SizedBox(width: 12),
                  Expanded(child: _infoCard('Safety & Feedback', [
                    'Payment Issue',
                    'Wrong Scan',
                    'Rate App'
                  ])),
                ],
              ),
              const SizedBox(height: 20),
              _logoutButton(),
              const SizedBox(height: 80),
            ],
          ),
        ),
      ),
    );
  }

  Widget _profileHeader() {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: cardColor,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          CircleAvatar(
            radius: 30,
            backgroundColor: ConstColor.appBackgroundColor,
            child: Text(
              controller.getInitials(SharedPrefs.getString("DisplayName")), // initials
              style: TextStyle(
                color: Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  SharedPrefs.getString("DisplayName"),
                  style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold),
                ),
                 Text(
                  "Gold Member",
                  // controller.memberType.value,
                  style: const TextStyle(color: Colors.orange),
                ),
              ],
            ),
          ),
          CustomButton(onBtnPress: (){
            // Get.offNamed("/authentication");
          },
            buttonText: "Edit Profile >",
            textColor: ConstColor.boldBlackColor,
            fontSize: 12,
            borderRadius: 10,
            backgroundColor: ConstColor.yellowColor,
            height: 18,
            padding: EdgeInsets.only(left: 10,right: 10,top: 5,bottom: 5),
          ),
        ],
      ),
    );
  }

  Widget _savedCard() {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: cardColor,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          const Icon(Icons.monetization_on, color: Colors.amber),
          const SizedBox(width: 12),
          const Text(
            'Saved',
            style: TextStyle(color: Colors.amber, fontSize: 16),
          ),
          SizedBox(width: 10,),
          Obx(() => Text(
            controller.savedAmount.value,
            style: const TextStyle(
                color: Colors.amber,
                fontWeight: FontWeight.bold,
            fontSize: 17
            ),
          )),
        ],
      ),
    );
  }

  Widget _sectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Text(
        title,
        style: const TextStyle(
          fontSize: 16,
            fontWeight: FontWeight.bold, color: Colors.black),
      ),
    );
  }

  Widget _settingsItem(IconData icon, String title) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 6),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: cardColor,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        children: [
          Icon(icon, color: Colors.amber),
          const SizedBox(width: 12),
          Expanded(
            child: Text(title,
                style: const TextStyle(color: Colors.white,fontWeight: FontWeight.bold,fontSize: 16)),
          ),
          const Icon(Icons.arrow_forward_ios,
              size: 14, color: Colors.white),
        ],
      ),
    );
  }

  Widget _bioMetricMenuTile(IconData icon, String title, {VoidCallback? onTap}) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      decoration: BoxDecoration(
        color: cardColor,
        borderRadius: BorderRadius.circular(12),
      ),
      child: ListTile(
        onTap: onTap,
        leading: Icon(icon,
            color: Colors.amber),
        title: Text(
          title,
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
        trailing: Obx(()=> Switch(
          value: controller.isBioEnable.value,
          onChanged: (bool value) {
            controller.onChangeBioMetric(value);
          },
          activeColor: Colors.green,
          inactiveThumbColor: Colors.grey,
        )),
      ),
    );
  }

  // Widget _settingsItem(IconData icon, String title) {
  //   return Container(
  //     margin: const EdgeInsets.symmetric(vertical: 6),
  //     padding: const EdgeInsets.all(14),
  //     decoration: BoxDecoration(
  //       color: cardColor,
  //       borderRadius: BorderRadius.circular(10),
  //     ),
  //     child: Row(
  //       children: [
  //         Icon(icon, color: Colors.amber),
  //         const SizedBox(width: 12),
  //         Expanded(
  //           child: Text(title,
  //               style: const TextStyle(color: Colors.white,fontWeight: FontWeight.bold,fontSize: 16)),
  //         ),
  //         const Icon(Icons.arrow_forward_ios,
  //             size: 14, color: Colors.white),
  //       ],
  //     ),
  //   );
  // }

  Widget _infoCard(String title, List<String> items) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: cardColor,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title,
              style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          ...items.map((e) => Padding(
            padding: const EdgeInsets.symmetric(vertical: 4),
            child: Row(
              children: [
                Expanded(
                  child: Text(e,
                      style: const TextStyle(color: Colors.white,fontSize: 12,fontWeight: FontWeight.bold)),
                ),
                const Icon(Icons.arrow_forward_ios,
                    size: 12, color: Colors.white)
              ],
            ),
          )),
        ],
      ),
    );
  }

  Widget _logoutButton() {
    return GestureDetector(
      onTap: controller.logout,
      child: Container(
        height: 48,
        decoration: BoxDecoration(
          color: Colors.red,
          borderRadius: BorderRadius.circular(10),
        ),
        child: const Center(
          child: Text(
            'Log Out',
            style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold),
          ),
        ),
      ),
    );
  }

}


// class ProfileScreen extends GetView<ProfileController> {
//   const ProfileScreen({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(),
//       backgroundColor: const Color(0xFFF6F7FB),
//       body: SingleChildScrollView(
//         padding: const EdgeInsets.all(16),
//         child: Column(
//           children: [
//             /// PROFILE CARD
//             Container(
//               padding: const EdgeInsets.all(16),
//               decoration: BoxDecoration(
//                 borderRadius: BorderRadius.circular(16),
//                 gradient: const LinearGradient(
//                   colors: [Color(0xFF1E1F22), Color(0xFF2C2D30)],
//                 ),
//               ),
//               child: Column(
//                 children: [
//                   Row(
//                     children: [
//                       Container(
//                         width: 56,
//                         height: 56,
//                         decoration: BoxDecoration(
//                           shape: BoxShape.circle,
//                           color: const Color(0xFFFFE7B3),
//                           border: Border.all(color: Colors.amber, width: 2),
//                         ),
//                         child: const Center(
//                           child: Text(
//                             "S",
//                             style: TextStyle(
//                               fontSize: 22,
//                               fontWeight: FontWeight.bold,
//                             ),
//                           ),
//                         ),
//                       ),
//                       const SizedBox(width: 12),
//
//                       /// Name
//                        Column(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         children: [
//                           Text(
//                             SharedPrefs.getString("DisplayName"),
//                             style: const TextStyle(
//                               color: Colors.white,
//                               fontSize: 18,
//                               fontWeight: FontWeight.bold,
//                             ),
//                           ),
//                           const SizedBox(height: 4),
//                           const Text(
//                             "Edit profile >",
//                             style: TextStyle(
//                               color: Colors.white70,
//                               fontSize: 13,
//                             ),
//                           ),
//                         ],
//                       ),
//                     ],
//                   ),
//
//                   const Divider(color: Colors.white24, height: 30),
//
//                   /// Membership Row
//                   Row(
//                     mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                     children: [
//                       Row(
//                         children: const [
//                           CircleAvatar(
//                             radius: 14,
//                             backgroundColor: Color(0xFF3A2F1E),
//                             child: Icon(
//                               Icons.workspace_premium,
//                               color: Colors.amber,
//                               size: 16,
//                             ),
//                           ),
//                           SizedBox(width: 8),
//                           Text(
//                             "Gold member",
//                             style: TextStyle(color: Colors.white),
//                           ),
//                         ],
//                       ),
//                       Container(
//                         padding: const EdgeInsets.symmetric(
//                             horizontal: 12, vertical: 6),
//                         decoration: BoxDecoration(
//                           color: const Color(0xFF3A2F1E),
//                           borderRadius: BorderRadius.circular(20),
//                         ),
//                         child: Obx(() => Text(
//                           "saved ${controller.savedAmount.value}",
//                           style: const TextStyle(
//                               color: Colors.amber, fontSize: 12),
//                         )),
//                       ),
//                     ],
//                   ),
//                 ],
//               ),
//             ),
//
//             const SizedBox(height: 20),
//
//             /// MORE SECTION
//             _menuTile(Icons.thumb_up_alt_outlined, "Your feedback"),
//             _menuTile(Icons.info_outline, "About"),
//             _menuTile(Icons.edit_outlined, "Send feedback"),
//             _menuTile(Icons.warning_amber_outlined,
//                 "Report a safety emergency"),
//             _menuTile(Icons.accessibility_new_outlined, "Accessibility"),
//             _menuTile(Icons.settings_outlined, "Settings"),
//             _bioMetricMenuTile(Icons.fingerprint, "Enable Biometric"),
//             _menuTile(Icons.logout, "Log out",
//                 isLogout: true, onTap: controller.logout),
//           ],
//         ),
//       ),
//     );
//   }
//
//   /// MENU TILE WIDGET
//   Widget _menuTile(IconData icon, String title,
//       {bool isLogout = false, VoidCallback? onTap}) {
//     return Container(
//       margin: const EdgeInsets.only(bottom: 10),
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(12),
//       ),
//       child: ListTile(
//         onTap: onTap,
//         leading: Icon(icon,
//             color: isLogout ? Colors.red : Colors.black),
//         title: Text(
//           title,
//           style: TextStyle(
//             color: isLogout ? Colors.red : Colors.black,
//             fontWeight: FontWeight.w500,
//           ),
//         ),
//         trailing: const Icon(Icons.chevron_right),
//       ),
//     );
//
//   }Widget _bioMetricMenuTile(IconData icon, String title,
//       {bool isLogout = false, VoidCallback? onTap}) {
//     return Container(
//       margin: const EdgeInsets.only(bottom: 10),
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(12),
//       ),
//       child: ListTile(
//         onTap: onTap,
//         leading: Icon(icon,
//             color: isLogout ? Colors.red : Colors.black),
//         title: Text(
//           title,
//           style: TextStyle(
//             color: isLogout ? Colors.red : Colors.black,
//             fontWeight: FontWeight.w500,
//           ),
//         ),
//         trailing: Obx(()=> Switch(
//           value: controller.isBioEnable.value,
//           onChanged: (bool value) {
//             controller.onChangeBioMetric(value);
//           },
//           activeColor: Colors.green,
//           inactiveThumbColor: Colors.grey,
//         )),
//       ),
//     );
//   }
// }
