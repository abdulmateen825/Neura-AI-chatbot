import 'package:flutter/material.dart';
import 'package:flutter_application_2/services/chat_web.dart';
import 'package:flutter_application_2/theme/colors.dart';
import 'package:flutter_application_2/widgets/searchsection.dart';
import 'package:flutter_application_2/pages/imagegenerator.dart';

class Homepage extends StatefulWidget {
  const Homepage({super.key});

  @override
  State<Homepage> createState() => _HomepageState();
}

class _HomepageState extends State<Homepage> {
  String finalresponse = "";

  @override
  void initState() {
    super.initState();
    ChatWebService().connect();
  }

 @override
Widget build(BuildContext context) {
  return Scaffold(
    resizeToAvoidBottomInset: true, 
      child: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF0F2027), Color(0xFF203A43), Color(0xFF2C5364)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 40),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header / Title
              
              const SizedBox(height: 30),

             
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.08),
                  borderRadius: BorderRadius.circular(24),
                  border: Border.all(color: Colors.white24),
                ),
                child: const Searchsection(),
              ),
              const SizedBox(height: 200),

              // Button
              Center(
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 40, vertical: 20),
                    backgroundColor: Colors.transparent,
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                  ).copyWith(
                    backgroundColor: MaterialStateProperty.resolveWith<Color>(
                        (Set<MaterialState> states) {
                      return Colors.white.withOpacity(0.2);
                    }),
                  ),
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (context) => Promp_screen()),
                    );
                  },
                  child: const Text(
                    "Generate Image ✨",
                    style: TextStyle(
                      fontSize: 18,
                      color: Colors.white,
                      letterSpacing: 1,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 40),

              // Footer
              Center(
                child: Wrap(
                  alignment: WrapAlignment.center,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  spacing: 20,
                  runSpacing: 10,
                  children: [
                    _footerItem("Pro"),
                    _footerItem("Enterprise"),
                    _footerItem("Store"),
                    _footerItem("Blog"),
                    _footerItem("Careers"),
                    _footerItem("English (EN)"),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              Center(
                child: Text(
                  "© 2025 NEURA. All rights reserved.",
                  style: TextStyle(
                    color: Colors.grey.shade400,
                    fontSize: 12,
                  ),
                ),
              )
            ],
          ),
        ),
      ),
    ),
  );
}


  Widget _footerItem(String title) {
    return GestureDetector(
      onTap: () {
        
      },
      child: Text(
        title,
        style: TextStyle(
          fontSize: 14,
          color: Colors.grey.shade300,
          fontWeight: FontWeight.w500,
          decoration: TextDecoration.underline,
        ),
      ),
    );
  }
}
