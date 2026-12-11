pluginManagement {
  val agpVersion = providers.gradleProperty("agpVersion").getOrElse("9.6.0-alpha09")
  plugins {
    id("com.android.library") version agpVersion
  }
  repositories {
    google()
    mavenCentral()
  }
}

dependencyResolutionManagement {
  repositories {
    google()
    mavenCentral()
  }
}

rootProject.name = "lint-halffloat-conversions"
