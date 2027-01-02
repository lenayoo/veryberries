import java.io.File
import java.util.Properties

plugins {
    id("com.android.application")
    // The Flutter Gradle Plugin must be applied after the Android and Kotlin Gradle plugins.
    id("dev.flutter.flutter-gradle-plugin")
}

val keystoreProperties = Properties()
val keystorePropertiesFile = rootProject.file("key.properties")

if (keystorePropertiesFile.exists()) {
    keystorePropertiesFile.inputStream().use { keystoreProperties.load(it) }
}

fun requireKeystoreProperty(name: String): String =
    requireNotNull(keystoreProperties.getProperty(name)) {
        "Missing `$name` in ${keystorePropertiesFile.path}"
    }

fun releaseStoreFile(): File {
    val candidate = File(requireKeystoreProperty("storeFile"))
    return if (candidate.isAbsolute) candidate else keystorePropertiesFile.parentFile.resolve(candidate)
}

android {
    namespace = "com.verydays.berrytods"
    compileSdk = 36
    ndkVersion = flutter.ndkVersion

    compileOptions {
        sourceCompatibility = JavaVersion.VERSION_17
        targetCompatibility = JavaVersion.VERSION_17
    }

    defaultConfig {
        // TODO: Specify your own unique Application ID (https://developer.android.com/studio/build/application-id.html).
        applicationId = "com.verydays.berrytods"
        // You can update the following values to match your application needs.
        // For more information, see: https://flutter.dev/to/review-gradle-config.
        minSdk = 24
        targetSdk = 36
        versionCode = flutter.versionCode
        versionName = flutter.versionName
    }

    signingConfigs {
        create("release") {
            if (keystorePropertiesFile.exists()) {
                storeFile = releaseStoreFile()
                storePassword = requireKeystoreProperty("storePassword")
                keyAlias = requireKeystoreProperty("keyAlias")
                keyPassword = requireKeystoreProperty("keyPassword")
            }
        }
    }

    buildTypes {
        release {
            signingConfig = signingConfigs.getByName("release")
        }
    }
}

flutter {
    source = "../.."
}


// Debug builds need no release credentials. Never package an unsigned release.
tasks.matching { it.name == "preReleaseBuild" }.configureEach {
    val credentials = keystorePropertiesFile
    doFirst {
        check(credentials.exists()) { "Missing android/key.properties" }
    }
}
