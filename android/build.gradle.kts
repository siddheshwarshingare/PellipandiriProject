// Repositories configuration for all projects
allprojects {
    repositories {
        google()
        mavenCentral()
        maven {
            url = uri("https://s3.ap-south-1.amazonaws.com/hvsdk/android/releases")
        }
    }
}

// Define a new build directory for the root project
val newBuildDir: Directory = rootProject.layout.buildDirectory.dir("../../build").get()
rootProject.layout.buildDirectory.value(newBuildDir)

// Configure subprojects with a custom build directory and dependencies
subprojects {
    // Set a custom build directory for each subproject
    val newSubprojectBuildDir: Directory = newBuildDir.dir(project.name)
    project.layout.buildDirectory.value(newSubprojectBuildDir)

    // Ensure the 'app' module is evaluated before other subprojects
    project.evaluationDependsOn(":app")
}

// Register a clean task for deleting the root build directory
tasks.register<Delete>("clean") {
    delete(rootProject.layout.buildDirectory)
}
