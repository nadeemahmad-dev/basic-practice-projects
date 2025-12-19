import 'package:flutter/material.dart';
import 'package:gilar_taxi_app/components/button.dart';
import 'package:gilar_taxi_app/provider/loader_provider.dart';
import 'package:gilar_taxi_app/services/auth.dart';
import 'package:gilar_taxi_app/style/style.dart';
import 'package:intl_phone_field/intl_phone_field.dart';
import 'package:provider/provider.dart';

class PhoneVerificationScreen extends StatefulWidget {
  String userid;
  PhoneVerificationScreen({super.key, required this.userid});
  @override
  State<PhoneVerificationScreen> createState() => _PhoneVerificationScreenState();
}

class _PhoneVerificationScreenState extends State<PhoneVerificationScreen> {
  String? phoneNumber;
  @override
  Widget build(BuildContext context) {
    final Loader= Provider.of<LoaderProvider>(context);
    return Scaffold(
      backgroundColor: Color(0xFFFFFFFF),
      appBar: AppBar(
         backgroundColor: Colors.transparent,
      ),
      body: Padding(padding: EdgeInsets.all(24),
      child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 20,),
              Text(
              "Phone \nVerification",
              style: AppTextStyles.Title.copyWith(fontSize: 32),
            ),
            const SizedBox(height: 40),
            IntlPhoneField(
              dropdownIconPosition: IconPosition.trailing,
              flagsButtonPadding: EdgeInsetsGeometry.only(left: 8),

              decoration: InputDecoration(
                hintText:'Phone Number' ,
                filled: true,
                fillColor: Colors.grey[200],
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                  borderSide: BorderSide.none,
                ),
              ),
              initialCountryCode: 'US', // default country
              onChanged: (phone) {
                phoneNumber=phone.completeNumber;
                print(phone.completeNumber);
              },
            ),
            SizedBox(height: 20,),
            Center(child: Image.asset('assets/images/Frame3.png', height: 200, width: 200)),
            const SizedBox(height: 20,),
            CustomButton1(
              title: 'Verify Number', 
              isLoading: Loader.isLoading,
              callback: () async{
                try{
                  if(phoneNumber==null){
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Please enter your phone number'))
                    );
                    return;
                  }
                  Loader.setLoading(true);
                  await AuthServices().phoneAuthentication(phoneNumber!, context, widget.userid);
                  Loader.setLoading(false); 
              }
              catch(e){
                Loader.setLoading(false);
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text(e.toString()))
                );
              }
              }
              )
            ],
      ),
      ),
    );
  }
}