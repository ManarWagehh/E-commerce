plugins {
    id("com.android.application")
    id("org.jetbrains.kotlin.android")
    id("dev.flutter.flutter-gradle-plugin")

    // ✅ هنا نفعّل Google Services فعليًا
    id("com.google.gms.google-services")
}

android {
    namespace = "com.example.e_commerce"
    compileSdk = flutter.compileSdkVersion
    ndkVersion = flutter.ndkVersion

    defaultConfig {
        applicationId = "com.example.e_commerce"
        minSdk = flutter.minSdkVersion
        targetSdk = flutter.targetSdkVersion
        versionCode = flutter.versionCode
        versionName = flutter.versionName
    }

    compileOptions {
        sourceCompatibility = JavaVersion.VERSION_11
        targetCompatibility = JavaVersion.VERSION_11
    }

    kotlinOptions {
        jvmTarget = JavaVersion.VERSION_11.toString()
    }

    buildTypes {
        release {
            signingConfig = signingConfigs.getByName("debug")
        }
    }
}

flutter {
    source = "../.."
}

dependencies {
    // ✅ Firebase BoM لضمان التوافق بين المكتبات
    implementation(platform("com.google.firebase:firebase-bom:34.5.0"))

    // 📊 أضف الخدمات اللي محتاجها (مثلاً Analytics كبداية)
    implementation("com.google.firebase:firebase-analytics")

    // 🔐 لو هتستخدم Authentication
    // implementation("com.google.firebase:firebase-auth")

    // ☁️ لو هتستخدم Cloud Firestore
    // implementation("com.google.firebase:firebase-firestore")
}
