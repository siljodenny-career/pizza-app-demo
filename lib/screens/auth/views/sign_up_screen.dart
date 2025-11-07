import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pizza_app_demo/screens/auth/blocs/sign_up_bloc/sign_up_bloc.dart';
import 'package:pizza_app_demo/screens/auth/components/my_text_field.dart';
import 'package:pizza_app_demo/screens/auth/components/reg_exp.dart';
import 'package:user_repository/user_repository.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController nameController = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  IconData iconPassword = Icons.visibility;
  bool obscureText = true;
  bool signUpRequired = false;

  bool contaisUpperCase = false;
  bool contaisLowerCase = false;
  bool contaisNumber = false;
  bool contaisSpecialChar = false;
  bool contaisMin = false;

  @override
  Widget build(BuildContext context) {
    return BlocListener<SignUpBloc, SignUpState>(
      listener: (context, state) {
        if (state is SignUpSuccess) {
          setState(() {
            signUpRequired = false;
          });
        } else if (state is SignUpProcess) {
          setState(() {
            signUpRequired = true;
          });
        } else if (state is SignUpFailure) {
          return;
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
                keyboardType: TextInputType.name,
                validator: (val) {
                  if (val!.isEmpty) {
                    return 'Please enter a name.';
                  } else if (val.length >= 15) {
                    return 'Name must be contain less than 15 characters.';
                  }

                  return null;
                },
                obscureText: false,
                controller: nameController,
                hintText: 'Name',
                prefixIcon: Icon(Icons.person),
              ),
              SizedBox(height: 40),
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
                sufixIcon: IconButton(
                  onPressed: () {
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
                  focusNode: FocusNode(),
                ),
                onChanged: (val) {
                  if (val!.contains(RegExp(r'[A-Z]'))) {
                    setState(() {
                      contaisUpperCase = true;
                    });
                  } else {
                    setState(() {
                      contaisUpperCase = false;
                    });
                  }
                  if (val.contains(RegExp(r'[a-z]'))) {
                    setState(() {
                      contaisLowerCase = true;
                    });
                  } else {
                    setState(() {
                      contaisLowerCase = false;
                    });
                  }
                  if (val.length >= 8) {
                    setState(() {
                      contaisMin = true;
                    });
                  } else {
                    setState(() {
                      contaisMin = false;
                    });
                  }
                  if (val.contains(RegExp(r'[0-9]'))) {
                    setState(() {
                      contaisNumber = true;
                    });
                  } else {
                    setState(() {
                      contaisNumber = false;
                    });
                  }
                  if (val.contains(RegExp(r'[!@#\$%^&*(),.?":{}|<>]'))) {
                    setState(() {
                      contaisSpecialChar = true;
                    });
                  } else {
                    setState(() {
                      contaisSpecialChar = false;
                    });
                  }
                  return null;
                },
              ),
              SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Atleast 1 uppercase.",
                          style: TextStyle(
                            color: contaisUpperCase ? Colors.green : Colors.black,
                          ),
                        ),
                        Text(
                          "Atleast 1 lowercase.",
                          style: TextStyle(
                            color: contaisLowerCase ? Colors.green : Colors.black,
                          ),
                        ),
                        Text(
                          "Atleast 1 number.",
                          style: TextStyle(
                            color: contaisNumber ? Colors.green : Colors.black,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Atleast 1 special character.",
                          style: TextStyle(
                            color: contaisSpecialChar
                                ? Colors.green
                                : Colors.black,
                          ),
                        ),
                        Text(
                          "Atleast 8 characters minimum.",
                          style: TextStyle(
                            color: contaisMin ? Colors.green : Colors.black,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              SizedBox(height: 40),
              !signUpRequired
                  ? SizedBox(
                      width: MediaQuery.of(context).size.width / 3,
                      child: TextButton(
                        onPressed: () {
                          if (_formKey.currentState!.validate()) {
                            MyUser myUser = MyUser.empty;
                            myUser = myUser.copyWith(
                              email: emailController.text,
                              name: nameController.text,
                              
                            );
                            setState(() {
                              context.read<SignUpBloc>().add(
                                SignUpRequired(
                                  myUser,
                                  passwordController.text,
                                ),
                              );
                            });
                          }
                        },
                        style: TextButton.styleFrom(
                          backgroundColor: Theme.of(
                            context,
                          ).colorScheme.primary,
                        ),
                        child: Text(
                          'SignUp',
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
