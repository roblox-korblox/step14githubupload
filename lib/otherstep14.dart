import 'package:flutter/material.dart';

class OtherStep14 extends StatefulWidget {
  const OtherStep14({super.key});

  @override
  State<OtherStep14> createState() => _OtherStep14State();
}

class _OtherStep14State extends State<OtherStep14> {
  final nameC = TextEditingController();
  final emailC = TextEditingController();
  final ageC = TextEditingController();
  final passC = TextEditingController();

  String? nameErr;
  String? emailErr;
  String? ageErr;
  String? passErr;

  @override
  void dispose() {
    nameC.dispose();
    emailC.dispose();
    ageC.dispose();
    passC.dispose();
    super.dispose();
  }

  void submit() {
    final name = nameC.text.trim();
    final email = emailC.text.trim();
    final ageText = ageC.text.trim();
    final pass = passC.text;

    String? nErr;
    String? eErr;
    String? aErr;
    String? pErr;

    if (name.isEmpty) {
      nErr = "Name should be filled";
    } else if (name.length < 3) {
      nErr = "Name needs 3 characters";
    }

    if (email.isEmpty) {
      eErr = "Email needs to be filled!";
    } else if (!email.contains("@") || !email.contains(".")) {
      eErr = "Email format invalid";
    }

    final age = int.tryParse(ageText);
    if (ageText.isEmpty) {
      aErr = "Age should be filled";
    } else if (age == null) {
      aErr = "Age should be numbers";
    } else if (age < 10) {
      aErr = "Age minimum is 10";
    }

    if (pass.isEmpty) {
      pErr = "Password needs to be filled";
    } else if (pass.length < 6) {
      pErr = "Password minimum of 6 characters";
    }

    setState(() {
      nameErr = nErr;
      emailErr = eErr;
      ageErr = aErr;
      passErr = pErr;
    });

    final ok = nErr == null && eErr == null && aErr == null && pErr == null;
    if (ok) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("✅ Submitted!")),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF6F7FB),
      appBar: AppBar(
        title: const Text("Form using If-Else"),
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
        centerTitle: true,
      ),
      body: ListView(
        padding: const EdgeInsets.all(18),
        children: [
          const SizedBox(height: 6),
          const Text(
            "Validation Form using If-Else",
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 26),

          fieldLabel("Name"),
          const SizedBox(height: 8),
          TextField(
            controller: nameC,
            decoration: inputDeco("Enter name here", nameErr),
          ),

          const SizedBox(height: 20),

          fieldLabel("Email"),
          const SizedBox(height: 8),
          TextField(
            controller: emailC,
            keyboardType: TextInputType.emailAddress,
            decoration: inputDeco("Enter Email", emailErr),
          ),

          const SizedBox(height: 20),

          fieldLabel("Age"),
          const SizedBox(height: 8),
          TextField(
            controller: ageC,
            keyboardType: TextInputType.number,
            decoration: inputDeco("Enter age", ageErr),
          ),

          const SizedBox(height: 20),

          fieldLabel("Password"),
          const SizedBox(height: 8),
          TextField(
            controller: passC,
            obscureText: true,
            decoration: inputDeco("Enter ur passcode", passErr),
          ),

          const SizedBox(height: 26),

          SizedBox(
            height: 56,
            child: ElevatedButton(
              onPressed: submit,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.indigo,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
              child: const Text(
                "Submit",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget fieldLabel(String text) {
    return Text(
      text,
      style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
    );
  }

  InputDecoration inputDeco(String hint, String? err) {
    return InputDecoration(
      hintText: hint,
      errorText: err,
      filled: true,
      fillColor: Colors.white,
      contentPadding: const EdgeInsets.symmetric(horizontal: 18, vertical: 18),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: BorderSide(color: Colors.grey.shade300),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: const BorderSide(color: Colors.indigo, width: 2),
      ),
    );
  }
}
