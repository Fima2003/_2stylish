import 'package:shared_preferences/shared_preferences.dart';

class OnBoardingService {
  static final OnBoardingService _instance = OnBoardingService._internal();
  factory OnBoardingService() => _instance;
  OnBoardingService._internal();

  static const String _onBoardingKey = 'onboarding_completed';
  Future<void> setOnBoardingCompleted(bool completed) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_onBoardingKey, completed);
  }

  Future<bool> isOnBoardingCompleted() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_onBoardingKey) ?? false;
  }
}
