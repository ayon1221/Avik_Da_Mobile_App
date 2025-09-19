// lib/main.dart
import 'dart:async';
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

/// Extended Patient model with address & phone (nullable for safety)
class Patient {
  final String name;
  final int age;
  final String bedNo;
  final String? address;
  final String? phone;
  final String? whatsappNo;

  Patient({
    required this.name,
    required this.age,
    required this.bedNo,
    this.address,
    this.phone,
    this.whatsappNo,
  });
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Patient Dashboard',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primaryColor: const Color(0xFF2E7D32),
        scaffoldBackgroundColor: Colors.white,
      ),
      home: const PatientDashboardScreen(),
    );
  }
}

class PatientDashboardScreen extends StatefulWidget {
  const PatientDashboardScreen({super.key});

  @override
  State<PatientDashboardScreen> createState() => _PatientDashboardScreenState();
}

class _PatientDashboardScreenState extends State<PatientDashboardScreen> {
  int _selectedIndex = 1; // bottom nav index
  String _searchText = '';
  String _selectedRank = 'Rank 1';

  // Simulated server data (in real app call API)
  Future<List<Patient>> fetchPatientsFromApi() async {
    await Future.delayed(const Duration(milliseconds: 700));
    return [
      Patient(
        name: 'Pranab Kumar Tiwari',
        age: 28,
        bedNo: '105 B',
        address: 'Kolkata, West Bengal',
        phone: '+91 9876543210',
        whatsappNo: '+91 8334843632',
      ),
      Patient(
        name: 'Biresh Saha',
        age: 28,
        bedNo: '108 A',
        address: 'Howrah, West Bengal',
        phone: '+91 9123456789',
        whatsappNo: '+91 9334843632',
      ),
      Patient(
        name: 'Rajat Roy',
        age: 28,
        bedNo: '1087 C',
        // এইজন্য safe printing দরকার, phone না দিলে null হতে পারে
      ),
    ];
  }

  late Future<List<Patient>> _futurePatients;

  @override
  void initState() {
    super.initState();
    _futurePatients = fetchPatientsFromApi();
  }

