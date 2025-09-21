import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:modal_progress_hud_nsn/modal_progress_hud_nsn.dart';
import 'package:untitled/constants.dart';
import 'package:untitled/helper/show_snack_bar.dart';
import 'package:untitled/pages/blocs/auth_bloc/auth_bloc.dart';
import 'package:untitled/pages/chat_page.dart';
import 'package:untitled/pages/cubits/chat_cubit/chat_cubit.dart';
import 'package:untitled/pages/register_page.dart';
import 'package:untitled/widgets/custom_button.dart';
import 'package:untitled/widgets/custom_text_field.dart';

class LoginPage extends StatelessWidget {
  bool isLoading = false;
  bool obscurePassword = true;

  String? email, password;
  GlobalKey<FormState> formKey = GlobalKey();

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AuthBloc, AuthState>(
      listener: (context, state) {
        if (state is LoginLoadingState) {
          isLoading = true;
        } else if (state is LoginSuccessState) {
          BlocProvider.of<ChatCubit>(context).getMessages();
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => ChatPage(email: email!)),
          );
          isLoading = false;
        } else if (state is LoginFailureState) {
          showSnackBar(context, state.errMessage);
          isLoading = false;
        }
      },
      builder: (context, state) {
        return ModalProgressHUD(
          inAsyncCall: isLoading,
          child: Scaffold(
            backgroundColor: kPrimaryColor,
            body: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8),
              child: Form(
                key: formKey,
                child: ListView(
                  children: [
                    SizedBox(height: 140),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          "Scholar Chat",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 32,
                            fontFamily: "Pacifico",
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 80),
                    Row(
                      children: [
                        Text(
                          "Login",
                          style: TextStyle(color: Colors.white, fontSize: 32),
                        ),
                      ],
                    ),
                    SizedBox(height: 15),
                    CustomTextField(
                      onChanged: (data) {
                        email = data;
                      },
                      hintText: "Email",
                    ),
                    SizedBox(height: 15),
                    CustomTextField(
                      onChanged: (data) {
                        password = data;
                      },
                      hintText: "Password",
                      obscureText: obscurePassword,
                      suffixIcon: IconButton(
                        icon: Icon(
                          obscurePassword
                              ? Icons.visibility_off
                              : Icons.visibility,
                          color: Colors.white,
                        ),
                        onPressed: () {
                          // setState(() {
                          //   obscurePassword = !obscurePassword;
                          // });
                        },
                      ),
                    ),
                    SizedBox(height: 30),
                    CustomButton(
                      onTap: () {
                        if (formKey.currentState!.validate()) {
                          BlocProvider.of<AuthBloc>(
                            context,
                          ).add(LoginEvent(email: email!, password: password!));
                        }
                      },
                      textButton: 'Login',
                    ),
                    SizedBox(height: 15),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          "don't have an account?",
                          style: TextStyle(color: Colors.white, fontSize: 16),
                        ),
                        GestureDetector(
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => RegisterPage(),
                              ),
                            );
                          },
                          child: Text(
                            " Register",
                            style: TextStyle(
                              color: Color(0xffC2E8E6),
                              fontSize: 16,
                            ),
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
      },
    );
  }
}
