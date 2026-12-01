import java.util.Properties

plugins {
    id("com.android.application")
    // The Flutter Gradle Plugin must be applied after the Android Gradle plugin.
    id("dev.flutter.flutter-gradle-plugin")
}

val forkBuild = providers.gradleProperty("kelivoForkBuild").orNull == "true"
val abiByFlutterTarget = mapOf(
    "android-arm" to "armeabi-v7a",
    "android-arm64" to "arm64-v8a",
    "android-x64" to "x86_64",
)
val forkAbis = providers.gradleProperty("target-platform").orNull
    ?.split(',')
    ?.mapNotNull(abiByFlutterTarget::get)
    ?.takeIf { it.isNotEmpty() }
    ?: abiByFlutterTarget.values.toList()
val nailongBundle = layout.buildDirectory.dir("nailongVoice")
val prepareNailongVoice = tasks.register<Exec>("prepareNailongVoice") {
    val script = rootProject.file("../tool/prepare_nailong_voice.sh")
    commandLine("bash", script.absolutePath, nailongBundle.get().asFile.absolutePath)
    inputs.files(script, rootProject.file("../tool/nailong_voice_notice.txt"))
    outputs.dir(nailongBundle)
}

android {
    namespace = "com.psyche.kelivo"
    compileSdk = flutter.compileSdkVersion
    ndkVersion = "28.2.13676358"
    compileOptions {
        sourceCompatibility = JavaVersion.VERSION_11
        targetCompatibility = JavaVersion.VERSION_11
        isCoreLibraryDesugaringEnabled = true
    }

    defaultConfig {
        // TODO: Specify your own unique Application ID (https://developer.android.com/studio/build/application-id.html).
        applicationId = "com.psyche.kelivo"
        if (forkBuild) applicationIdSuffix = ".fork_0v0em"
        manifestPlaceholders["kelivoAppLabel"] =
            if (forkBuild) "Ryan" else "Kelivo"
        manifestPlaceholders["phoneControlServiceLabel"] =
            if (forkBuild) "@string/ryan_phone_control_service_label" else "@string/phone_control_service_label"
        manifestPlaceholders["kelivoLauncherIcon"] =
            if (forkBuild) "@mipmap/ic_launcher_vio" else "@mipmap/ic_launcher"
        manifestPlaceholders["nailongEngineEnabled"] = forkBuild.toString()
        // You can update the following values to match your application needs.
        // For more information, see: https://flutter.dev/to/review-gradle-config.
        minSdk = flutter.minSdkVersion
        targetSdk = flutter.targetSdkVersion
        versionCode = flutter.versionCode
        versionName = flutter.versionName
        // Flutter controls APK ABI filtering, including --split-per-abi.
        externalNativeBuild {
            cmake {
                abiFilters += if (forkBuild) forkAbis else abiByFlutterTarget.values
            }
        }
    }

    externalNativeBuild {
        cmake {
            path = file("src/main/cpp/CMakeLists.txt")
        }
    }

    packaging {
        jniLibs {
            useLegacyPackaging = true
            if (forkBuild) {
                excludes += (abiByFlutterTarget.values + "x86" - forkAbis.toSet())
                    .map { "lib/$it/**" }
            }
        }
    }

    if (forkBuild) {
        sourceSets.getByName("main") {
            kotlin.srcDir("src/ryanVoice/kotlin")
            assets.srcDir(nailongBundle.map { it.dir("assets") })
        }
    }

    testOptions {
        unitTests.isReturnDefaultValues = true
        unitTests.isIncludeAndroidResources = true
    }

    val keystorePropertiesFile = rootProject.file("key.properties")
    val keystoreProperties = Properties()
    if (keystorePropertiesFile.exists()) {
        keystorePropertiesFile.inputStream().use { keystoreProperties.load(it) }
    }

    signingConfigs {
        create("release") {
            if (keystorePropertiesFile.exists()) {
                storeFile = file(keystoreProperties["storeFile"] as String)
                storePassword = keystoreProperties["storePassword"] as String
                keyAlias = keystoreProperties["keyAlias"] as String
                keyPassword = keystoreProperties["keyPassword"] as String
            }
        }
    }

    buildTypes {
        getByName("release") {
            if (keystorePropertiesFile.exists()) {
                signingConfig = signingConfigs.getByName("release")
            }
        }
    }
}

kotlin {
    compilerOptions {
        jvmTarget = org.jetbrains.kotlin.gradle.dsl.JvmTarget.JVM_11
    }
}

flutter {
    source = "../.."
}

val requiredProotLibs = listOf(
    "armeabi-v7a/libproot_exec.so",
    "armeabi-v7a/libproot_loader.so",
    "armeabi-v7a/libtalloc.so",
    "armeabi-v7a/libandroid-shmem.so",
    "arm64-v8a/libproot_exec.so",
    "arm64-v8a/libproot_loader.so",
    "arm64-v8a/libtalloc.so",
    "arm64-v8a/libandroid-shmem.so",
    "x86_64/libproot_exec.so",
    "x86_64/libproot_loader.so",
    "x86_64/libtalloc.so",
    "x86_64/libandroid-shmem.so",
)

tasks.register<Exec>("fetchProot") {
    val repoRoot = rootProject.projectDir.parentFile
    commandLine("bash", repoRoot.resolve("tool/fetch_proot.sh").absolutePath)
    workingDir = repoRoot
    onlyIf {
        val jniLibs = layout.projectDirectory.dir("src/main/jniLibs")
        requiredProotLibs.any { name ->
            val so = jniLibs.file(name).asFile
            !so.isFile || so.length() == 0L
        }
    }
}

tasks.whenTaskAdded {
    if (name == "preBuild") {
        dependsOn("fetchProot")
    }
}
tasks.findByName("preBuild")?.dependsOn("fetchProot")
if (forkBuild) tasks.matching { it.name == "preBuild" }.configureEach {
    dependsOn(prepareNailongVoice)
}

dependencies {
    if (forkBuild) {
        implementation(files(nailongBundle.map { it.file("sherpa-onnx.aar") }).builtBy(prepareNailongVoice))
    }
    implementation("com.google.mlkit:translate:17.0.3")
    implementation("com.google.mlkit:language-id:17.0.6")
    implementation("androidx.browser:browser:1.9.0")
    implementation("org.tukaani:xz:1.10")
    // Required for core library desugaring (used by flutter_local_notifications)
    coreLibraryDesugaring("com.android.tools:desugar_jdk_libs:2.0.4")
    testImplementation("junit:junit:4.13.2")
    testImplementation("org.robolectric:robolectric:4.16.1")
}
