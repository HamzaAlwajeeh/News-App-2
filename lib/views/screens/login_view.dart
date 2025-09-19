import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:news_app/constants/constants.dart';
import 'package:news_app/cubits/auth_cubit/auth_cubit.dart';
import 'package:news_app/gen/assets.gen.dart';
import 'package:news_app/generated/l10n.dart';
import 'package:news_app/helper/custom_snak_bar.dart';
import 'package:news_app/views/widgets/already_have_an_account.dart';
import 'package:news_app/views/widgets/back_ground.dart';
import 'package:news_app/views/widgets/custom_button.dart';
import 'package:news_app/views/widgets/custom_text_form_field.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LoginView extends StatefulWidget {
  const LoginView({super.key});

  @override
  State<LoginView> createState() => _LoginViewState();
}

class _LoginViewState extends State<LoginView> {
  GlobalKey<FormState> formKey = GlobalKey();

  AutovalidateMode autovalidateMode = AutovalidateMode.disabled;

  String? email, password;

  final bool isLoading = false;

  @override
  Widget build(BuildContext context) {
    return Background(
      isLoginView: true,
      child: BlocConsumer<AuthCubit, AuthState>(
        listener: (context, state) async {
          if (state is LoginSuccess) {
            customSnakBatr(context, message: S.of(context).signInSuccess);
            SharedPreferences sharedPreferences =
                await SharedPreferences.getInstance();
            sharedPreferences.setString(
              'currentUser',
              '${state.user.user?.email}',
            );
            Navigator.popAndPushNamed(context, kHomeView);
          } else if (state is LoginFailuar) {
            customSnakBatr(context, message: state.errorMessage);
          }
        },
        builder:
            (context, state) => Form(
              key: formKey,
              autovalidateMode: autovalidateMode,
              child: SingleChildScrollView(
                child: Column(
                  spacing: defaultPadding,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      S.of(context).loginButton,
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 20,
                      ),
                    ),
                    SizedBox(height: defaultPadding),
                    Row(
                      children: [
                        const Spacer(),
                        Expanded(
                          flex: 8,
                          child: SvgPicture.asset(Assets.icons.login),
                        ),
                        const Spacer(),
                      ],
                    ),
                    CustomTextFormField(
                      onChange: (data) {
                        email = data;
                      },
                      isPassword: false,
                      hintText: S.of(context).emailHint,
                      prefixIcon: Icons.person,
                    ),
                    CustomTextFormField(
                      onChange: (data) {
                        password = data;
                      },
                      isPassword: true,
                      hintText: S.of(context).passwordHint,
                      prefixIcon: Icons.lock,
                      suffixIcon: Icons.visibility,
                    ),
                    state is LoginLoading
                        ? CircularProgressIndicator(
                          color: kPrimaryLightColor,
                          backgroundColor: kPrimaryColor,
                        )
                        : CustomButton(
                          width: 300,
                          onPress: () async {
                            if (formKey.currentState!.validate()) {
                              BlocProvider.of<AuthCubit>(context).login(
                                context,
                                email: email!,
                                password: password!,
                              );
                            } else {
                              autovalidateMode = AutovalidateMode.always;
                              setState(() {});
                            }
                          },
                          color: kPrimaryColor,
                          text: S.of(context).loginButton,
                          textColor: kPrimaryLightColor,
                        ),
                    SizedBox(height: 3),
                    AlreadyHaveAnAccount(
                      login: true,
                      onTap: () {
                        Navigator.popAndPushNamed(context, kSignUpView);
                      },
                    ),
                  ],
                ),
              ),
            ),
      ),
    );
  }
}
