#!/usr/bin/env bash
# Runs lint's HalfFloat check over src/main/java/repro/Halves.kt, which only converts halves
# with android.util.Half's own Half.toFloat and Half.toHalf, and prints what it reports.
# Exit 1 while HalfFloat reports anything there, 0 once it reports nothing, 2 when lint does not run.
# Arguments go to Gradle: ./repro.sh -PagpVersion=9.5.0 runs another Android Gradle plugin.
set -uo pipefail
cd "$(dirname "$0")" || exit 2

report=build/lint-halffloat.txt
rm -f "${report}"

if ! version=$(timeout 600 ./gradlew --no-daemon --version 2>&1); then
  printf '%s\n' "${version}"
  echo "Summary: ./gradlew --version failed, so lint did not run"
  exit 2
fi
gradle=$(printf '%s\n' "${version}" | sed -n 's/^Gradle \(.*\)$/\1/p')
jvm=$(printf '%s\n' "${version}" | sed -n 's/^Launcher JVM: *\(.*\)$/\1/p')
os=$(printf '%s\n' "${version}" | sed -n 's/^OS: *\(.*\)$/\1/p')
agp=$(sed -n 's/.*getOrElse("\([^"]*\)").*/\1/p' settings.gradle.kts)
for argument in "$@"; do
  case "${argument}" in
    -PagpVersion=*) agp=${argument#-PagpVersion=} ;;
    *) ;;
  esac
done
echo "System: Android Gradle plugin ${agp}; Gradle ${gradle}; JVM ${jvm}; OS ${os}"

if ! timeout 1500 ./gradlew --no-daemon --quiet lintDebug "$@"; then
  echo "Summary: ./gradlew lintDebug failed, so no report was read"
  exit 2
fi
if [[ ! -f "${report}" ]]; then
  echo "Summary: lintDebug wrote no ${report}"
  exit 2
fi

echo "--- ${report}"
# The report names each file by its absolute path; print it from src/ on.
sed -E 's#^.*[\\/](src[\\/]main[\\/])#\1#' "${report}"
echo "---"
count=$(grep -c '\[HalfFloat\]' "${report}" || true)
if [[ "${count}" -gt 0 ]]; then
  echo "Summary: HalfFloat reported ${count} of Halves.kt's two Half conversions as widened (expected none)"
  exit 1
fi
echo "Summary: HalfFloat reported nothing in Halves.kt"
exit 0
