import 'package:flutter/material.dart';
import 'package:flutter_application_1/bloc/login_bloc.dart';
import 'package:flutter_application_1/utils/session_manager.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../controllers/login_controller.dart';
import '../../widgets/custom_textfield.dart';
import '../../widgets/custom_button.dart';
import '../../services/api_service.dart';
import '../home/home_page.dart';
import 'login_header.dart';

class LoginForm extends StatefulWidget {
  const LoginForm({super.key});

  @override
  State<LoginForm> createState() => LoginFormState();
}

class LoginFormState extends State<LoginForm> {
  final identifierController = TextEditingController();
  final passwordController = TextEditingController();
  final loginController = LoginController(
    apiService: AuthService(),
    storage: const FlutterSecureStorage(),
  );
  final sessionManager = SessionManager();

  bool isPasswordVisible = false;
  bool isLoading = false;

  void redirectToHomePage() {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => const Home()),
    );
  }

  void checkLoginSession() async {
    final accessToken = await sessionManager.getAccessToken();
    if (accessToken.isNotEmpty) {
      redirectToHomePage();
    }
  }

  @override
  void initState() {
    super.initState();
    checkLoginSession();
  }

  void showMessage(String msg) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("Info"),
        content: Text(msg),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text(
              "Kembali",
              style: TextStyle(color: Colors.blueAccent),
            ),
          ),
        ],
      ),
    );
  }

  Future<void> login() async {
    String id = identifierController.text.trim();
    String pass = passwordController.text.trim();

    if (id.isEmpty || pass.isEmpty) {
      showMessage("Email / Username dan Password tidak boleh kosong");
      return;
    }

    if (id.contains('@') &&
        !RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(id)) {
      showMessage("Format Email tidak valid");
      return;
    }

    setState(() => isLoading = true);
    final error = await loginController.login(id, pass);
    setState(() => isLoading = false);

    if (error != null) {
      showMessage(error);
    } else {
      showMessage("Login berhasil!");
    }
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 60),
      child: Column(
        children: [
          const LoginHeader(),
          BlocConsumer<LoginBloc, LoginState>(
            listener: (context, state) {
              if (state is LoginSuccess) {
                if (!context.mounted) return;
                redirectToHomePage();
              } else if (state is LoginFailed) {
                if (!context.mounted) return;
                showDialog(
                  context: context,
                  builder: (_) => AlertDialog(
                    title: const Text("Error"),
                    content: Text(state.message),
                    actions: [
                      TextButton(
                        onPressed: () => Navigator.pop(context),
                        child: const Text("OK"),
                      ),
                    ],
                  ),
                );
              }
            },
            builder: (context, state) {
              final loading = state is LoginLoading;
              return Column(
                children: [
                  CustomTextField(
                    controller: identifierController,
                    hint: "Email atau Username",
                  ),
                  const SizedBox(height: 30),
                  CustomTextField(
                    controller: passwordController,
                    hint: "Password",
                    isPassword: true,
                    isVisible: isPasswordVisible,
                    toggleVisibility: () =>
                        setState(() => isPasswordVisible = !isPasswordVisible),
                  ),
                  const SizedBox(height: 30),
                  CustomButton(
                    label: "Masuk",
                    isLoading: loading,
                    onPressed: () {
                      context.read<LoginBloc>().add(
                        LoginSubmitted(
                          identifier: identifierController.text.trim(),
                          password: passwordController.text.trim(),
                        ),
                      );
                    },
                  ),
                ],
              );
            },
          ),
          const SizedBox(height: 20),
          const Text(
            "PT BPRS ALMASOEM",
            style: TextStyle(color: Colors.blue, fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }
}
