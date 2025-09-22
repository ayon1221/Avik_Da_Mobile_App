// lib/main.dart
import 'package:flutter/material.dart';
/*
void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Profile Demo',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primaryColor: const Color(0xFF2E7D32),
        scaffoldBackgroundColor: Colors.white,
      ),
      home: const ProfileScreenLogout(),
    );
  }
}*/

class ProfileScreenLogout extends StatefulWidget {
  const ProfileScreenLogout({super.key});
  @override
  State<ProfileScreenLogout> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreenLogout> {
  // sample values (would come from API in real app)
  String name = 'Avik Bandhopadhyay';
  String phone = '+91 1234567890';
  String dob = 'DD MM YYYY';
  String email = 'abhikbandhopadhyay@gmail.com';
  String workExperience = '';

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final sw = size.width;
    final sh = size.height;

    final headerHeight = sh * 0.22;
    final avatarRadius = sw * 0.12;
    final cardRadius = 14.0;

    final labelStyle = TextStyle(
      fontSize: sw * 0.032,
      color: const Color(0xFF2E7D32),
      fontWeight: FontWeight.w600,
    );
    final valueStyle = TextStyle(
      fontSize: sw * 0.04,
      color: Colors.grey.shade900,
      fontWeight: FontWeight.w600,
    );

    return Scaffold(
      body: Stack(
        children: [
          // gradient background under content
          Positioned.fill(
            top: headerHeight + avatarRadius * 0.45,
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

          SafeArea(
            child: SingleChildScrollView(
              padding: EdgeInsets.only(bottom: sh * 0.06),
              child: Column(
                children: [
                  // Header area with green curved shape and icons
                  Stack(
                    clipBehavior: Clip.none,
                    children: [
                      Container(
                        height: headerHeight,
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
                                icon: const Icon(Icons.arrow_back, color: Colors.white),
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
                                onPressed: () => _showLogoutSheet(context, sw, sh),
                                icon: const Icon(Icons.logout, color: Colors.white),
                              ),
                            ],
                          ),
                        ),
                      ),

                      // Avatar overlapping the header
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
                          ],
                        ),
                      ),

                      // Camera small button on avatar
                      Positioned(
                        top: headerHeight - avatarRadius + avatarRadius * 1.5,
                        left: sw * 0.5 + avatarRadius * 0.5,
                        child: GestureDetector(
                          onTap: () {
                            // pick image handler
                            ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(content: Text('Pick image tapped')));
                          },
                          child: Container(
                            width: sw * 0.09,
                            height: sw * 0.09,
                            decoration: BoxDecoration(
                              color: Colors.white,
                              shape: BoxShape.circle,
                              boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.12), blurRadius: 6)],
                            ),
                            child: Icon(Icons.camera_alt, color: const Color(0xFF2E7D32), size: sw * 0.05),
                          ),
                        ),
                      ),
                    ],
                  ),

                  SizedBox(height: avatarRadius * 0.95),

                  // content cards
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: sw * 0.055),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Personal information',
                          style: TextStyle(
                            fontSize: sw * 0.045,
                            fontWeight: FontWeight.w700,
                            color: Colors.grey.shade800,
                          ),
                        ),
                        SizedBox(height: sh * 0.02),

                        _infoCard(
                          sw,
                          cardRadius,
                          label: 'Name',
                          valueWidget: Text(name, style: valueStyle),
                          onEditTap: () => _showEditDialog(context, 'Name', name, (v) => setState(() => name = v)),
                        ),
                        SizedBox(height: sh * 0.012),

                        _infoCard(
                          sw,
                          cardRadius,
                          label: 'Contact Number',
                          valueWidget: Text(phone, style: valueStyle),
                          onEditTap: () => _showEditDialog(context, 'Contact Number', phone, (v) => setState(() => phone = v)),
                        ),
                        SizedBox(height: sh * 0.012),

                        _infoCard(
                          sw,
                          cardRadius,
                          label: 'Date of birth',
                          valueWidget: Text(dob, style: valueStyle),
                          onEditTap: () => _showEditDialog(context, 'Date of birth', dob, (v) => setState(() => dob = v)),
                        ),
                        SizedBox(height: sh * 0.012),

                        _infoCard(
                          sw,
                          cardRadius,
                          label: 'Email',
                          valueWidget: Text(email, style: valueStyle),
                          onEditTap: () => _showEditDialog(context, 'Email', email, (v) => setState(() => email = v)),
                        ),
                        SizedBox(height: sh * 0.012),

                        _infoCard(
                          sw,
                          cardRadius,
                          label: 'Work Experience',
                          valueWidget: Text(workExperience.isEmpty ? '' : workExperience, style: valueStyle.copyWith(fontSize: sw * 0.038)),
                          minHeight: sh * 0.08,
                          onEditTap: () => _showEditDialog(context, 'Work Experience', workExperience, (v) => setState(() => workExperience = v)),
                        ),

                        SizedBox(height: sh * 0.03),

                        SizedBox(
                          width: double.infinity,
                          height: sh * 0.07,
                          child: ElevatedButton(
                            onPressed: () {
                              ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Continue tapped')));
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color(0xFF2E7D32),
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                              elevation: 4,
                              textStyle: TextStyle(fontSize: sw * 0.045, fontWeight: FontWeight.w600),
                            ),
                            child: const Text('Continue', style: TextStyle(color: Colors.white)),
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

  // info card helper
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
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.03), blurRadius: 8, offset: const Offset(0, 4))],
      ),
      padding: EdgeInsets.symmetric(vertical: 12, horizontal: sw * 0.04),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Expanded(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(label, style: TextStyle(fontSize: sw * 0.032, color: const Color(0xFF2E7D32), fontWeight: FontWeight.w600)),
              const SizedBox(height: 6),
              valueWidget,
            ]),
          ),
          if (onEditTap != null)
            GestureDetector(
              onTap: onEditTap,
              child: Container(
                padding: EdgeInsets.all(sw * 0.02),
                decoration: BoxDecoration(color: Colors.green.shade50, borderRadius: BorderRadius.circular(8)),
                child: Icon(Icons.edit, color: const Color(0xFF2E7D32), size: sw * 0.05),
              ),
            ),
        ],
      ),
    );
  }

  // edit dialog
  void _showEditDialog(BuildContext ctx, String title, String currentValue, ValueChanged<String> onSave) {
    final TextEditingController ctrl = TextEditingController(text: currentValue);
    showDialog(
      context: ctx,
      builder: (_) => AlertDialog(
        title: Text('Edit $title'),
        content: TextField(controller: ctrl, decoration: InputDecoration(hintText: title)),
        actions: [
          TextButton(onPressed: () => Navigator.of(ctx).pop(), child: const Text('Cancel')),
          ElevatedButton(onPressed: () {
            onSave(ctrl.text.trim());
            Navigator.of(ctx).pop();
          }, style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF2E7D32)), child: const Text('Save')),
        ],
      ),
    );
  }

  // logout confirmation bottom sheet (design like your image)
  /*void _showLogoutSheet(BuildContext ctx, double sw, double sh) {
    showModalBottomSheet(
      context: ctx,
      backgroundColor: Colors.transparent,
      barrierColor: Colors.black38,
      builder: (_) {
        return Container(
          height: sh * 0.28,
          margin: EdgeInsets.only(left: sw * 0.03, right: sw * 0.03, bottom: sh * 0.03),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
          ),
          child: Column(
            children: [
              SizedBox(height: sh * 0.02),
              Container(
                width: sw * 0.14,
                height: sw * 0.14,
                decoration: BoxDecoration(
                  color: Colors.grey.shade100,
                  shape: BoxShape.circle,
                ),
                child: Icon(Icons.logout, size: sw * 0.07, color: Colors.grey.shade700),
              ),
              SizedBox(height: sh * 0.02),
              Text('Are You Sure You Want To Logout', style: TextStyle(fontSize: sw * 0.042, fontWeight: FontWeight.w600)),
              const Spacer(),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: sw * 0.035, vertical: sh * 0.02),
                child: Row(
                  children: [
                    Expanded(
                      child: ElevatedButton(
                        onPressed: () {
                          Navigator.of(ctx).pop(); // close sheet
                          // perform logout action — example:
                          ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Logged out')));
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF2E7D32),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                          padding: EdgeInsets.symmetric(vertical: sh * 0.02),
                        ),
                        child: const Text('Yes'),
                      ),
                    ),
                    SizedBox(width: sw * 0.03),
                    Expanded(
                      child: ElevatedButton(
                        onPressed: () => Navigator.of(ctx).pop(),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.black,
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                          padding: EdgeInsets.symmetric(vertical: sh * 0.02),
                        ),
                        child: const Text('No'),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }*/



    // logout confirmation bottom sheet (with rotated icon + yes/no buttons)
  void _showLogoutSheet(BuildContext ctx, double sw, double sh) {
    showModalBottomSheet(
      context: ctx,
      backgroundColor: Colors.transparent,
      barrierColor: Colors.black38,
      builder: (_) {
        return Container(
          height: sh * 0.28,
          margin: EdgeInsets.only(left: sw * 0.03, right: sw * 0.03, bottom: sh * 0.03),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
          ),
          child: Column(
            children: [
              SizedBox(height: sh * 0.02),
              // 🔹 Rotated logout icon
              Container(
                width: sw * 0.14,
                height: sw * 0.14,
                decoration: BoxDecoration(
                  color: Colors.grey.shade100,
                  shape: BoxShape.circle,
                ),
                child: Transform.rotate(
                  angle: 3.14, // π radians = 180 degrees
                  child: Icon(Icons.logout, size: sw * 0.07, color: Colors.grey.shade700),
                ),
              ),
              SizedBox(height: sh * 0.02),
              Text(
                'Are You Sure You Want To Logout',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: sw * 0.042, fontWeight: FontWeight.w600),
              ),
              const Spacer(),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: sw * 0.035, vertical: sh * 0.02),
                child: Row(
                  children: [
                    // ✅ Yes Button
                    Expanded(
                      child: ElevatedButton(
                        onPressed: () {
                          Navigator.of(ctx).pop(); // close sheet
                          // perform logout action
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(content: Text('Logged out')),
                          );
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF2E7D32),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                          padding: EdgeInsets.symmetric(vertical: sh * 0.02),
                        ),
                        child: const Text('Yes'),
                      ),
                    ),
                    SizedBox(width: sw * 0.03),
                    // ❌ No Button
                    Expanded(
                      child: ElevatedButton(
                        onPressed: () => Navigator.of(ctx).pop(),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.black,
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                          padding: EdgeInsets.symmetric(vertical: sh * 0.02),
                        ),
                        child: const Text('No'),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }

}
