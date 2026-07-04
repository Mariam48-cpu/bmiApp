import 'package:bmi/widget/custom_button.dart';
import 'package:bmi/model.dart';
import 'package:bmi/routes.dart';
import 'package:flutter/material.dart';

class ResultScreen extends StatefulWidget {
  const ResultScreen({super.key});

  @override
  State<ResultScreen> createState() => _ResultScreenState();
}

class _ResultScreenState extends State<ResultScreen> {
  @override
  Widget build(BuildContext context) {
    var argument = ModalRoute.of(context)?.settings.arguments as BmiModel;

    return Scaffold(
      backgroundColor: Theme.of(context).hintColor,
      appBar: AppBar(
        backgroundColor: Theme.of(context).primaryColor,
        elevation: 0,
        title: Text("BMI Calculator"),
        centerTitle: true,

        toolbarHeight: 50,
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 25),
            Text(
              "Your Result",
              style: Theme.of(context).textTheme.bodySmall,
              textAlign: .start,
            ),
            Expanded(
              child: SizedBox(
                width: double.infinity,
                child: Container(
                  margin: const EdgeInsets.only(
                    top: 25,
                    bottom: 49,
                    left: 8,
                    right: 8,
                  ),
                  decoration: BoxDecoration(
                    color: Theme.of(context).primaryColor,
                    borderRadius: BorderRadius.circular(15),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.2),
                        blurRadius: 10,
                        spreadRadius: 2,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: Column(
                    mainAxisAlignment: .center,
                    children: [
                      SizedBox(height: 50),
                      Text(
                        argument.resultBmi,
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: .bold,
                          color: argument.categoryColor,
                        ),
                        textAlign: .center,
                      ),
                      SizedBox(height: 30),
                      Text(
                        argument.calculateBmi.toString(),
                        style: TextStyle(
                          fontSize: 64,
                          fontWeight: .w700,
                          color: Colors.white,
                        ),
                        textAlign: .start,
                      ),
                      SizedBox(height: 50),
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Text(
                          argument.healthAdvice,
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: .w500,
                            color: Color(0xff8B8C9E),
                          ),
                          textAlign: .center,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: CustomButton(
        title: "Re- Calculate",
        onPressed: () {
          Navigator.of(
            context,
          ).pushNamedAndRemoveUntil(Routes.homeScreen, (route) => false);
        },
      ),
    );
  }
}
