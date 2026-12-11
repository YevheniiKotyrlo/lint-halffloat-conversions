plugins {
  id("com.android.library")
}

android {
  namespace = "repro"
  compileSdk = 36
  defaultConfig { minSdk = 24 }
  lint {
    checkOnly += "HalfFloat"
    abortOnError = false
    textReport = true
    textOutput = file("build/lint-halffloat.txt")
  }
}

dependencies {
  implementation("androidx.annotation:annotation:1.9.1")
}
