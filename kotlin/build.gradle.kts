plugins {
    id("com.google.protobuf") version "0.9.4" apply false
    kotlin("jvm") version "1.9.10" apply false
    id("io.github.gradle-nexus.publish-plugin") version "1.3.0"
}

extra["grpcVersion"] = "1.57.2"
extra["grpcKotlinVersion"] = "1.4.0"
extra["protobufVersion"] = "3.25.9"
extra["coroutinesVersion"] = "1.7.3"

version = System.getenv("KOTLIN_PROTOS_VERSION") ?: "0.1.0-SNAPSHOT"

subprojects {
    repositories {
        mavenCentral()
        google()
    }
}

nexusPublishing {
    repositories {
        sonatype {
            nexusUrl.set(uri("https://ossrh-staging-api.central.sonatype.com/service/local/"))
            snapshotRepositoryUrl.set(uri("https://central.sonatype.com/repository/maven-snapshots/"))
            username.set(System.getenv("SONATYPE_USERNAME"))
            password.set(System.getenv("SONATYPE_PASSWORD"))
        }
    }
}
