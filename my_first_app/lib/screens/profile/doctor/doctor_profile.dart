import 'package:flutter/material.dart';
import '../../../widgets/custom_button.dart';
import './doctor_profile_logout.dart';

class DoctorProfile extends StatefulWidget {
  State<DoctorProfile> createState() {
    return _StateDoctorProfile();
  }
}

class _StateDoctorProfile extends State<DoctorProfile> {
  // sample values (in real app these will come from API / controller)
  String name = 'Avik Bandhopadhyay';
  String phone = '+91 1234567890';
  String dob = 'DD MM YYYY';
  String email = 'abhikbandhopadhyay@gmail.com';
  String workExperience = '';

  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final sw = size.width;
    final sh = size.height;

    // responsive sizes
    final headerHeight = sh * 0.19;
    final avatarRadius = sw * 0.12;
    final cardRadius = 14.0;
    final labelStyle = TextStyle(
      fontSize: sw * 0.035,
      color: const Color(0xFF2E7D32),
      fontWeight: FontWeight.w600,
    );
    final valueStyle = TextStyle(
      fontSize: sw * 0.04,
      color: Colors.grey.shade900,
      fontWeight: FontWeight.w600,
    );

    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        children: [
          // Gradient background bottom
          Positioned.fill(
            top: headerHeight + avatarRadius * 0.4,
            child: Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [Colors.white, Colors.green.shade50.withOpacity(0.6)],
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                ),
              ),
            ),
          ),

          // Main content scroll
          SafeArea(
            child: SingleChildScrollView(
              padding: EdgeInsets.only(bottom: sh * 0.06),
              child: Column(
                children: [
                  // Top header with back + title + refresh
                  Stack(
                    clipBehavior: Clip.none,
                    children: [
                      // Green header curved bottom
                      Container(
                        height: headerHeight,
                        // height: 200.0,
                        width: double.infinity,
                        decoration: const BoxDecoration(
                          color: Color(0xFF2E7D32),
                          borderRadius: BorderRadius.only(
                            bottomLeft: Radius.circular(28),
                            bottomRight: Radius.circular(28),
                          ),
                        ),
                        child: Padding(
                          padding: EdgeInsets.symmetric(horizontal: sw * 0.03),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              IconButton(
                                onPressed: () => Navigator.maybePop(context),
                                icon: const Icon(
                                  Icons.arrow_back,
                                  color: Colors.white,
                                ),
                              ),
                              Expanded(
                                child: Padding(
                                  padding: EdgeInsets.only(top: sh * 0.02),
                                  child: Text(
                                    'Profile',
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontSize: sw * 0.05,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ),
                              ),
                              IconButton(
                                onPressed: () {
                                  // refresh action
                                },
                                icon: const Icon(
                                  Icons.refresh,
                                  color: Colors.white,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),

                      // Avatar positioned overlapping
                      Positioned(
                        top: headerHeight - avatarRadius,
                        left: sw * 0.5 - avatarRadius,
                        child: Column(
                          children: [
                            Container(
                              width: avatarRadius * 2 + 8,
                              height: avatarRadius * 2 + 8,
                              padding: const EdgeInsets.all(4),
                              decoration: BoxDecoration(
                                color: Colors.white,
                                shape: BoxShape.circle,
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.black.withOpacity(0.12),
                                    blurRadius: 8,
                                    offset: const Offset(0, 4),
                                  ),
                                ],
                              ),
                              child: CircleAvatar(
                                radius: avatarRadius,
                                backgroundImage: const NetworkImage(
                                  'https://i.pravatar.cc/300?img=5',
                                ),
                              ),
                            ),
                            // small camera icon overlapping avatar
                            Positioned(child: SizedBox.shrink()),
                          ],
                        ),
                      ),
                      // small camera icon on avatar (absolute position)
                      Positioned(
                        top: headerHeight - avatarRadius + avatarRadius * 1.5,
                        left: sw * 0.5 + avatarRadius * 0.4,
                        child: GestureDetector(
                          onTap: () {
                            // pick image
                          },
                          child: Container(
                            width: sw * 0.09,
                            height: sw * 0.09,
                            decoration: BoxDecoration(
                              color: Colors.white,
                              shape: BoxShape.circle,
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withOpacity(0.12),
                                  blurRadius: 6,
                                ),
                              ],
                            ),
                            child: Icon(
                              Icons.camera_alt,
                              color: const Color(0xFF2E7D32),
                              size: sw * 0.05,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),

                  // Spacing below avatar
                  SizedBox(height: avatarRadius * 0.9),

                  // Content cards
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: sw * 0.055),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SizedBox(height: sh * 0.02),
                        Text(
                          'Personal information',
                          style: TextStyle(
                            fontSize: sw * 0.045,
                            fontWeight: FontWeight.w700,
                            color: Colors.grey.shade800,
                          ),
                        ),
                        SizedBox(height: sh * 0.02),

                        // Name Card
                        _infoCard(
                          sw,
                          cardRadius,
                          label: 'Name',
                          valueWidget: Text(name, style: valueStyle),
                          onEditTap: () {
                            // open edit dialog
                          },
                        ),
                        SizedBox(height: sh * 0.012),

                        // Contact Number Card
                        _infoCard(
                          sw,
                          cardRadius,
                          label: 'Contact Number',
                          valueWidget: Text(phone, style: valueStyle),
                          onEditTap: () {
                            // edit phone
                          },
                        ),
                        SizedBox(height: sh * 0.012),

                        // DOB Card
                        _infoCard(
                          sw,
                          cardRadius,
                          label: 'Date of birth',
                          valueWidget: Text(dob, style: valueStyle),
                          onEditTap: () {
                            // pick date
                          },
                        ),
                        SizedBox(height: sh * 0.012),

                        // Email Card
                        _infoCard(
                          sw,
                          cardRadius,
                          label: 'Email',
                          valueWidget: Text(email, style: valueStyle),
                          onEditTap: null, // maybe not editable
                        ),
                        SizedBox(height: sh * 0.012),

                        // Work Experience card (bigger)
                        _infoCard(
                          sw,
                          cardRadius,
                          label: 'Work Experience',
                          valueWidget: Text(
                            workExperience.isEmpty ? '' : workExperience,
                            style: valueStyle.copyWith(fontSize: sw * 0.038),
                          ),
                          minHeight: sh * 0.08,
                          onEditTap: () {
                            // edit work experience
                          },
                        ),

                        SizedBox(height: sh * 0.02),

                        // Continue Button
                        SizedBox(
                          width: double.infinity,
                          height: sh * 0.07,
                          /*child: ElevatedButton(
                            onPressed: () {
                              // continue action
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color(0xFF2E7D32),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                              elevation: 4,
                              textStyle: TextStyle(
                                fontSize: sw * 0.045,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            child: const Text('Continue',
                             style: TextStyle(
                              color: Colors.white,
                             ),),
                          ),*/
                          child: CustomButton(
                            text: "Click Me",
                            onPressed: () {
                              /*ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  content: Text("Button Pressed!"),
                                ),
                              );*/
                              print("Button Clicked");
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => ProfileScreenLogout(),
                                ),
                              );
                            },
                            //backgroundColor: Colors.blue, // চাইলে রঙ পাল্টাও
                            backgroundColor: Color(0xFF2E7D32),
                            textColor: Colors.white,
                            fontSize: 18,
                            borderRadius: 20,
                          ),
                        ),

                        SizedBox(height: sh * 0.06),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // helper for info row card
  Widget _infoCard(
    double sw,
    double radius, {
    required String label,
    required Widget valueWidget,
    double? minHeight,
    VoidCallback? onEditTap,
  }) {
    return Container(
      constraints: BoxConstraints(minHeight: minHeight ?? 56),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(radius),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.03),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      padding: EdgeInsets.symmetric(vertical: 12, horizontal: sw * 0.04),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          // left label + value
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: TextStyle(
                    fontSize: sw * 0.032,
                    color: const Color(0xFF2E7D32),
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 6),
                valueWidget,
              ],
            ),
          ),

          // edit icon if provided
          if (onEditTap != null)
            GestureDetector(
              onTap: onEditTap,
              child: Container(
                padding: EdgeInsets.all(sw * 0.02),
                decoration: BoxDecoration(
                  color: Colors.green.shade50,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(
                  Icons.edit,
                  color: const Color(0xFF2E7D32),
                  size: sw * 0.05,
                ),
              ),
            ),
        ],
      ),
    );
  }
}
