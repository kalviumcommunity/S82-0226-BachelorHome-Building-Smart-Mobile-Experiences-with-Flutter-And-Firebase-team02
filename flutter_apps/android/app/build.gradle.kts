plugins {
    id("com.android.application")
    id("kotlin-android")

    
    // Flutter Gradle Plugin (must stay)
    id("dev.flutter.flutter-gradle-plugin")

    // ✅ ADD THIS: Google Services plugin for Firebase
    id("com.google.gms.google-services")
}

android {
    namespace = "com.bachelorhome.app"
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
        // ⚠️ MUST MATCH Firebase package name
        applicationId = "com.bachelorhome.app"

        minSdk = flutter.minSdkVersion
        targetSdk = flutter.targetSdkVersion
        versionCode = flutter.versionCode
        versionName = flutter.versionName
    }

    buildTypes {
        release {
            signingConfig = signingConfigs.getByName("debug")
        }
    }
}

dependencies {
    // ✅ Firebase BoM (manages versions automatically)
    implementation(platform("com.google.firebase:firebase-bom:34.9.0"))

    // ✅ Firebase Analytics (safe to include)
    implementation("com.google.firebase:firebase-analytics")
}

flutter {
    source = "../.."
}
