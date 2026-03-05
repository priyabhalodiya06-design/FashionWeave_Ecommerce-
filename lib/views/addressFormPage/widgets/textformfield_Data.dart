import 'package:ecommerce_major/utils/colors.dart';
import 'package:ecommerce_major/views/HomePage/Widgets/home_widgets.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

Widget textFormFieldData({required String text,TextEditingController? controller,String? Function(String?)? validator}){
  return  TextFormField(
        validator: validator,
    cursorColor: AppColors.black,
      controller: controller,
    decoration: InputDecoration(
      border: customTextFieldBorder(),
      enabledBorder: customTextFieldBorder(),
      focusedBorder: customTextFieldBorder(),
        hintText: text,
    ),
  );
}