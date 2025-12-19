import 'dart:async';
import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:gilar_taxi_app/components/button.dart';
import 'package:gilar_taxi_app/model/user.dart';
import 'package:gilar_taxi_app/screens/registration_done_screen.dart';
import 'package:gilar_taxi_app/services/user.dart';
import 'package:gilar_taxi_app/style/style.dart';

class PhoneOtpScreen extends StatefulWidget {
  final String verificationId;
  final String uid;
  String phone;

  PhoneOtpScreen({super.key, required this.verificationId, required this.uid, required this.phone});

  @override
  State<PhoneOtpScreen> createState() => _PhoneOtpScreenState();
}

class _PhoneOtpScreenState extends State<PhoneOtpScreen> {
  List<String> otp = ["", "", "", ""]; // 4 digit OTP
  int secondsRemaining = 50;
  bool enableResend = false;
  late Timer timer;

  @override
  void initState() {
    super.initState();
    startTimer();
  }

  @override
  void dispose() {
    timer.cancel();
    super.dispose();
  }

  void startTimer() {
    timer = Timer.periodic(const Duration(seconds: 1), (t) {
      if (secondsRemaining > 0) {
        setState(() {
          secondsRemaining--;
        });
      } else {
        setState(() {
          enableResend = true;
        });
        t.cancel();
      }
    });
  }

  void verifyOtp() async {
    String smsCode = otp.join();
    if (smsCode.length < 4) {
      ScaffoldMessenger.of(context)
          .showSnackBar(const SnackBar(content: Text("Enter full OTP")));
      return;
    }

    try {
      PhoneAuthCredential credential = PhoneAuthProvider.credential(
        verificationId: widget.verificationId,
        smsCode: smsCode,
      );

      await FirebaseAuth.instance.signInWithCredential(credential);
      await UserServices().updateUserPhone(UserModel(
        docId: widget.uid,
        phone: widget.phone,
        createdAt: DateTime.now().millisecondsSinceEpoch,
      )).then((val) {
          Navigator.push(context, MaterialPageRoute(
          builder: (context) => const DoneScreen()));
        // Handle success if needed
      }).catchError((error) {
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text(error.toString())));
});    // TODO: Navigate to Home or Next Screen
    } catch (e) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(e.toString())));
    }
  }

  void resendCode() {
    // TODO: Call your resend OTP function here
    setState(() {
      secondsRemaining = 50;
      enableResend = false;
    });
    startTimer();
  }

  Widget buildOtpBox(int index) {
    return SizedBox(
      width: 60,
      height: 60,
      child: TextField(
        onChanged: (value) {
          if (value.isNotEmpty && index < 3) {
            FocusScope.of(context).nextFocus();
          }
          otp[index] = value;
        },
        textAlign: TextAlign.center,
        keyboardType: TextInputType.number,
        maxLength: 1,
        decoration: InputDecoration(
          counterText: "",
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: const BackButton(color: Colors.black),
      ),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Image.asset("assets/images/logo.png", height: 60),
            const SizedBox(height: 10),
            Text("Be your own CONCIERGE.",
                style: AppTextStyles.Title.copyWith(
                  fontSize: 16,
                  color: Colors.black,
                )),
            const SizedBox(height: 40),
            Text(
              "Please type the verification code sent to\n ${widget.phone}",
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 14, color: Colors.black),
            ),
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: List.generate(4, (index) => buildOtpBox(index)),
            ),
            const SizedBox(height: 20),
            GestureDetector(
              onTap: enableResend ? resendCode : null,
              child: Text(
                enableResend
                    ? "Click Here to resend code"
                    : "Click Here to resend code in ${secondsRemaining}s",
                style: TextStyle(
                  color: Colors.black,
                  fontWeight: FontWeight.bold,
                  decoration: enableResend
                      ? TextDecoration.underline
                      : TextDecoration.none,
                ),
              ),
            ),
            const SizedBox(height: 30),
            CustomButton1(
              title: "Submit",
              isLoading: false,
              callback: verifyOtp,
            ),
          ],
        ),
      ),
    );
  }
}
