import 'package:flutter/material.dart';

class GenderWidget extends StatelessWidget {
  GenderWidget({
    super.key,
    required this.imagePath,
    required this.title,
    required this.onTap,
    required this.isSelected,
  });
  String imagePath;
  String title;
  void Function()? onTap;
  bool isSelected;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          margin: EdgeInsets.symmetric(vertical: 20),
          decoration: BoxDecoration(
            color: isSelected
                ? Theme.of(context).cardColor
                : Theme.of(context).primaryColor,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: isSelected
                  ? Theme.of(context).dividerColor
                  : Theme.of(context).primaryColor,
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.2),
                blurRadius: 10,
                spreadRadius: 2,
                offset: const Offset(0, 4),
              ),
            ],
          ),

          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              children: [
                Image.asset(
                  imagePath,
                  color: isSelected
                      ? Theme.of(context).splashColor
                      : Theme.of(context).canvasColor,
                ),
                Text(title, style: Theme.of(context).textTheme.bodySmall),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
