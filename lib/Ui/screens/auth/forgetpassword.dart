import 'package:flutter/material.dart';
import 'package:zestics/Ui/style/colors.dart';

class Forgotpassword extends StatefulWidget {
  const Forgotpassword({super.key});

  @override
  State<Forgotpassword> createState() => _ForgotpasswordState();
}

class _ForgotpasswordState extends State<Forgotpassword> {
  TextEditingController forgotpass = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Padding(padding: EdgeInsets.all(20),
            child: TextField(
              controller: forgotpass,
              decoration: InputDecoration(
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                  borderSide: BorderSide(color: primaryButtonColor, width: 2),
                ),
                hintText: "Email",
                prefixIcon: Icon(Icons.email),
              ),
            ),),
            SizedBox(height: 30),
            InkWell(
              onTap: () {
              },
              child: Container(
                width: 100,
                height: 50,
                decoration: BoxDecoration(
                  color: primaryButtonColor,
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Center(
                  child: Text("Get", style: TextStyle(fontSize: 21)),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
