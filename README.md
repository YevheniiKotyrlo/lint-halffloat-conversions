# Lint HalfFloat reports `Half.toFloat` and `Half.toHalf` conversions as widening

`src/main/java/repro/Halves.kt` converts a `ShortArray` of half-precision values to floats with `Half.toFloat` and back with `Half.toHalf`, inside `FloatArray`/`ShortArray` constructor lambdas. Lint's `HalfFloat` check reports both lines.

```sh
./repro.sh                           # Android Gradle plugin 9.6.0-alpha09
./repro.sh -PagpVersion=<version>    # another Android Gradle plugin
```

It needs an Android SDK (`ANDROID_HOME` or `local.properties`) and a JDK that runs Gradle 9.9.3. It prints the lint report and exits 1 while `HalfFloat` reports anything in `Halves.kt`, 0 once it reports nothing, and 2 when lint does not run.
