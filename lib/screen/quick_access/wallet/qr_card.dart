import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:school_app/extension/string_extension.dart';
import '../../../config/app_color.dart';


class MyQrScreen extends StatelessWidget {
  const MyQrScreen({super.key});

  @override
  Widget build(BuildContext context) {

    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, color: AppColor.lightGold, size: 20),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
            "My QR Code".tr,
          style: TextStyle(
            color: AppColor.lightGold,
            fontSize: 18,
            fontWeight: FontWeight.w900,
            letterSpacing: 1.5,
          ),
        ),
        centerTitle: true,
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: BoxDecoration(
          image: DecorationImage(
            image: const AssetImage("assets/image/img_bc.png"),
            fit: BoxFit.cover,
            colorFilter: ColorFilter.mode(
              Colors.black.withValues(alpha: 0.5),
              BlendMode.darken,
            ),
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              Expanded(
                child: Center(
                  child: SingleChildScrollView(
                    physics: const BouncingScrollPhysics(),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Container(
                          margin: const EdgeInsets.symmetric(horizontal: 40),
                          padding: const EdgeInsets.all(30),
                          decoration: BoxDecoration(
                            color: isDark ? const Color(0xFF1E1E1E) : Colors.white.withValues(alpha: 0.95),
                            borderRadius: BorderRadius.circular(30),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withValues(alpha: 0.3),
                                blurRadius: 20,
                                offset: const Offset(0, 10),
                              )
                            ],
                          ),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              const CircleAvatar(
                                radius: 35,
                                backgroundColor: AppColor.primaryColor,
                                child: CircleAvatar(
                                  radius: 32,
                                  backgroundImage: NetworkImage("https://scontent.fpnh19-1.fna.fbcdn.net/v/t39.30808-6/565256792_869820712368021_2775110481695495555_n.jpg?stp=dst-jpg_s206x206_tt6&_nc_cat=109&ccb=1-7&_nc_sid=fe5ecc&_nc_ohc=9N8jEe8PahYQ7kNvwFvGJmu&_nc_oc=Adkk_WpUkOWj4Ui2stlKEsmo-AWI4poyMWvl00h2xU2zyqQSQ9ixfBDB8PQIAvs63Jw&_nc_zt=23&_nc_ht=scontent.fpnh19-1.fna&_nc_gid=ICL-mFDs-VxBx_T4cz2KzQ&oh=00_AfsUOhmZW1QOS5m6UzpJJmuhetkfjl-x_KbIZE8hWRZ6pA&oe=69878FB5"),
                                ),
                              ),
                              const SizedBox(height: 12),
                              Text(
                                "何 文霖",
                                style: TextStyle(
                                  fontSize: 20,
                                  fontWeight: FontWeight.bold,
                                  color: isDark ? Colors.white : Colors.black,
                                ),
                              ),
                              const Text(
                                "ID: 007 276 457",
                                style: TextStyle(color: Colors.grey, fontSize: 14),
                              ),
                              const SizedBox(height: 25),
                              Container(
                                padding: const EdgeInsets.all(15),
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(20),
                                  border: Border.all(color: Colors.grey.shade200),
                                ),
                                child: Image.asset(
                                  "assets/image/qr_acc.png",
                                  width: 200,
                                  height: 200,
                                  fit: BoxFit.cover,
                                  errorBuilder: (context, error, stackTrace) => Container(
                                      width: 200, height: 200,
                                      color: Colors.grey[200],
                                      child: const Icon(Icons.qr_code_2, size: 100, color: Colors.grey)
                                  ),
                                ),
                              ),

                              const SizedBox(height: 25),
                           Text(
                                "Scan to pay or transfer money".tr,
                                textAlign: TextAlign.center,
                                style: TextStyle(color: Colors.grey, fontSize: 13),
                              ),
                            ],
                          ),
                        ),

                        const SizedBox(height: 40),

                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            _qrActionButton(Icons.file_download_outlined, "Save".tr, () {
                            }),
                            const SizedBox(width: 40),
                            _qrActionButton(Icons.share_outlined, "Share".tr, () {

                            }),
                            const SizedBox(width: 40),
                            _qrActionButton(Icons.copy_all_outlined, "Copy ID".tr, () {
                              Clipboard.setData(const ClipboardData(text: "007276457"));
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text("ID Copied to clipboard!".tr),
                                  behavior: SnackBarBehavior.floating,
                                  duration: Duration(seconds: 1),
                                ),
                              );
                            }),
                          ],
                        ),
                        const SizedBox(height: 30),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _qrActionButton(IconData icon, String label, VoidCallback onTap) {
    return Column(
      children: [
        InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(50),
          child: Container(
            padding: const EdgeInsets.all(15),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.15),
              shape: BoxShape.circle,
              border: Border.all(color: Colors.white.withValues(alpha: 0.3)),
            ),
            child: Icon(icon, color: Colors.white, size: 26),
          ),
        ),
        const SizedBox(height: 8),
        Text(
            label,
            style: const TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.w500)
        ),
      ],
    );
  }
}