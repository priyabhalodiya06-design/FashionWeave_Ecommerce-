import 'package:ecommerce_major/utils/assets.dart';
import 'package:ecommerce_major/utils/colors.dart';
import 'package:ecommerce_major/utils/fonts.dart';
import 'package:ecommerce_major/utils/helpers/aunthentication_helper.dart';
import 'package:ecommerce_major/views/HomePage/HomePage.dart';
import 'package:ecommerce_major/views/HomePage/Widgets/home_widgets.dart';
import 'package:ecommerce_major/views/SignUp/signup.dart';
import 'package:ecommerce_major/views/SignUp/widgets/signInWithCon.dart';
import 'package:ecommerce_major/views/SignUp/widgets/signUpWithCon.dart';
import 'package:ecommerce_major/views/SignUp/widgets/textfield.dart';
import 'package:ecommerce_major/views/bottomNavBarPage/bottomNavBar.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';


class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  bool isLoading = false ;
  bool isLoading2 = false ;
  bool isShowPass=true;


  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: false,
      bottom: false,
      child: Scaffold(
        backgroundColor:Colors.grey,
        body: Padding(
          padding:  EdgeInsets.only(top: 30.h),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 30.h,),
              Padding(
                padding:  EdgeInsets.only(left: 20.w),
                child: GestureDetector(
                  behavior: HitTestBehavior.opaque,
                  onTap: (){
                    Navigator.pop(context);
                  },
                  child: Container(
                    padding: EdgeInsets.all(8),
                    decoration: BoxDecoration(color: AppColors.white.withOpacity(0.80),shape: BoxShape.circle),
                    child: Icon(Icons.arrow_back_ios_new),
                  ),
                ),
              ),
              SizedBox(height: 50.h,),

              Expanded(
                child: Container(

                  padding: EdgeInsets.symmetric(vertical: 50.h,horizontal: 20.w),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.only(topLeft: Radius.circular(40),topRight: Radius.circular(40)),
                  ),
                  child: SingleChildScrollView(
                    keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
                    child: Column(
                      children: [
                        Center(child: Text("Welcome Back",style: myTextStyle(fontweight: FontWeight.w500,fontsize: 25.sp,color: AppColors.black),)),
                        SizedBox(height: 6.h,),
                        Text("Please sign in to continue",style: myTextStyle(fontsize:11.sp,fontweight: FontWeight.w300,color: AppColors.black ),),
                        SizedBox(height: 36.h,),
                        textFieldData(text: "Enter Email", controller: emailController),
                        SizedBox(height: 20.h,),
                        TextField(
                          controller: passwordController,
                          cursorColor: AppColors.black,
                          obscureText: isShowPass,
                          decoration: InputDecoration(
                            focusedBorder: customTextFieldBorder(),
                            border: customTextFieldBorder(),
                            enabledBorder: customTextFieldBorder(),
                            hintText: "Enter Password",
                            suffixIcon: GestureDetector(
                                  onTap: (){
                                    setState(() {
                                      isShowPass = !isShowPass;
                                    });
                                  },
                                child: Icon((isShowPass)?Icons.remove_red_eye_outlined:Icons.remove_red_eye)),
                          ),
                        ),
                        SizedBox(height: 15.h,),
                        Align(
                            alignment: Alignment.centerRight,
                            child: Text("Forgot Password ?",style: myTextStyle(fontweight: FontWeight.w300,fontsize: 12.sp,color:AppColors.red),)),
                        SizedBox(height: 40.h,),
                        GestureDetector(
                          behavior: HitTestBehavior.opaque,
                          onTap: (isLoading)?null:() async {
                            setState(() {
                              isLoading = true;
                            });

                            try {
                              final user = await AuthenticationHelper.authenticationHelper
                                  .signInWithEmailPassword(
                                email: emailController.text.trim(),
                                password: passwordController.text.trim(),
                              );

                              if (user != null) {
                                Navigator.pushReplacement(
                                  context,
                                  MaterialPageRoute(builder: (_) => BottomNavBar()),
                                );
                              }
                            } catch (e) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text(e.toString()),
                                  backgroundColor: Colors.red,
                                ),
                              );
                            }

                            setState(() {
                              isLoading = false;
                            });
                          },
                          child: Container(
                            width: double.maxFinite,
                            padding: EdgeInsets.symmetric(horizontal: 20.w,vertical: 12.h),
                            margin: EdgeInsets.symmetric(horizontal: 50.w),
                            decoration: BoxDecoration(borderRadius: BorderRadius.circular(18),color: Colors.grey.withOpacity(0.30)),
                            child: Center(child: (isLoading)?CircularProgressIndicator():Text("Log In",style: myTextStyle(fontsize: 23.sp,fontweight: FontWeight.w500),)),
                          ),
                        ),
                        SizedBox(height: 50.h,),
                        signInWithCon(),

                      ],
                    ),
                  ),
                ),
              ),

            ],
          ),
        ),
      ),
    );
  }
  Widget signInWithCon(){
    return Container(
      child: Column(
        children: [
          Text("---------- Sign in with ----------",style: myTextStyle(fontweight: FontWeight.w300,fontsize: 12.sp),),
          SizedBox(height: 20.h,),

              GestureDetector(
                  onTap: (isLoading2) ? null : () async {
                    setState(() {
                      isLoading2 = true;
                    });

                    try {
                      final user = await AuthenticationHelper.authenticationHelper
                          .signInWithGoogle();

                      if (user != null) {
                        Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(builder: (_) => BottomNavBar()),
                        );
                      }
                    } catch (e) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text("Google Sign-In failed"),
                          backgroundColor: Colors.red,
                        ),
                      );
                      }

                    setState(() {
                      isLoading2 = false;
                    });
                  },

                  child:  Container(
                    width: double.maxFinite,
                    padding: EdgeInsets.symmetric(horizontal: 20.w,vertical: 12.h),
                    margin: EdgeInsets.symmetric(horizontal: 50.w),
                    decoration: BoxDecoration(borderRadius: BorderRadius.circular(18),color: Colors.grey.withOpacity(0.30)),
                    child: Center(child: (isLoading2)?CircularProgressIndicator():Row(
                      children: [
                        Image.asset(AppAssets.google,height: 20.h,),
                        SizedBox(width: 9.w,),
                        Text("Log In With Goggle",style: myTextStyle(fontsize: 15.sp,fontweight: FontWeight.w500),),
                      ],
                    )),
                  ),

                  ),



          SizedBox(height: 15.h,),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text("Don't have an account? ",style: myTextStyle(fontsize: 12.sp,fontweight: FontWeight.w300),),
              Builder(
                  builder: (context) {
                    return GestureDetector(
                        onTap: (){
                          Navigator.push(context, MaterialPageRoute(builder: (context) =>Signup(),));
                        },
                        child: Text("Sign Up",style: myTextStyle(color: AppColors.red,fontweight: FontWeight.w300,fontsize: 14.sp),));
                  }
              ),
            ],
          ),
        ],
      ),
    );
  }
}
