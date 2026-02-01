import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/auth_controller.dart';
import '../widgets/app_button.dart';
import '../widgets/app_textfield.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final AuthController auth = Get.find<AuthController>();

  late final TextEditingController emailCtrl;
  late final TextEditingController passCtrl;
  late final TextEditingController comIdCtrl;

  @override
  void initState() {
    super.initState();
    emailCtrl = TextEditingController(text: auth.userName.value);
    passCtrl = TextEditingController(text: auth.password.value);
    comIdCtrl = TextEditingController(text: auth.comId.value.toString());
  }

  @override
  void dispose() {
    emailCtrl.dispose();
    passCtrl.dispose();
    comIdCtrl.dispose();
    super.dispose();
  }

  void _doLogin() {
    auth.userName.value = emailCtrl.text;
    auth.password.value = passCtrl.text;
    auth.comId.value = int.tryParse(comIdCtrl.text.trim()) ?? 1;
    auth.login();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 420),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text("Welcome",
                      style: Theme.of(context).textTheme.headlineMedium),
                  const SizedBox(height: 8),
                  Text("Login to continue",
                      style: Theme.of(context).textTheme.bodyMedium),
                  const SizedBox(height: 24),
                  AppTextField(
                    label: "Email",
                    controller: emailCtrl,
                    keyboardType: TextInputType.emailAddress,
                  ),
                  const SizedBox(height: 12),
                  AppTextField(
                    label: "Password",
                    controller: passCtrl,
                    obscure: true,
                  ),
                  const SizedBox(height: 12),
                  AppTextField(
                    label: "ComId",
                    controller: comIdCtrl,
                    keyboardType: TextInputType.number,
                  ),
                  const SizedBox(height: 16),
                  Obx(() => AppButton(
                        title: "Login",
                        loading: auth.isLoading.value,
                        onTap: _doLogin,
                      )),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
