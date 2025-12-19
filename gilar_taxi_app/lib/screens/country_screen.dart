import 'package:flutter/material.dart';
import 'package:gilar_taxi_app/components/button.dart';
import 'package:gilar_taxi_app/provider/country_provider.dart';
import 'package:gilar_taxi_app/screens/mode_select_screen.dart';
import 'package:provider/provider.dart';
import 'package:gilar_taxi_app/style/style.dart';


class CountrySelectScreen extends StatelessWidget {
  const CountrySelectScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final selectedCountry = context.watch<CountryProvider>().selectedCountry;

    Widget countryTile(String countryName) {
      final isSelected = selectedCountry == countryName;
      return InkWell(
        onTap: () {
          context.read<CountryProvider>().selectCountry(countryName);
        },
        child: Container(
          height: 45,
          decoration: BoxDecoration(
            border: Border.all(color: Colors.black),
            borderRadius: BorderRadius.circular(5),
          ),
          child: Center(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(),
                Text(countryName, style: AppTextStyles.Title,),
                Padding(
                  padding: const EdgeInsets.only(right: 20.0),
                  child: Icon( Icons.check_circle, color: isSelected? Colors.red: Colors.white),
                ),
              ],
            ),
          ),
        ),
      );
    }

    return Scaffold(
      backgroundColor: AppColors.primaryWhite,
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 30.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.end,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Image.asset('assets/images/logo.png', width: 200, height: 100),
            Text.rich(
              TextSpan(
                text: 'Be your own',
                style: AppTextStyles.subtitle,
                children: [
                  TextSpan(
                    text: ' Concierge.',
                    style: AppTextStyles.redHighlight,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 80),
            Text('Select your country', style: AppTextStyles.Title),
            const SizedBox(height: 20),
            countryTile('Lbiza'),
            const SizedBox(height: 10),
            countryTile('Sanotorini'),
            const SizedBox(height: 10),
            countryTile('Dubai'),
            const SizedBox(height: 180),
            CustomButton1(title: 'Next', callback: (){
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(
                  builder: (context) => const SelectModeScreen(),
                ),
              );
            }, )
          ],
        ),
      ),
    );
  }
}