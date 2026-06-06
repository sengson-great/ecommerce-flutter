import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

enum AppEnvironment {
  dev,
  uat,
  demo,
  prod;

  static AppEnvironment fromString(String? value) {
    switch (value?.toLowerCase()) {
      case 'dev':
        return AppEnvironment.dev;
      case 'uat':
        return AppEnvironment.uat;
      case 'demo':
        return AppEnvironment.demo;
      case 'prod':
        return AppEnvironment.prod;
      default:
        return AppEnvironment.prod;
    }
  }

  static AppEnvironment get current {
    if (appFlavor != null && appFlavor!.isNotEmpty) {
      return fromString(appFlavor);
    }
    const env = String.fromEnvironment('APP_ENV');
    if (env.isNotEmpty) {
      return fromString(env);
    }
    return AppEnvironment.prod; // default fallback
  }
}

extension AppEnvironmentExtension on AppEnvironment {
  String get displayName {
    switch (this) {
      case AppEnvironment.dev:
        return 'ITE Store Dev';
      case AppEnvironment.uat:
        return 'ITE Store Test';
      case AppEnvironment.demo:
        return 'ITE Store Demo';
      case AppEnvironment.prod:
        return 'ITE Store';
    }
  }

  String get baseUrl {
    switch (this) {
      case AppEnvironment.dev:
        return 'https://smlp-pub.s3.ap-southeast-1.amazonaws.com/ite-store/dev/';
      case AppEnvironment.uat:
        return 'https://smlp-pub.s3.ap-southeast-1.amazonaws.com/ite-store/uat/';
      case AppEnvironment.demo:
        return 'https://smlp-pub.s3.ap-southeast-1.amazonaws.com/ite-store/demo/';
      case AppEnvironment.prod:
        return 'https://smlp-pub.s3.ap-southeast-1.amazonaws.com/ite-store/prod/';
    }
  }

  Color get primaryColor {
    switch (this) {
      case AppEnvironment.dev:
        return const Color(0xFF00ADB5); // Sleek Teal
      case AppEnvironment.uat:
        return const Color(0xFF6C63FF); // Modern Royal Purple
      case AppEnvironment.demo:
        return const Color(0xFFFF6584); // Vibrant Coral/Pink
      case AppEnvironment.prod:
        return const Color(0xFF1E3A8A); // Premium Deep Royal Blue
    }
  }

  Color get accentColor {
    switch (this) {
      case AppEnvironment.dev:
        return const Color(0xFF393E46);
      case AppEnvironment.uat:
        return const Color(0xFF3F3D56);
      case AppEnvironment.demo:
        return const Color(0xFFFFA41B);
      case AppEnvironment.prod:
        return const Color(0xFFD97706); // Amber/Gold
    }
  }

  LinearGradient get gradient {
    switch (this) {
      case AppEnvironment.dev:
        return const LinearGradient(
          colors: [Color(0xFF00ADB5), Color(0xFF112D4E)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        );
      case AppEnvironment.uat:
        return const LinearGradient(
          colors: [Color(0xFF8E2DE2), Color(0xFF4A00E0)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        );
      case AppEnvironment.demo:
        return const LinearGradient(
          colors: [Color(0xFFFF416C), Color(0xFFFF4B2B)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        );
      case AppEnvironment.prod:
        return const LinearGradient(
          colors: [Color(0xFF0F2027), Color(0xFF203A43), Color(0xFF2C5364)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        );
    }
  }
}
