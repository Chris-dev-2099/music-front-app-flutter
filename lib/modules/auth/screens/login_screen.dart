import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/theme/app_text_styles.dart';
import '../../../core/widgets/custom_button.dart';
import '../../../core/widgets/custom_textfield.dart';
import '../../../routes/routes.dart';

import '../controllers/auth_controller.dart';

class LoginScreen extends GetView<AuthController> {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 60),
                const Text(
                  'Bienvenido',
                  style: AppTextStyles.title,
                ),

                const SizedBox(height: 10),

                const Text(
                  'Inicia sesión para continuar',
                  style: AppTextStyles.subtitle,
                ),

                const SizedBox(height: 40),

                CustomTextField(
                  controller: controller.emailController,
                  hint: 'Nombre de Usuario',
                ),

                const SizedBox(height: 20),

                CustomTextField(
                  controller: controller.passwordController,
                  hint: 'Contraseña',
                  obscureText: true,
                ),

                const SizedBox(height: 30),

                Obx(
                      () => CustomButton(
                    text: 'Iniciar Sesión',

                    isLoading: controller.isLoading.value,

                    onPressed: controller.login,
                  ),
                ),

                const SizedBox(height: 20),

                Row(
                  mainAxisAlignment: MainAxisAlignment.center,

                  children: [

                    const Text(
                      '¿No tienes cuenta?',
                    ),

                    TextButton(
                      onPressed: () {
                        Get.toNamed(
                          AppRoutes.register,
                        );
                      },

                      child: const Text(
                        'Registrarse',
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
  }
}