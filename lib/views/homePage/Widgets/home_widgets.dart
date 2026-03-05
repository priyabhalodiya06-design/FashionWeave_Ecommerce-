import 'package:ecommerce_major/utils/colors.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

OutlineInputBorder customTextFieldBorder(){
  return OutlineInputBorder(
borderRadius:BorderRadius.circular(10),
    borderSide:BorderSide(color: AppColors.grey.withOpacity(0.20)),
  );
}

