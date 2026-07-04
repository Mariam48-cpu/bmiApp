import 'dart:developer';
import 'package:bmi/widget/custom_button.dart';
import 'package:bmi/widget/gender_widget.dart';
import 'package:bmi/widget/infoUser_widget.dart';
import 'package:bmi/model.dart';
import 'package:bmi/routes.dart';
import 'package:flutter/material.dart';

ValueNotifier<ThemeMode> themeNotifier = ValueNotifier(ThemeMode.dark);

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  bool isDark = true;
  bool isFemale = true;
  double height = 150;
  int weight = 80;
  int age = 23;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: Switch(
          activeColor: const Color(0xff3D81E8),
          value: isDark,
          onChanged: (value) {
            isDark = value;
            themeNotifier.value = isDark ? ThemeMode.dark : ThemeMode.light;
            setState(() {});
          },
        ),
        title: const Text("BMI Calculator"),
        centerTitle: true,
        toolbarHeight: 50,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Row(
              children: [
                Expanded(
                  child: GenderWidget(
                    imagePath: 'assets/images/male.png',
                    title: "Male",
                    isSelected: !isFemale,
                    onTap: () {
                      isFemale = false;
                      setState(() {});
                    },
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: GenderWidget(
                    imagePath: 'assets/images/female.png',
                    title: "Female",
                    isSelected: isFemale,
                    onTap: () {
                      isFemale = true;
                      setState(() {});
                    },
                  ),
                ),
              ],
            ),

            Expanded(
              child: Container(
                padding: const EdgeInsets.symmetric(vertical: 20),
                decoration: BoxDecoration(
                  color: Theme.of(context).primaryColor,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.15),
                      blurRadius: 10,
                      spreadRadius: 1,
                      offset: const Offset(0, 4),
                    ),
                  ],
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      "Height",
                      style: Theme.of(
                        context,
                      ).textTheme.bodySmall?.copyWith(letterSpacing: 1.5),
                    ),
                    const SizedBox(height: 8),
                    Text.rich(
                      TextSpan(
                        text: height.round().toString(),
                        style: Theme.of(context).textTheme.bodyLarge,
                        children: [
                          TextSpan(
                            text: " cm",
                            style: Theme.of(context).textTheme.displayLarge,
                          ),
                        ],
                      ),
                    ),
                    Slider(
                      value: height,
                      onChanged: (value) {
                        height = value;
                        setState(() {});
                      },
                      activeColor: const Color(0xff3D81E8),
                      inactiveColor: Colors.grey.withOpacity(0.3),
                      min: 50,
                      max: 200,
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 16),

            Row(
              children: [
                Expanded(
                  child: InfoUserWidget(
                    title: "Weight",
                    value: weight,
                    addOnPressed: () {
                      if (weight >= 0) {
                        weight++;
                        setState(() {});
                      }
                    },
                    heroTag1: "Weight1",
                    heroTag2: "Weight2",
                    removeOnPressed: () {
                      if (weight > 0) {
                        weight--;
                        setState(() {});
                      }
                    },
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: InfoUserWidget(
                    title: "Age",
                    value: age,
                    heroTag1: "Age1",
                    heroTag2: "Age2",
                    addOnPressed: () {
                      if (age >= 0) {
                        age++;
                        setState(() {});
                      }
                    },
                    removeOnPressed: () {
                      if (age > 0) {
                        age--;
                        setState(() {});
                      }
                    },
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
      bottomNavigationBar: CustomButton(
        title: "Calculate",
        onPressed: () {
          log("Is female:$isFemale");
          log("height:$height");
          log("weight:$weight");
          log("Age :$age");

          var bmiModel = BmiModel(
            isFemale: isFemale,
            height: height,
            weight: weight,
            age: age,
          );

          Navigator.of(
            context,
          ).pushNamed(Routes.resultScreen, arguments: bmiModel);
        },
      ),
    );
  }
}
