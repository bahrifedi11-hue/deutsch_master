import java.io.FileInputStream
import java.util.Properties

plugins {
    id("com.android.application")
    // The Flutter Gradle Plugin must be applied after the Android and Kotlin Gradle plugins.
    id("dev.flutter.flutter-gradle-plugin")
}

// مفتاح الرفع لـ Google Play: android/key.properties والـ keystore ما
// يدخلوش لـ git (شوف android/.gitignore).
val keystoreProperties = Properties()
val keystorePropertiesFile = rootProject.file("key.properties")
if (keystorePropertiesFile.exists()) {
    keystoreProperties.load(FileInputStream(keystorePropertiesFile))
}

// «DM Preview» (tool/build_preview.ps1): نسخة release كيف متاع المجرّبين، باسم
// ومعرّف آخرين برك، باش تتركّب حذا النسخة العادية. مطفية من الأصل: نسخة
// المتجر ما يتبدّل فيها شي.
val isPreview = providers.gradleProperty("dmPreview").orNull == "true"

android {
    namespace = "com.deutschmaster.deutsch_master"
    // flutter_local_notifications يحتاج compileSdk 37 على الأقل.
    compileSdk = 37
    ndkVersion = flutter.ndkVersion

    compileOptions {
        // flutter_local_notifications (التذكيرات) يحتاج desugaring.
        isCoreLibraryDesugaringEnabled = true
        sourceCompatibility = JavaVersion.VERSION_17
        targetCompatibility = JavaVersion.VERSION_17
    }

    defaultConfig {
        // معرّف التطبيق في Google Play: ما يتبدّلش بعد النشر.
        applicationId = "com.deutschmaster.deutsch_master"
        // You can update the following values to match your application needs.
        // For more information, see: https://flutter.dev/to/review-gradle-config.
        minSdk = flutter.minSdkVersion
        // Google Play: التطبيقات الجديدة والتحديثات لازم API 36 (Android 16)
        // من 31 أوت 2026.
        targetSdk = 36
        // Uses the version code from pubspec.yaml. When using split APKs, 1000 * ABI_VERSION
        // is added automatically by Flutter. (https://developer.android.com/studio/build/configure-apk-splits#configure-APK-versions)
        // You can force using the value of versionCode by specifying the `-P force-version-code-ignoring-abi=true`
        // flag during build.
        versionCode = flutter.versionCode
        versionName = flutter.versionName
        manifestPlaceholders["appLabel"] = "Deutsch Master"
        if (isPreview) {
            applicationIdSuffix = ".preview"
            manifestPlaceholders["appLabel"] = "DM Preview"
        }
    }

    signingConfigs {
        create("release") {
            keyAlias = keystoreProperties["keyAlias"] as String?
            keyPassword = keystoreProperties["keyPassword"] as String?
            storeFile = keystoreProperties["storeFile"]?.let { file(it as String) }
            storePassword = keystoreProperties["storePassword"] as String?
        }
    }

    buildTypes {
        release {
            // بلا key.properties (جهاز آخر)، release يتوقّع بمفتاح debug باش
            // `flutter run --release` يخدم؛ الـ .aab للمتجر يحتاج المفتاح.
            signingConfig = if (keystorePropertiesFile.exists()) {
                signingConfigs.getByName("release")
            } else {
                signingConfigs.getByName("debug")
            }
        }
    }
}

// الـ .aab للمتجر برك: المعاينة ما تنجمش تترفع بالغلط.
if (isPreview) {
    tasks.configureEach {
        if (name == "bundleRelease") {
            doFirst { throw GradleException("DM Preview is an APK only: unset dmPreview to build the store bundle.") }
        }
    }
}

kotlin {
    compilerOptions {
        jvmTarget = org.jetbrains.kotlin.gradle.dsl.JvmTarget.JVM_17
    }
}

flutter {
    source = "../.."
}

dependencies {
    coreLibraryDesugaring("com.android.tools:desugar_jdk_libs:2.1.4")
}
