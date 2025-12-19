import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:gilar_taxi_app/components/button.dart';
import 'package:gilar_taxi_app/model/user.dart';
import 'package:gilar_taxi_app/provider/loader_provider.dart';
import 'package:gilar_taxi_app/screens/login_screen.dart';
import 'package:gilar_taxi_app/screens/phone_verification_screen.dart';
import 'package:gilar_taxi_app/services/auth.dart';
import 'package:gilar_taxi_app/services/user.dart';
import 'package:gilar_taxi_app/style/style.dart';
import 'package:provider/provider.dart';

class CarRegistration extends StatefulWidget {
  String uid;
  CarRegistration({super.key, required this.uid});
  @override
  State<CarRegistration> createState() => _CarRegistrationState();
}

class _CarRegistrationState extends State<CarRegistration> {
  final TextEditingController _carYearController = TextEditingController();
  final TextEditingController _carNumberController = TextEditingController();
  final TextEditingController _carModelController = TextEditingController();
  File? docFile;
  File? licFile;

  Future<File?> pickFile() async {
    final result = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['jpg', 'png', 'pdf', 'doc', 'docx'],
    );

    if (result != null && result.files.single.path != null) {
      return File(result.files.single.path!);
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    final Loader = Provider.of<LoaderProvider>(context);
    return Scaffold(
      backgroundColor: Color(0xFFFFFFFF),
      appBar: AppBar(backgroundColor: Colors.transparent),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 10),
            Text(
              "Add Vehcile\nDetails",
              style: AppTextStyles.Title.copyWith(fontSize: 32),
            ),
            const SizedBox(height: 40),
            TextField(
              controller: _carModelController,
              keyboardType: TextInputType.name,
              textInputAction: TextInputAction.next,
              decoration: InputDecoration(
                hintText: "Enter Car Model",
                filled: true,
                fillColor: Colors.grey[200],
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _carNumberController,
              keyboardType: TextInputType.text,
              textInputAction: TextInputAction.next,
              decoration: InputDecoration(
                hintText: "Enter Car Number Plate",
                filled: true,
                fillColor: Colors.grey[200],
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _carYearController,
              keyboardType: TextInputType.number,
              textInputAction: TextInputAction.done,
              decoration: InputDecoration(
                hintText: "Make Year",
                filled: true,
                fillColor: Colors.grey[200],
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Upload vehicle Documents', style: AppTextStyles.subtitle),
                InkWell(
                  onTap: () async {
                    docFile = await pickFile();
                    if (docFile != null) {
                      print("Doc selected: ${docFile!.path}");
                    }
                  },
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      vertical: 14,
                      horizontal: 28,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.grey[200],
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(color: Colors.grey[400]!, width: 1),
                    ),
                    child: Center(
                      child: Text('Upload File', style: AppTextStyles.subtitle),
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Upload Photo of License', style: AppTextStyles.subtitle),
                InkWell(
                  onTap: () async {
                    licFile = await pickFile();
                    if (licFile != null) {
                      print("Doc selected: ${docFile!.path}");
                    }
                  },
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      vertical: 14,
                      horizontal: 28,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.grey[200],
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(color: Colors.grey[400]!, width: 1),
                    ),
                    child: Center(
                      child: Text('Upload File', style: AppTextStyles.subtitle),
                    ),
                  ),
                ),
              ],
            ),
            Spacer(),
            CustomButton1(
              title: 'Continue',
              isLoading: Loader.isLoading,
              callback: () async {
                if (_carModelController.text.isEmpty) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text("Car Model cannot be empty.")),
                  );
                  return;
                }
                if (_carNumberController.text.isEmpty) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text("Car Number Plate cannot be empty."),
                    ),
                  );
                  return;
                }
                if (_carYearController.text.isEmpty) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text("Please Enter Card Making Year."),
                    ),
                  );
                  return;
                }
                if (docFile == null) {
                      ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text("Document File is Missing."),
                    ),
                  );
                  return;
                    }
                if (licFile == null) {
                      ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text("License Image is Missing."),
                    ),
                  );
                  return;
                    }
                try {
                  Loader.setLoading(true);
                  await UserServices()
                      .updateUserCarDetail(
                        UserModel(
                          docId: widget.uid,
                          carModel: _carModelController.text,
                          carPlateNo: _carNumberController.text,
                          makingYear: int.tryParse(_carYearController.text),
                          createdAt: DateTime.now().millisecondsSinceEpoch,
                        ),
                      )
                      .then((val) {
                        Loader.setLoading(false);
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text("Car Details Updated Successfully."),
                          ),
                        );
                        Navigator.push(context, MaterialPageRoute(builder: (context) => PhoneVerificationScreen(userid: widget.uid)));
                      });
                } catch (e) {
                  Loader.setLoading(false);
                  ScaffoldMessenger.of(
                    context,
                  ).showSnackBar(SnackBar(content: Text(e.toString())));
                }
              },
            ),

            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}
