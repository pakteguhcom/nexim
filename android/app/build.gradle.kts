import java.util.Properties

plugins {
    id("com.android.application")
    id("kotlin-android")
    // The Flutter Gradle Plugin must be applied after the Android and Kotlin Gradle plugins.
    id("dev.flutter.flutter-gradle-plugin")
}

// Nexim release signing. The upload/release key is NEVER committed. It is read
// from android/key.properties (local builds) or from NEXIM_KEYSTORE_* env
// variables (CI). Without either, release builds fall back to the debug key so
// `flutter run --release` still works locally; such APKs must not be shipped.
val neximKeyProps = Properties().apply {
    val f = rootProject.file("key.properties")
    if (f.exists()) f.inputStream().use { load(it) }
}
fun neximSecret(prop: String, env: String): String? =
    (neximKeyProps.getProperty(prop) ?: System.getenv(env))?.takeIf { it.isNotBlank() }
val neximStoreFile = neximSecret("storeFile", "NEXIM_KEYSTORE_FILE")
val neximHasReleaseKey = neximStoreFile != null

// Compress native libraries (smaller direct-download APKs). Off by default.
val neximCompressNativeLibs =
    (project.findProperty("neximCompressNativeLibs") as String?)?.toBoolean() ?: false

android {
    namespace = "ee.nekoko.nlpa2"
    compileSdk = flutter.compileSdkVersion
    ndkVersion = flutter.ndkVersion

    buildFeatures {
        buildConfig = true
        // The QRTR user service is described by an AIDL interface.
        aidl = true
    }


    compileOptions {
        sourceCompatibility = JavaVersion.VERSION_11
        targetCompatibility = JavaVersion.VERSION_11
        isCoreLibraryDesugaringEnabled = true
    }

    kotlinOptions {
        jvmTarget = JavaVersion.VERSION_11.toString()
    }

    // AGP encrypts this optional record with a fresh nonce. It is outside the
    // signed payload and makes otherwise identical APKs differ between builds.
    // Public Community APKs must be reproducible without Google Play metadata.
    dependenciesInfo {
        includeInApk = false
        includeInBundle = false
    }

    // Native libraries are stored uncompressed by default: that is what the
    // Play bundle and the rooted priv-app want (loaded straight from the APK).
    // Directly downloaded APKs pass -P neximCompressNativeLibs=true to ship
    // them compressed instead, roughly halving the download.
    packagingOptions {
        jniLibs {
            useLegacyPackaging = neximCompressNativeLibs
        }
    }

    signingConfigs {
        // eXim (compat): signed with NekokoLPA2's intentionally public
        // Community key so cards whose ARA-M only lists c47350c7... accept it.
        // Anyone can sign with this key: never use it for the main Nexim app.
        create("communityPublic") {
            storeFile = file("community-public.jks")
            storePassword = "CommunityKey"
            keyAlias = "communitykey"
            keyPassword = "CommunityKey"
        }
        create("nexim") {
            if (neximHasReleaseKey) {
                storeFile = file(neximStoreFile!!)
                storePassword = neximSecret("storePassword", "NEXIM_KEYSTORE_PASSWORD")
                keyAlias = neximSecret("keyAlias", "NEXIM_KEY_ALIAS")
                keyPassword = neximSecret("keyPassword", "NEXIM_KEY_PASSWORD")
            }
        }
    }

    flavorDimensions += "version"

    productFlavors {
        create("community") {
            dimension = "version"
            applicationId = "com.pakteguh.nexim"
            manifestPlaceholders["appName"] = "Nexim"
            signingConfig = if (neximHasReleaseKey) signingConfigs.getByName("nexim")
                else signingConfigs.getByName("debug")
        }

        create("compat") {
            dimension = "version"
            applicationId = "com.pakteguh.nexim.compat"
            manifestPlaceholders["appName"] = "eXim"
            signingConfig = signingConfigs.getByName("communityPublic")
        }

        create("privileged") {
            dimension = "version"
            applicationId = "com.pakteguh.nexim.rooted"
            manifestPlaceholders["appName"] = "Nexim Rooted"
            signingConfig = if (neximHasReleaseKey) signingConfigs.getByName("nexim")
                else signingConfigs.getByName("debug")
        }

    }

    // Public rooted builds share the Community dolphin artwork.
    sourceSets {
        getByName("privileged") {
            res.setSrcDirs(listOf("src/community/res"))
        }
        getByName("compat") {
            res.setSrcDirs(listOf("src/community/res"))
        }
    }

    defaultConfig {
        manifestPlaceholders["extractNativeLibs"] = neximCompressNativeLibs.toString()
        // Per-ABI direct-download APKs (`flutter build apk --target-platform
        // android-arm64 -P neximCompressNativeLibs=true`): drop plugin
        // libraries for other ABIs too, so a wrong-ABI install is refused
        // instead of crashing on a missing libflutter.so.
        val neximTargetPlatform = project.findProperty("target-platform") as String?
        if (neximCompressNativeLibs && neximTargetPlatform != null) {
            val abiOf = mapOf(
                "android-arm" to "armeabi-v7a",
                "android-arm64" to "arm64-v8a",
                "android-x64" to "x86_64",
                "android-x86" to "x86",
            )
            ndk {
                abiFilters.clear()
                abiFilters.addAll(neximTargetPlatform.split(",").mapNotNull { abiOf[it.trim()] })
            }
        }
        applicationId = "com.pakteguh.nexim"
        minSdk = flutter.minSdkVersion
        targetSdk = flutter.targetSdkVersion
        versionCode = flutter.versionCode
        versionName = flutter.versionName
    }

    buildTypes {
        getByName("release") {
            isMinifyEnabled = false
            isShrinkResources = false
            proguardFiles(
                getDefaultProguardFile("proguard-android-optimize.txt"),
                "proguard-rules.pro"
            )
            
            // Force version code to match flutter.versionCode, preventing ABI splitting logic from changing it
            applicationVariants.all {
                outputs.all {
                    (this as? com.android.build.gradle.internal.api.ApkVariantOutputImpl)?.versionCodeOverride = flutter.versionCode
                }
            }
        }
        debug {
            signingConfig = signingConfigs.getByName("debug")
        }
    }
}

flutter {
    source = "../.."
}

dependencies {
    coreLibraryDesugaring("com.android.tools:desugar_jdk_libs:2.1.4")

    // Only the `shell` user may open a QRTR socket, so the app asks Shizuku to
    // run a service there and takes the descriptor back over Binder.
    implementation("dev.rikka.shizuku:api:13.1.5")
    implementation("dev.rikka.shizuku:provider:13.1.5")

    testImplementation("junit:junit:4.13.2")
}
