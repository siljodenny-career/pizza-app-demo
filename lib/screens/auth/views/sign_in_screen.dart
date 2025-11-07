import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pizza_app_demo/screens/auth/blocs/sign_in_bloc/sign_in_bloc.dart';
import 'package:pizza_app_demo/screens/auth/components/my_text_field.dart';
import 'package:pizza_app_demo/screens/auth/components/reg_exp.dart';

class SignInScreen extends StatefulWidget {
  const SignInScreen({super.key});

  @override
  State<SignInScreen> createState() => _SignInScreenState();
}

class _SignInScreenState extends State<SignInScreen> {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  IconData? iconPassword = Icons.visibility;
  bool obscureText = true;
  bool signInRequired = false;
  String? _errorMsg;

  

  @override
  Widget build(BuildContext context) {
    return BlocListener<SignInBloc, SignInState>(
      listener: (context, state) {
        if (state is SignInSuccess) {
          setState(() {
            signInRequired = false;
          });
        } else if (state is SignInProcess) {
          setState(() {
            signInRequired = true;
          });
        } else if (state is SignInFailure) {
          setState(() {
            signInRequired = false;
            _errorMsg = 'Invalid email or password';
          });
        }
      },
      child: Form(
        key: _formKey,
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: 0.0,
            vertical: 40.0,
          ),
          child: Column(
            children: [
              MyTextField(
                keyboardType: TextInputType.emailAddress,
                validator: (val) {
                  if (val!.isEmpty) {
                    return 'Please enter an email.';
                  } else if (!emailRegExp.hasMatch(val)) {
                    return 'Please enter a valid email.';
                  }
                  return null;
                },
                obscureText: false,
                controller: emailController,
                hintText: 'Email',
                prefixIcon: Icon(Icons.email),
                errorMsg: _errorMsg,
              ),
              SizedBox(height: 40),
              MyTextField(
                keyboardType: TextInputType.visiblePassword,
                validator: (val) {
                  if (val!.isEmpty) {
                    return 'Please enter an password.';
                  } else if (!passwordRegExp.hasMatch(val)) {
                    return 'Please enter a valid password.';
                  }
                  return null;
                },
                obscureText: obscureText,
                controller: passwordController,
                hintText: 'Password',
                prefixIcon: Icon(Icons.lock),
                errorMsg: _errorMsg,
                sufixIcon: IconButton(
                  onPressed: () {
                    iconPassword = Icons.visibility;
                    setState(() {
                      obscureText = !obscureText;
                       if (obscureText) {
                      iconPassword = Icons.visibility;
                    } else {
                      iconPassword = Icons.visibility_off;
                    }
                    });
                   
                  },
                  icon: Icon(iconPassword),
                ),
              ),
              SizedBox(height: 40),
              !signInRequired
                  ? SizedBox(
                      width: MediaQuery.of(context).size.width / 3,
                      child: TextButton(
                        onPressed: () {
                          if (_formKey.currentState!.validate()) {
                            context.read<SignInBloc>().add(
                              SignInRequired(
                                emailController.text,
                                passwordController.text,
                              ),
                            );
                          }
                        },
                        style: TextButton.styleFrom(
                          backgroundColor: Theme.of(
                            context,
                          ).colorScheme.primary,
                        ),
                        child: Text(
                          'SignIn',
                          style: TextStyle(
                            color: Theme.of(context).colorScheme.onPrimary,
                          ),
                        ),
                      ),
                    )
                  : const CircularProgressIndicator(),
            ],
          ),
        ),
      ),
    );
  }
}
