import 'package:ecommerce_major/utils/colors.dart';
import 'package:ecommerce_major/utils/fonts.dart';
import 'package:ecommerce_major/views/HomePage/Widgets/home_widgets.dart';
import 'package:ecommerce_major/views/addAddressPage/addAddressPage.dart';
import 'package:ecommerce_major/views/addressFormPage/widgets/textformfield_Data.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';


class AddressFormPage extends StatefulWidget {
  const AddressFormPage({super.key});

  @override
  State<AddressFormPage> createState() => _AddressFormPageState();
}

class _AddressFormPageState extends State<AddressFormPage> {
  GlobalKey<FormState> formKey = GlobalKey<FormState>();
  TextEditingController namecontroller = TextEditingController();
  TextEditingController numbercontroller = TextEditingController();
  TextEditingController addresscontroller = TextEditingController();
  TextEditingController citycontroller = TextEditingController();
  TextEditingController statecontroller = TextEditingController();
  TextEditingController pincodecontroller = TextEditingController();
  String mobilenumberRegex =r'^[6-9]\d{9}$';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Add/Edit Address",style: myTextStyle(fontsize: 20.sp,fontweight: FontWeight.w400),),
        centerTitle: true,
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 20.w,vertical: 20.h),
        child: Form(
          key: formKey,
          child: SingleChildScrollView(
            keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                textFormFieldData(text: "Name",
                  controller: namecontroller,
                ),
                SizedBox(height: 20.h,),
                textFormFieldData(text: "Mobile Number",
                controller: numbercontroller),
                SizedBox(height: 20.h,),
                textFormFieldData(text: "Address ",
                controller: addresscontroller),
                SizedBox(height: 20.h,),

                textFormFieldData(text: "city",
                controller: citycontroller),
                SizedBox(height: 20.h,),
                textFormFieldData(text: "State",
                controller: statecontroller),
                SizedBox(height: 20.h,),
                textFormFieldData(text: "Pin code",
                controller: pincodecontroller),
                SizedBox(height: 30.h,),
                GestureDetector(
                  behavior: HitTestBehavior.opaque,
                  onTap: (){
                        final RegExp  regex= RegExp(mobilenumberRegex);

                   if(namecontroller.text.isEmpty){
                    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Please enter name")));
                    }
                    else if(numbercontroller.text.isEmpty) {
                     ScaffoldMessenger.of(context).showSnackBar(
                         SnackBar(content: Text("Please enter mobile number")));
                   }else if(!regex.hasMatch(numbercontroller.text)) {
                     ScaffoldMessenger.of(context).showSnackBar(
                         SnackBar(content: Text("Please enter valid mobile number")));
                   }
                    else if(addresscontroller.text.isEmpty){
                            ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Please enter address")));
                    }else if(citycontroller.text.isEmpty){
                      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Please enter city")));
                    }else if(statecontroller.text.isEmpty){
                      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Please enter state")));
                    }else if(pincodecontroller.text.isEmpty){
                      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Please enter pincode")));
                    }else if(pincodecontroller.text.length!=6){
                      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Please enter 6 digit  pincode")));
                    }else{
                      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Data inserted successfully")));
                      Navigator.push(context, MaterialPageRoute(builder: (context) => AddAddressPage(),));
                    }
                  },
                  child: Container(
                    width: double.maxFinite,
                    padding: EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: AppColors.grey,
                      borderRadius: BorderRadius.circular(15),
                    ),
                    child: Center(
                      child: Text(
                        "Save",
                        style: myTextStyle(
                          color: AppColors.white,
                          fontsize: 15.sp,
                          fontweight: FontWeight.w600,
                        ),
                      ),

                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
