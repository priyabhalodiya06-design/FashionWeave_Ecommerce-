import 'package:ecommerce_major/utils/colors.dart';
import 'package:ecommerce_major/views/HomePage/Widgets/home_widgets.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

Widget textFieldData({required String text,required TextEditingController controller }){
  return TextField(
    cursorColor: AppColors.black,
    controller: controller,
    decoration: InputDecoration(
      focusedBorder: customTextFieldBorder(),
      border: customTextFieldBorder(),
      enabledBorder: customTextFieldBorder(),
      hintText: text,

    ),
  );
}