  void _onAddPatient() {
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text('Add patient pressed')));
  }

  List<Widget> _rankButtons(double fontSize) {
    /*final ranks = ['Rank 1', 'Rank 2', 'Rank 3'];
    return ranks.map((r) {
      final bool selected = _selectedRank == r;
      return GestureDetector(
        onTap: () {
          setState(() {
            _selectedRank = r;
          });
        },
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 18),
          margin: const EdgeInsets.only(right: 10),
          decoration: BoxDecoration(
            color: selected ? const Color(0xFF2E7D32) : Colors.grey.shade400,
            borderRadius: BorderRadius.circular(8),
          ),
          child: Text(
            r,
            style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.w600,
              fontSize: fontSize,
            ),
          ),
        ),
      );
    }).toList();*/



    final ranks = [
      'Rank 1',
      Image.asset('assets/images/bothArrowImage.png', width: 25, height: 25),
      'Rank 2',
      Image.asset('assets/images/bothArrowImage.png', width: 25, height: 25),
      'Rank 3',
    ];

    return ranks.map((item) {
    if (item is String) {
      final bool selected = _selectedRank == item;
      return GestureDetector(
        onTap: () {
          setState(() {
            _selectedRank = item;
          });
        },
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 18),
          margin: const EdgeInsets.only(right: 10),
          decoration: BoxDecoration(
            color: selected ? const Color(0xFF2E7D32) : Colors.grey.shade400,
            borderRadius: BorderRadius.circular(8),
          ),
          child: Text(
            item,
            style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.w600,
              fontSize: fontSize,
            ),
          ),
        ),
      );
    } else if (item is Widget) {
      // যদি এটা image হয়
      return item;
    } else {
      return const SizedBox();
    }
  }).toList();



  
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final sw = size.width;
    final sh = size.height;

    final titleFont = sw * 0.045;
    final searchFont = sw * 0.04;
    final cardTitleFont = sw * 0.045;
    final cardSubFont = sw * 0.038;

    return Scaffold(
      // 🚀 Home screen এ আর back arrow নেই
      /*
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.transparent,
        toolbarHeight: sh * 0.08,
        titleSpacing: 0,
        title: Padding(
          padding: EdgeInsets.only(left: sw * 0.02),
          child: Row(
            children: [
              CircleAvatar(
                radius: sw * 0.06,
                backgroundImage: const NetworkImage(
                  'https://i.pravatar.cc/150?img=12',
                ),
              ),
              SizedBox(width: sw * 0.03),
              Expanded(
                child: Text(
                  'Hi, Avik Bandhopadhyay',
                  style: TextStyle(
                    color: const Color(0xFF2E7D32),
                    fontWeight: FontWeight.w700,
                    fontSize: titleFont,
                  ),
                ),
              ),
              IconButton(
                onPressed: () {},
                icon: Icon(Icons.tune, color: const Color(0xFF2E7D32), size: sw * 0.07),
              ),
            ],
          ),
        ),
      ),
      */
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.transparent,
        toolbarHeight: sh * 0.08,
        titleSpacing: 0,
        leading: IconButton(
          // 👈 এখানে যোগ করা হলো
          icon: const Icon(Icons.arrow_back, color: Color(0xFF2E7D32)),
          onPressed: () {
            Navigator.pop(context); // আগের পেজে ফেরা
          },
        ),
        title: Padding(
          padding: EdgeInsets.only(left: sw * 0.02),
          child: Row(
            children: [
              CircleAvatar(
                radius: sw * 0.06,
                backgroundImage: const NetworkImage(
                  'https://i.pravatar.cc/150?img=12',
                ), // replace with assets if available
              ),
              SizedBox(width: sw * 0.03),
              Expanded(
                child: Text(
                  'Hi, Avik Bandhopadhyay',
                  style: TextStyle(
                    color: const Color(0xFF2E7D32),
                    fontWeight: FontWeight.w700,
                    fontSize: titleFont,
                  ),
                ),
              ),
              IconButton(
                onPressed: () {
                  // search icon action
                },
                icon: Icon(
                  Icons.tune,
                  color: const Color(0xFF2E7D32),
                  size: sw * 0.07,
                ),
              ),
            ],
          ),
        ),
      ),

      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: sw * 0.05),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Search
              TextField(
                onChanged: (v) => setState(() => _searchText = v.trim()),
                style: TextStyle(fontSize: searchFont),
                decoration: InputDecoration(
                  prefixIcon: Icon(
                    Icons.search,
                    color: const Color(0xFF2E7D32),
                  ),
                  hintText: 'Search For Patients',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
              ),
              SizedBox(height: sh * 0.02),

              // Rank Buttons
              Row(children: _rankButtons(sw * 0.038)),
              SizedBox(height: sh * 0.02),

              // Patients List
              Expanded(
                child: FutureBuilder<List<Patient>>(
                  future: _futurePatients,
                  builder: (context, snapshot) {
                    if (snapshot.connectionState == ConnectionState.waiting) {
                      return const Center(child: CircularProgressIndicator());
                    } else if (snapshot.hasError) {
                      return Center(child: Text('Error: ${snapshot.error}'));
                    } else {
                      final all = snapshot.data ?? [];
                      final list = _searchText.isEmpty
                          ? all
                          : all
                                .where(
                                  (p) =>
                                      p.name.toLowerCase().contains(
                                        _searchText.toLowerCase(),
                                      ) ||
                                      p.bedNo.toLowerCase().contains(
                                        _searchText.toLowerCase(),
                                      ),
                                )
                                .toList();

                      if (list.isEmpty)
                        return const Center(child: Text('No patients found'));

                      return ListView.separated(
                        itemCount: list.length,
                        separatorBuilder: (_, __) =>
                            SizedBox(height: sh * 0.02),
                        itemBuilder: (context, index) {
                          final p = list[index];
                          return Container(
                            decoration: BoxDecoration(
                              color: Colors.green.shade100,
                              borderRadius: BorderRadius.circular(12),
                            ),
                            padding: EdgeInsets.symmetric(
                              vertical: sh * 0.02,
                              horizontal: sw * 0.05,
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  p.name,
                                  style: TextStyle(
                                    fontSize: cardTitleFont,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.black87,
                                  ),
                                ),
                                SizedBox(height: sh * 0.008),
                                Text(
                                  'Age : ${p.age}',
                                  style: TextStyle(
                                    fontSize: cardSubFont,
                                    color: Colors.grey.shade800,
                                  ),
                                ),
                                SizedBox(height: sh * 0.006),
                                Text(
                                  'Bed No : ${p.bedNo}',
                                  style: TextStyle(
                                    fontSize: cardSubFont,
                                    color: Colors.grey.shade800,
                                  ),
                                ),

                                // Rank 2 তে extra details
                                if (_selectedRank == 'Rank 2') ...[
                                  SizedBox(height: sh * 0.006),
                                  Text(
                                    'Address : ${p.address ?? "N/A"}',
                                    style: TextStyle(
                                      fontSize: cardSubFont,
                                      color: Colors.grey.shade800,
                                    ),
                                  ),
                                  SizedBox(height: sh * 0.006),
                                  Text(
                                    'Phone : ${p.phone ?? "N/A"}',
                                    style: TextStyle(
                                      fontSize: cardSubFont,
                                      color: Colors.grey.shade800,
                                    ),
                                  ),
                                ],
                                // Rank 3 তে extra details
                                if (_selectedRank == 'Rank 3') ...[
                                  SizedBox(height: sh * 0.006),
                                  Text(
                                    'Address : ${p.address ?? "N/A"}',
                                    style: TextStyle(
                                      fontSize: cardSubFont,
                                      color: Colors.grey.shade800,
                                    ),
                                  ),
                                  SizedBox(height: sh * 0.006),
                                  Text('Phone : ${p.phone ?? "N/A"}',
                                  style: TextStyle(
                                      fontSize: cardSubFont,
                                      color: Colors.grey.shade800,
                                    ),
                                  ),
                                  SizedBox(height: sh * 0.006),
                                  Text('WhatsApp : ${p.whatsappNo ?? "N/A"}',
                                  style: TextStyle(
                                      fontSize: cardSubFont,
                                      color: Colors.grey.shade800,
                                    ),
                                  ),
                                ],
                              ],
                            ),
                          );
                        },
                      );
                    }
                  },
                ),
              ),
            ],
          ),
        ),
      ),

      floatingActionButton: FloatingActionButton(
        onPressed: _onAddPatient,
        backgroundColor: const Color(0xFF2E7D32),
        child: const Icon(Icons.add, color: Colors.white),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(50.0),
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: (i) => setState(() => _selectedIndex = i),
        selectedItemColor: const Color(0xFF2E7D32),
        unselectedItemColor: Colors.grey,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.group), label: 'Patients'),
          BottomNavigationBarItem(
            icon: Icon(Icons.notifications),
            label: 'Alerts',
          ),
        ],
      ),
    );
  }
}
