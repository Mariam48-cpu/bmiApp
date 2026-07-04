import 'package:flutter/material.dart';

class CustomButton extends StatelessWidget {
  CustomButton({super.key, required this.title, required this.onPressed});
  String title;
  void Function()? onPressed;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 35),
      child: MaterialButton(
        onPressed: onPressed,
        color: Theme.of(context).splashColor,
        child: Padding(
          padding: const EdgeInsets.all(30.0),
          child: Text(
            title,
            style: Theme.of(
              context,
            ).textTheme.bodySmall?.copyWith(color: Color(0xffffffff)),
          ),
        ),
      ),
    );
  }
}
