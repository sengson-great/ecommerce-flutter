plugins {
    id("com.android.application")
    id("kotlin-android")
    // The Flutter Gradle Plugin must be applied after the Android and Kotlin Gradle plugins.
    id("dev.flutter.flutter-gradle-plugin")
}

android {
    namespace = "com.example.ite_store"
    compileSdk = flutter.compileSdkVersion
    ndkVersion = flutter.ndkVersion

    compileOptions {
        sourceCompatibility = JavaVersion.VERSION_17
        targetCompatibility = JavaVersion.VERSION_17
    }

    kotlinOptions {
        jvmTarget = JavaVersion.VERSION_17.toString()
    }

    defaultConfig {
        // TODO: Specify your own unique Application ID (https://developer.android.com/studio/build/application-id.html).
        applicationId = "com.example.ite_store"
        // You can update the following values to match your application needs.
        // For more information, see: https://flutter.dev/to/review-gradle-config.
        minSdk = flutter.minSdkVersion
        targetSdk = flutter.targetSdkVersion
        versionCode = flutter.versionCode
        versionName = flutter.versionName
    }

    buildTypes {
        release {
            // TODO: Add your own signing config for the release build.
            // Signing with the debug keys for now, so `flutter run --release` works.
            signingConfig = signingConfigs.getByName("debug")
        }
    }

    flavorDimensions += "default"
    productFlavors {
        create("dev") {
            dimension = "default"
            applicationId = "com.example.ite_store.dev"
            resValue("string", "app_name", "ITE Store Dev")
        }

        create("uat") {
            dimension = "default"
            applicationId = "com.example.ite_store.uat"
            resValue("string", "app_name", "ITE Store UAT")
        }

        create("demo") {
            dimension = "default"
            applicationId = "com.example.ite_store.demo"
            resValue("string", "app_name", "ITE Store Demo")
        }

        create("prod") {
            dimension = "default"
            applicationId = "com.example.ite_store"
            resValue("string", "app_name", "ITE Store")
        }
    }
}

flutter {
    source = "../.."
}
