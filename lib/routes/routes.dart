import 'package:app_music_front_ciaf/modules/favorites/favorite_view.dart';
import 'package:app_music_front_ciaf/modules/home/bindings/home_binding.dart';
import 'package:app_music_front_ciaf/modules/home/screens/home_screen.dart';
import 'package:app_music_front_ciaf/modules/player/bindings/player_binding.dart';
import 'package:app_music_front_ciaf/modules/player/screens/player_screen.dart';
import 'package:app_music_front_ciaf/modules/playlist/playlists_screen.dart';
import 'package:get/get.dart';
import '../modules/auth/bindings/auth_binding.dart';
import '../modules/auth/screens/login_screen.dart';
import '../modules/auth/screens/register_screen.dart';

abstract class AppRoutes {
  static const login = '/login';
  static const register = '/register';
  static const home = '/home';
  static const player = '/player';
  static const playlists = '/playlists';
  static const favorites = '/favorites';
}

class AppPages {
  static final pages = [
    GetPage(
      name: AppRoutes.login,
      page: () => const LoginScreen(),
      binding: AuthBinding(),
    ),

    GetPage(
      name: AppRoutes.register,
      page: () => const RegisterScreen(),
      binding: AuthBinding(),
    ),

    GetPage(
      name: AppRoutes.home,
      page: () => HomeScreen(),
      binding: HomeBinding(),
    ),

    GetPage(
      name: AppRoutes.player,
      page: () => const PlayerScreen(),
      binding: PlayerBinding(),
    ),

    GetPage(
      name: AppRoutes.playlists,
      page: () => PlaylistScreen(),
    ),

    GetPage(
      name: AppRoutes.favorites,
      page: () => FavoriteView(),
    ),
  ];
}