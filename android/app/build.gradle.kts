plugins {
    id("com.android.application")
    id("kotlin-android")
    id("dev.flutter.flutter-gradle-plugin")
}

android {
    namespace = "com.example.voice_to_talk"
    compileSdk = flutter.compileSdkVersion
    ndkVersion = flutter.ndkVersion

    compileOptions {
        sourceCompatibility = JavaVersion.VERSION_11
        targetCompatibility = JavaVersion.VERSION_11
    }

    kotlinOptions {
        jvmTarget = JavaVersion.VERSION_11.toString()
    }

    defaultConfig {
        applicationId = "com.example.voice_to_talk"
        minSdk = 26
        targetSdk = flutter.targetSdkVersion
        versionCode = flutter.versionCode
        versionName = flutter.versionName

        manifestPlaceholders.putAll(
            mapOf(
                "appAuthRedirectScheme" to "oauth"
            )
        )
    }

    buildTypes {
        release {
            signingConfig = signingConfigs.getByName("debug")
        }
    }
}

// --------------------------------------------------
// 🔥 FIX 1: remove Jitsi WebRTC to prevent conflicts
// --------------------------------------------------
configurations.all {
    exclude(group = "org.jitsi", module = "webrtc")
}

dependencies {
    // --------------------------------------------------
    // 🔥 FIX 2: force a single WebRTC version
    // (matches flutter_webrtc version)
    // --------------------------------------------------
    implementation("io.github.webrtc-sdk:android:137.7151.04")

    // If you use Jitsi SDK, example:
    // implementation("org.jitsi.react:jitsi-meet-sdk:6.2.0") {
    //     exclude(group = "org.jitsi", module = "webrtc")
    // }
}
    
flutter {
    source = "../.."
}
