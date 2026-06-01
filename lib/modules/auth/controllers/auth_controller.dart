import 'dart:developer';

import 'package:app_music_front_ciaf/routes/routes.dart';
import 'package:flutter/material.dart';
import '../../../services/auth_service.dart';
import 'package:get/get.dart';

class AuthController extends GetxController {

  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final nameController = TextEditingController();

  final isLoading = false.obs;

  bool validateFields({bool isRegister = false,}) {
    if (isRegister && nameController.text.trim().isEmpty) {
      Get.snackbar(
        'Campo requerido',
        'Ingresa un nombre de usuario',
      );
      return false;
    }
    if (emailController.text.trim().isEmpty) {
      Get.snackbar(
        'Campo requerido',
        'Ingresa tu correo o usuario',
      );
      return false;
    }
    if (passwordController.text.trim().isEmpty) {
      Get.snackbar(
        'Campo requerido',
        'Ingresa tu contraseña',
      );
      return false;
    }
    return true;
  }

  Future<void> login() async {
    if (!validateFields()) return;
    try {
      isLoading.value = true;
      await AuthService.login(
        username: emailController.text,
        password: passwordController.text,
      );
      Get.offAllNamed(
        AppRoutes.home,
      );
    } catch (e) {
      log("Error al logear: $e");
      Get.snackbar(
        'Error',
        e.toString(),
      );
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> register() async {
    if (!validateFields(isRegister: true,)) return;
    try {
      isLoading.value = true;
      await AuthService.register(
        username: nameController.text,
        email: emailController.text,
        password: passwordController.text,
      );
      Get.back();
      Get.snackbar(
        'Éxito',
        'Usuario registrado',
      );
    } catch (e) {
      Get.snackbar(
        'Error',
        e.toString(),
      );
    } finally {
      isLoading.value = false;
    }
  }

  @override
  void onClose() {
    emailController.dispose();
    passwordController.dispose();
    nameController.dispose();

    super.onClose();
  }
}