// TOP-LEVEL build.gradle.kts

plugins {
    // Necessário para o Firebase funcionar (obrigatório!)
    // Use a mesma versão que já está carregada no classpath: 4.3.15
    id("com.google.gms.google-services") version "4.3.15" apply false
}

// Repositórios globais
allprojects {
    repositories {
        google()
        mavenCentral()
    }
}

// A partir daqui é o que seu projeto já tinha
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
