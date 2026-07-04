import 'package:flutter/material.dart';

class InfoUserWidget extends StatelessWidget {
  InfoUserWidget({
    super.key,
    required this.title,
    required this.value,
    required this.addOnPressed,
    required this.removeOnPressed,
    required this.heroTag1,
    required this.heroTag2,
  });
  String title;
  int value;
  void Function()? addOnPressed;
  void Function()? removeOnPressed;
  String heroTag1;
  String heroTag2;
  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.only(bottom: 15),
        child: Container(
          //  margin: EdgeInsets.symmetric(vertical: 10),
          decoration: BoxDecoration(
            color: Theme.of(context).primaryColor,
            borderRadius: BorderRadius.circular(10),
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
            padding: const EdgeInsets.all(16.0),
            child: Column(
              children: [
                Text(title, style: Theme.of(context).textTheme.bodySmall),
                Text(
                  value.toString(),
                  style: Theme.of(
                    context,
                  ).textTheme.bodyLarge?.copyWith(fontWeight: .w700),
                ),
                Row(
                  mainAxisAlignment: .spaceEvenly,
                  children: [
                    SizedBox(
                      width: 40,
                      height: 42,
                      child: FloatingActionButton(
                        heroTag: heroTag1,
                        backgroundColor: Color(0xff8B8C9E),
                        shape: CircleBorder(),
                        onPressed: addOnPressed,
                        child: Icon(Icons.add, color: Color(0xffffffff)),
                      ),
                    ),
                    SizedBox(
                      width: 40,
                      height: 42,
                      child: FloatingActionButton(
                        heroTag: heroTag2,
                        backgroundColor: Color(0xff8B8C9E),
                        shape: CircleBorder(),
                        onPressed: removeOnPressed,
                        child: Icon(Icons.remove, color: Color(0xffffffff)),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
