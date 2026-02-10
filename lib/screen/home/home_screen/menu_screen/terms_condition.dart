import 'package:flutter/material.dart';

import '../../../../config/app_color.dart';

class TermsConditionScreen extends StatelessWidget {
  const TermsConditionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    const Color backgroundDark = Color(0xFF1B1B1B);
    const Color primaryMagenta = Color(0xFF81005B);
    return Scaffold(
      backgroundColor: backgroundDark,
      appBar: AppBar(
        centerTitle: true,
        flexibleSpace: Container(
          decoration: const BoxDecoration(gradient: BrandGradient.luxury),
        ),
        title: const Text(
          "Terms & Condition",
          style: TextStyle(
              color: AppColor.lightGold,
              fontWeight: FontWeight.bold,
              fontSize: 18,
              letterSpacing: 1.2
          ),
        ),
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, color: AppColor.lightGold, size: 20),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Column(
        children: [
          Expanded(
            child: Container(
              margin: const EdgeInsets.all(20),
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.05),
                borderRadius: BorderRadius.circular(25),
                border: Border.all(color: Colors.white.withValues(alpha: 0.1)),
              ),
              child: SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildSectionHeader("NJU ACADEMIC REGULATIONS"),
                    const SizedBox(height: 20),

                    _buildContentSection(
                        "1. Admissions & Qualifications",
                        "• Age: 18-30 (Undergraduate), Under 40 (Postgraduate).\n"
                            "• Status: Non-Chinese citizens with a valid foreign passport and good health.\n"
                            "• Entrance Test: A CSCA online test (Math, Physics, Chemistry) is mandatory for undergraduates."
                    ),

                    _buildContentSection(
                        "2. Language Proficiency",
                        "• Chinese-taught: HSK Level 5 (Score 180 or above) is required.\n"
                            "• English-taught: IELTS (6.0+) or TOEFL iBT (90+) is generally preferred."
                    ),



                    _buildContentSection(
                        "3. Attendance & Discipline Rules",
                        "• Truancy Monitoring: 30 hours (Warning), 50 hours (Record of Offense), 60 hours (Strict Surveillance).\n"
                            "• Dual Status: Students may not pursue degrees at other institutions simultaneously.\n"
                            "• Scholarship Rules: Recipients must pass annual assessments (March-May) and cannot transfer universities."
                    ),



                    _buildContentSection(
                        "4. Visa & Registration",
                        "• Visa: X1 Visa is required via Admission Notice and JW202 form.\n"
                            "• Registration: On-site registration and a medical exam for the Residence Permit are compulsory."
                    ),
                  ],
                ),
              ),
            ),
          ),
          _buildAcceptButton(context, primaryMagenta),
          const SizedBox(height: 30),
        ],
      ),
    );
  }

  Widget _buildSectionHeader(String title) {
    return Text(
      title,
      style: const TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.w900, letterSpacing: 1),
    );
  }

  Widget _buildContentSection(String title, String body) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 25),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: const TextStyle(color: Color(0xFFFF005C), fontSize: 16, fontWeight: FontWeight.bold)),
          const SizedBox(height: 10),
          Text(body, style: TextStyle(color: Colors.white.withValues(alpha: 0.7), fontSize: 14, height: 1.6)),
        ],
      ),
    );
  }

  Widget _buildAcceptButton(BuildContext context, Color primaryColor) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Container(
        width: double.infinity,
        height: 55,
        decoration: BoxDecoration(
          gradient: const LinearGradient(colors: [Color(0xFF8B2682), Color(0xFF81005B), Color(0xFFFF005C)]),
          borderRadius: BorderRadius.circular(15),
          boxShadow: [
            BoxShadow(color: primaryColor.withValues(alpha: 0.3), blurRadius: 15, offset: const Offset(0, 8))
          ],
        ),
        child: ElevatedButton(
          onPressed: () => Navigator.pop(context),
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.transparent,
            shadowColor: Colors.transparent,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
          ),
          child: const Text("Accept and Continue", style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
        ),
      ),
    );
  }
}