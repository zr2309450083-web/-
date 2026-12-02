/*
 * Java 17 migration of APK-decompiled com.yefeng components; not the original build.
 * License: GPL-3.0. See ../docs/CORE.md for provenance and license evidence.
 */

plugins {
    `java-library`
}

group = "dev.majmax.recovered"
version = "0.9.8-recovery.1"
base {
    archivesName.set("majsoulmax-core")
}

tasks.jar {
    from(rootProject.file("LICENSE")) { into("META-INF") }
    from(rootProject.file("LICENSES/GPL-3.0.txt")) { into("META-INF/licenses") }
    manifest.attributes("Implementation-Title" to "Majmax Recovered Core", "Implementation-Version" to project.version)
}

java {
    sourceCompatibility = JavaVersion.VERSION_17
    targetCompatibility = JavaVersion.VERSION_17
    withSourcesJar()
}

tasks.withType<JavaCompile>().configureEach {
    options.encoding = "UTF-8"
    options.release.set(17)
}

tasks.withType<Javadoc>().configureEach {
    options.encoding = "UTF-8"
}

// A standard-library-only executable test suite: no JUnit or runtime dependencies.
val behaviorTest by tasks.registering(JavaExec::class) {
    group = "verification"
    description = "Runs reconstructed core behavior and boundary checks."
    dependsOn(tasks.testClasses)
    classpath = sourceSets.test.get().runtimeClasspath
    mainClass.set("dev.majmax.recovered.core.CoreBehaviorTest")
}

tasks.check {
    dependsOn(behaviorTest)
}
