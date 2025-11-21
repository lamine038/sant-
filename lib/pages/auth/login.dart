import 'package:esante/pages/main_navigation.dart';
import 'package:flutter/material.dart';
import 'package:esante/pages/scan_qr_page.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  String selectedLang = "Français";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.only(left: 1,right: 1),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const SizedBox(height: 30),
                // LOGO
                Image.asset(
                  "assets/images/logo.png",
                  width: 140,
                  fit: BoxFit.contain,
                ),
                const SizedBox(height: 10),
                // TEXTE
                const Text(
                  "Accédez à votre carnet de santé",
                  style: TextStyle(
                    fontSize: 18,
                    fontFamily: 'Inter',
                    fontWeight: FontWeight.w400,
                    color: Colors.black87,
                  ),
                  textAlign: TextAlign.center,
                ),

                const SizedBox(height: 25),

                // IMAGE DE SCAN QR
                QrImage,
                const SizedBox(height: 30),

                // BOUTON SCANNER QR CODE
                Container(
                  margin: const EdgeInsets.symmetric(horizontal: 30),
                  width: double.infinity,
                  child: ElevatedButton.icon(
                    onPressed: () async {
                      // Ouvre la page de scan
                      final result = await Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const ScanQrPage(),
                        ),
                      );

                      if (!mounted) return;

                      if (result != null) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text('QR scanné: $result'),
                          ),
                        );
                      }
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF0A7A33),
                      padding: const EdgeInsets.symmetric(
                        vertical: 15, horizontal: 20),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    icon: const Icon(Icons.qr_code_scanner, size: 24,color: Colors.white,),
                    label: const Text(
                      "Scanner le QR Code",
                      style: TextStyle(fontSize: 18,fontFamily: 'Inter',fontWeight: FontWeight.w600, color: Colors.white),
                    ),
                  ),
                ),

                const SizedBox(height: 20),

                // DROPDOWN LANGUE
                Container(
                  margin: const EdgeInsets.symmetric(horizontal: 30),
                  padding: const EdgeInsets.symmetric(horizontal: 15),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(color: Colors.grey),
                  ),
                  child: DropdownButton<String>(
                    value: selectedLang,
                    isExpanded: true,
                    underline: Container(),
                    items: const [
                      DropdownMenuItem(
                        value: "Français",
                        child: Text("Changer de langue: Français",style: TextStyle(fontFamily: 'Inter',fontWeight: FontWeight.w500),),
                      ),
                      DropdownMenuItem(
                        value: "Wolof",
                        child: Text("Changer de langue: Wolof",style: TextStyle(fontFamily: 'Inter',fontWeight: FontWeight.w500),),
                      ),
                      DropdownMenuItem(
                        value: "Anglais",
                        child: Text("Changer de langue: Anglais",style: TextStyle(fontFamily: 'Inter',fontWeight: FontWeight.w500),),
                      ),
                    ],
                    onChanged: (value) {
                      setState(() {
                        selectedLang = value!;
                      });
                    },
                  ),
                ),

                const SizedBox(height: 40),
                ElevatedButton(
                  onPressed: () {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(builder: (context) => const MainNavigation()),
                    );
                  },
                  child: const Text("Aller vers la page"),
                )

              ],
            ),
          ),
        ),
      ),
    );
  }
}

Widget QrImage =  Container(
  height: 300,
  margin: const EdgeInsets.symmetric(horizontal: 25),
  decoration: BoxDecoration(
    border: Border.all(
      color: const Color(0xFF0A7A33),
      width: 2,
    ),
    borderRadius: BorderRadius.circular(12),
  ),
  child: ClipRRect(
    borderRadius: BorderRadius.circular(10),
    child: Image.asset(
      "assets/images/qr.png",
      height: 200,
      width: double.infinity,
      fit: BoxFit.cover,
    ),
  ),
);

