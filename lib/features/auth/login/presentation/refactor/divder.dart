import 'package:flutter/material.dart';
import 'package:furiuts_hub/core/styles/text/app_text.dart';

class Divder extends StatelessWidget {
  const Divder({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
            children: [
              Expanded(child: Divider(thickness: 1,color: Colors.grey,)),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 16),
                child: Text("او",style: AppText.subtitle.copyWith(
                  fontSize: 16
                ),),
              ),
              Expanded(child: Divider(thickness: 1,color: Colors.grey,)),


            ],
          );
  }
}