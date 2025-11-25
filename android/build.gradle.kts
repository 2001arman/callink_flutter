allprojects {
    repositories {
        google()
        mavenCentral()
    }

    // ✅ Required for Jitsi to avoid WebRTC conflicts
    configurations.all {
        resolutionStrategy {
            force("io.github.webrtc-sdk:android:137.7151.04")
        }
    }
}

val newBuildDir: Directory =
    rootProject.layout.buildDirectory
        .dir("../../build")
        .get()

rootProject.layout.buildDirectory.value(newBuildDir)

subprojects {
    val newSubprojectBuildDir: Directory = newBuildDir.dir(project.name)
    project.layout.buildDirectory.value(newSubprojectBuildDir)
}

subprojects {
    project.evaluationDependsOn(":app")
}

tasks.register<Delete>("clean") {
    delete(rootProject.layout.buildDirectory)
}
