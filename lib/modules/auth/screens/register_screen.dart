import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/theme/app_text_styles.dart';
import '../../../core/widgets/custom_button.dart';
import '../../../core/widgets/custom_textfield.dart';

import '../controllers/auth_controller.dart';

class RegisterScreen extends GetView<AuthController> {
  const RegisterScreen({super.key});

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      body: SafeArea(

        child: Padding(
          padding: const EdgeInsets.all(24),

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,

            children: [

              const SizedBox(height: 60),

              const Text(
                'Crear cuenta',
                style: AppTextStyles.title,
              ),

              const SizedBox(height: 40),

              CustomTextField(
                controller: controller.nameController,
                hint: 'Nombre',
              ),

              const SizedBox(height: 20),

              CustomTextField(
                controller: controller.emailController,
                hint: 'Correo',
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
                  text: 'Crear Cuenta',

                  isLoading: controller.isLoading.value,

                  onPressed: controller.register,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}